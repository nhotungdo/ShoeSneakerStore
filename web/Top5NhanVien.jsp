<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jspf/money.jspf" %>
<c:set var="adminTitle" value="Nhân viên xuất sắc" scope="request" />
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Nhân viên xuất sắc | Shoes Sneaker</title>
    <%@ include file="/WEB-INF/jspf/typography.jspf" %>
    <%@ include file="/WEB-INF/jspf/admin-head.jspf" %>
</head>
<body class="ss-admin">
    <jsp:include page="LeftAdmin.jsp" />
    <main><div class="container">
        <section class="card">
            <div class="card-header"><div><h5>Top 5 nhân viên xuất sắc</h5><p>Ghi nhận các nhân viên có tổng doanh số cao nhất.</p></div><form action="xuatExcelTop5EmployeeControl" method="get"><sakuga-button type="submit" class="ss-sk-sm">Xuất Excel</sakuga-button></form></div>
            <c:if test="${not empty mess}"><div class="alert alert-success" role="status"><c:out value="${mess}" /></div></c:if>
            <div class="card-body"><div class="table-responsive"><table class="table table-hover text-nowrap">
                <thead><tr><th scope="col">Mã tài khoản</th><th scope="col">Nhân viên</th><th scope="col">Email</th><th scope="col">Tổng doanh số</th></tr></thead>
                <tbody><c:forEach items="${listTop5NhanVien}" var="t"><c:forEach items="${listAllAccount}" var="o"><c:if test="${t.userID == o.id and t.totalSales != 0}"><tr>
                    <td>#${o.id}</td><td><c:out value="${o.user}" /></td><td><c:out value="${o.email}" /></td><td><strong><fmt:formatNumber value="${t.totalSales}" maxFractionDigits="0" />đ</strong></td>
                </tr></c:if></c:forEach></c:forEach>
                <c:if test="${empty listTop5NhanVien}"><tr class="admin-empty"><td colspan="4">Chưa có dữ liệu doanh số của nhân viên.</td></tr></c:if></tbody>
            </table></div></div>
        </section>
    </div></main>
</body>
</html>
