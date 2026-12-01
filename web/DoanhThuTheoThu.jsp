<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="adminTitle" value="Doanh thu theo ngày" scope="request" />
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Doanh thu theo ngày | Shoes Sneaker</title>
    <%@ include file="/WEB-INF/jspf/typography.jspf" %>
    <%@ include file="/WEB-INF/jspf/admin-head.jspf" %>
</head>
<body class="ss-admin">
    <jsp:include page="LeftAdmin.jsp" />
    <main><div class="container">
        <div class="admin-welcome"><div><h1>Nhịp kinh doanh trong tuần</h1><p>So sánh tổng doanh thu theo các ngày trong tuần từ dữ liệu hóa đơn.</p></div><span class="admin-welcome__tag">Đơn vị: Việt Nam đồng (đ)</span></div>
        <section class="card"><div class="card-header"><div><h5>Phân bổ doanh thu theo ngày</h5><p>Di chuột hoặc chạm vào biểu đồ để xem giá trị chi tiết.</p></div></div><div class="card-body"><div class="admin-chart-frame"><canvas id="pieChart" role="img" aria-label="Biểu đồ doanh thu từ thứ Hai đến Chủ nhật"></canvas></div></div></section>
    </div></main>
    <%@ include file="/WEB-INF/jspf/admin-chart.jspf" %>
    <script>
        new Chart(document.getElementById('pieChart'), {
            type: 'doughnut',
            data: {
                labels: ['Thứ Hai', 'Thứ Ba', 'Thứ Tư', 'Thứ Năm', 'Thứ Sáu', 'Thứ Bảy', 'Chủ nhật'],
                datasets: [{data: [${totalMoney2}, ${totalMoney3}, ${totalMoney4}, ${totalMoney5}, ${totalMoney6}, ${totalMoney7}, ${totalMoney1}], backgroundColor: ['#0d0b18', '#ff2e5b', '#c8ff2e', '#3ee6ff', '#6f5cff', '#ff8fa6', '#b9a8ff'], borderWidth: 4, borderColor: '#f3f0e6'}]
            },
            options: {responsive: true, maintainAspectRatio: false, cutoutPercentage: 72, legend: {position: 'bottom', labels: {usePointStyle: true, padding: 22}}}
        });
    </script>
</body>
</html>
