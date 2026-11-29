<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="adminCtx" value="${pageContext.request.contextPath}" />
<aside id="sidebarMenu" class="admin-sidebar" aria-label="Điều hướng quản trị">
    <a class="admin-brand" href="${adminCtx}/home"><span class="admin-brand__mark">S</span><span>Shoes<em>Sneaker</em><small>MANAGEMENT SPACE</small></span></a>
    <div class="admin-workspace"><span class="admin-workspace__icon"><i class="fas fa-store" aria-hidden="true"></i></span><div><strong>Không gian quản lý</strong><small>${sessionScope.acc.isAdmin == 1 ? 'Quản trị viên' : 'Người bán hàng'}</small></div><span class="admin-online" title="Đang hoạt động"></span></div>
    <nav class="admin-nav">
        <c:if test="${sessionScope.acc.isAdmin == 1}">
            <p class="admin-nav__label">TỔNG QUAN</p>
            <a href="${adminCtx}/admin" data-pages="admin Statistic.jsp"><i class="fas fa-th-large" aria-hidden="true"></i>Tổng quan</a>
            <a href="${adminCtx}/doanhThuTheoThu" data-pages="doanhThuTheoThu DoanhThuTheoThu.jsp"><i class="fas fa-chart-pie" aria-hidden="true"></i>Doanh thu theo ngày</a>
            <a href="${adminCtx}/doanhThuTheoThang" data-pages="doanhThuTheoThang DoanhThuTheoThang.jsp"><i class="fas fa-chart-bar" aria-hidden="true"></i>Doanh thu theo tháng</a>
            <p class="admin-nav__label">QUẢN LÝ CỬA HÀNG</p>
            <a href="${adminCtx}/hoaDon" data-pages="hoaDon HoaDon.jsp"><i class="fas fa-receipt" aria-hidden="true"></i>Hóa đơn &amp; đơn hàng</a>
            <a href="${adminCtx}/managerAccount" data-pages="managerAccount ManagerAccount.jsp"><i class="fas fa-users" aria-hidden="true"></i>Tài khoản</a>
        </c:if>
        <c:if test="${sessionScope.acc.isAdmin == 1 || sessionScope.acc.isSell == 1}">
            <a href="${adminCtx}/manager" data-pages="manager ManagerProduct.jsp loadProduct Edit.jsp"><i class="fas fa-shoe-prints" aria-hidden="true"></i>Sản phẩm</a>
        </c:if>
        <c:if test="${sessionScope.acc.isAdmin == 1}">
            <a href="${adminCtx}/managerSupplier" data-pages="managerSupplier NhaPhanPhoi.jsp"><i class="fas fa-boxes" aria-hidden="true"></i>Nhà cung cấp</a>
            <p class="admin-nav__label">BÁO CÁO &amp; XẾP HẠNG</p>
            <a href="${adminCtx}/top10" data-pages="top10 Top10SanPhamBanChay.jsp"><i class="fas fa-fire" aria-hidden="true"></i>Sản phẩm bán chạy</a>
            <a href="${adminCtx}/top5khachhang" data-pages="top5khachhang Top5KhachHang.jsp"><i class="fas fa-user-friends" aria-hidden="true"></i>Khách hàng nổi bật</a>
            <a href="${adminCtx}/top5nhanvien" data-pages="top5nhanvien Top5NhanVien.jsp"><i class="fas fa-award" aria-hidden="true"></i>Nhân viên xuất sắc</a>
        </c:if>
    </nav>
    <div class="admin-sidebar__bottom"><a href="${adminCtx}/home"><i class="fas fa-arrow-left" aria-hidden="true"></i> Về cửa hàng <span aria-hidden="true">↗</span></a><small>SHOES SNEAKER · WORKSPACE</small></div>
</aside>
<button class="admin-nav-backdrop" type="button" aria-label="Đóng menu" tabindex="-1" hidden></button>
<div class="admin-topbar">
    <div class="admin-topbar__heading"><button id="adminMenuToggle" class="admin-icon-button" type="button" aria-label="Mở menu quản trị" aria-expanded="false" aria-controls="sidebarMenu"><i class="fas fa-bars" aria-hidden="true"></i></button><div><span class="admin-breadcrumb">Không gian quản lý <span>/</span> <c:out value="${adminTitle}" /></span><strong><c:out value="${adminTitle}" /></strong></div></div>
    <div class="admin-topbar__actions"><a class="admin-store-link" href="${adminCtx}/shop">Xem cửa hàng <i class="fas fa-external-link-alt" aria-hidden="true"></i></a><details class="admin-user-menu"><summary><span class="admin-avatar"><i class="fas fa-user" aria-hidden="true"></i></span><span class="admin-user-name"><strong><c:out value="${sessionScope.acc.user}" /></strong><small>${sessionScope.acc.isAdmin == 1 ? 'Quản trị viên' : 'Người bán hàng'}</small></span><i class="fas fa-chevron-down" aria-hidden="true"></i></summary><div><a href="${adminCtx}/editProfile">Thông tin tài khoản</a><a href="${adminCtx}/logout">Đăng xuất</a></div></details></div>
</div>
