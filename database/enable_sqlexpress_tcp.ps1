# Run once in an elevated PowerShell window on the SQL Server machine.
# Only the local loopback interface is enabled for this development database.
$ErrorActionPreference = 'Stop'

$principal = [Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()
if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    throw 'Open PowerShell as Administrator, then run this script again.'
}

$serviceName = 'MSSQL$SQLEXPRESS'
$instanceId = (Get-ItemProperty -LiteralPath 'HKLM:\SOFTWARE\Microsoft\Microsoft SQL Server\Instance Names\SQL').SQLEXPRESS
if (-not $instanceId) { throw 'SQL Server instance SQLEXPRESS was not found.' }

$tcpKey = "HKLM:\SOFTWARE\Microsoft\Microsoft SQL Server\$instanceId\MSSQLServer\SuperSocketNetLib\Tcp"
$loopbackKey = Get-ChildItem -LiteralPath $tcpKey |
    Where-Object { (Get-ItemProperty -LiteralPath $_.PSPath).IpAddress -eq '127.0.0.1' } |
    Select-Object -First 1
if (-not $loopbackKey) { throw 'SQL Server loopback IP configuration was not found.' }

$otherListener = Get-NetTCPConnection -LocalPort 1433 -State Listen -ErrorAction SilentlyContinue
if ($otherListener) { throw 'TCP port 1433 is already in use. No SQL Server setting was changed.' }

Set-ItemProperty -LiteralPath $tcpKey -Name Enabled -Value 1
Set-ItemProperty -LiteralPath $tcpKey -Name ListenOnAllIPs -Value 0
Set-ItemProperty -LiteralPath $loopbackKey.PSPath -Name Enabled -Value 1
Set-ItemProperty -LiteralPath $loopbackKey.PSPath -Name TcpPort -Value '1433'
Set-ItemProperty -LiteralPath $loopbackKey.PSPath -Name TcpDynamicPorts -Value ''

Restart-Service -Name $serviceName -Force
$connection = [System.Data.SqlClient.SqlConnection]::new(
    'Server=tcp:127.0.0.1,1433;Database=ShoeStoreDBMS;Integrated Security=True;Connect Timeout=5;Encrypt=False')
try {
    $connection.Open()
    Write-Host 'SQLEXPRESS is accepting local TCP connections to ShoeStoreDBMS on 127.0.0.1:1433.'
} finally {
    $connection.Dispose()
}
