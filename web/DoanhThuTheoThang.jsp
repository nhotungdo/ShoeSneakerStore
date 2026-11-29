<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="adminTitle" value="Doanh thu theo tháng" scope="request" />
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Doanh thu theo tháng | Shoes Sneaker</title>
    <%@ include file="/WEB-INF/jspf/typography.jspf" %>
    <%@ include file="/WEB-INF/jspf/admin-head.jspf" %>
</head>
<body class="ss-admin">
    <jsp:include page="LeftAdmin.jsp" />
    <main><div class="container">
        <div class="admin-welcome"><div><h1>Góc nhìn doanh thu theo tháng</h1><p>Tổng giá trị hóa đơn được phân bổ theo tháng để so sánh hiệu quả kinh doanh.</p></div><span class="admin-welcome__tag">Đơn vị: Việt Nam đồng (đ)</span></div>
        <section class="card"><div class="card-header"><div><h5>Doanh thu 12 tháng</h5><p>Di chuột hoặc chạm vào các cột để xem doanh thu chi tiết.</p></div></div><div class="card-body"><div class="admin-chart-frame"><canvas id="horizontalBar" role="img" aria-label="Biểu đồ doanh thu từ tháng 1 đến tháng 12"></canvas></div></div></section>
    </div></main>
    <%@ include file="/WEB-INF/jspf/admin-chart.jspf" %>
    <script>
        new Chart(document.getElementById('horizontalBar'), {
            type: 'bar',
            data: {
                labels: ['Tháng 1', 'Tháng 2', 'Tháng 3', 'Tháng 4', 'Tháng 5', 'Tháng 6', 'Tháng 7', 'Tháng 8', 'Tháng 9', 'Tháng 10', 'Tháng 11', 'Tháng 12'],
                datasets: [{label: 'Doanh thu', data: [${totalMoneyMonth1}, ${totalMoneyMonth2}, ${totalMoneyMonth3}, ${totalMoneyMonth4}, ${totalMoneyMonth5}, ${totalMoneyMonth6}, ${totalMoneyMonth7}, ${totalMoneyMonth8}, ${totalMoneyMonth9}, ${totalMoneyMonth10}, ${totalMoneyMonth11}, ${totalMoneyMonth12}], backgroundColor: '#dc513b', hoverBackgroundColor: '#b63f2d', maxBarThickness: 36}]
            },
            options: {
                responsive: true, maintainAspectRatio: false, legend: {display: false},
                scales: {xAxes: [{gridLines: {display: false}, ticks: {maxRotation: 45, minRotation: 0}}], yAxes: [{gridLines: {color: '#edf1f6', drawBorder: false}, ticks: {beginAtZero: true, maxTicksLimit: 6, callback: function (value) { return Number(value).toLocaleString('vi-VN') + 'đ'; }}}]}
            }
        });
    </script>
</body>
</html>
