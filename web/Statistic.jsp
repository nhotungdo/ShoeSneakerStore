<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jspf/money.jspf" %>
<c:set var="adminTitle" value="Tổng quan cửa hàng" scope="request" />
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Tổng quan cửa hàng | Shoes Sneaker</title>
    <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.11.2/css/all.css">
    <%@ include file="/WEB-INF/jspf/typography.jspf" %>
    <%@ include file="/WEB-INF/jspf/admin-head.jspf" %>
</head>
<body class="ss-admin">
    <jsp:include page="LeftAdmin.jsp" />
    <main>
        <div class="container">
            <div class="admin-welcome"><div><h1>Cửa hàng của bạn, trong tầm tay.</h1><p>Theo dõi hoạt động kinh doanh và quản lý mọi thứ tại một nơi.</p></div><span class="admin-welcome__tag"><i class="fas fa-circle" aria-hidden="true"></i> Tổng quan toàn hệ thống</span></div>
            <section class="admin-stats" aria-label="Số liệu tổng quan">
                <article class="card admin-stat"><div class="admin-stat__top"><span>Tổng sản phẩm</span><i class="fas fa-shoe-prints admin-stat__icon" aria-hidden="true"></i></div><strong class="admin-stat__value"><fmt:formatNumber value="${allProduct}" maxFractionDigits="0" /></strong><small>Sản phẩm trong danh mục cửa hàng</small></article>
                <article class="card admin-stat"><div class="admin-stat__top"><span>Đánh giá sản phẩm</span><i class="far fa-comment-dots admin-stat__icon" aria-hidden="true"></i></div><strong class="admin-stat__value"><fmt:formatNumber value="${allReview}" maxFractionDigits="0" /></strong><small>Phản hồi từ khách hàng</small></article>
                <article class="card admin-stat"><div class="admin-stat__top"><span>Tổng doanh thu</span><i class="fas fa-wallet admin-stat__icon" aria-hidden="true"></i></div><strong class="admin-stat__value"><fmt:formatNumber value="${sumAllInvoice}" maxFractionDigits="0" />đ</strong><small>Tổng giá trị hóa đơn đã ghi nhận</small></article>
            </section>
            <div class="admin-dashboard-grid">
                <section class="card"><div class="card-header"><div><h5>Quản lý nhanh</h5><p>Các công việc thường ngày của cửa hàng</p></div><i class="fas fa-sliders-h" aria-hidden="true"></i></div><div class="card-body admin-quick-links">
                    <a href="${pageContext.request.contextPath}/manager"><i class="fas fa-box-open" aria-hidden="true"></i><strong>Sản phẩm</strong><small>Danh mục, giá bán và thông tin</small></a>
                    <a href="${pageContext.request.contextPath}/hoaDon"><i class="fas fa-receipt" aria-hidden="true"></i><strong>Hóa đơn &amp; đơn hàng</strong><small>Tra cứu và xem chi tiết đơn hàng</small></a>
                    <a href="${pageContext.request.contextPath}/managerAccount"><i class="fas fa-user-friends" aria-hidden="true"></i><strong>Tài khoản</strong><small>Khách hàng và quyền truy cập</small></a>
                    <a href="${pageContext.request.contextPath}/managerSupplier"><i class="fas fa-truck" aria-hidden="true"></i><strong>Nhà cung cấp</strong><small>Thông tin các đối tác phân phối</small></a>
                </div></section>
                <section class="card"><div class="card-header"><div><h5>Góc nhìn kinh doanh</h5><p>Khám phá số liệu và báo cáo chi tiết</p></div></div><div class="card-body">
                    <a class="admin-report-link" href="${pageContext.request.contextPath}/doanhThuTheoThang"><i class="fas fa-chart-bar" aria-hidden="true"></i><span><strong>Báo cáo doanh thu</strong><small>Xem hiệu quả kinh doanh theo tháng</small></span><span aria-hidden="true">↗</span></a>
                    <a class="admin-report-link" href="${pageContext.request.contextPath}/top10"><i class="fas fa-fire" aria-hidden="true"></i><span><strong>Sản phẩm bán chạy</strong><small>10 sản phẩm được mua nhiều nhất</small></span><span aria-hidden="true">↗</span></a>
                    <a class="admin-report-link" href="${pageContext.request.contextPath}/top5khachhang"><i class="fas fa-star" aria-hidden="true"></i><span><strong>Khách hàng nổi bật</strong><small>Những khách hàng có chi tiêu cao nhất</small></span><span aria-hidden="true">↗</span></a>
                </div></section>
            </div>
        </div>
    </main>
</body>
</html>
