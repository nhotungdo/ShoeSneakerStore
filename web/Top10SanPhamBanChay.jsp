<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jspf/money.jspf" %>
<c:set var="adminTitle" value="Sản phẩm bán chạy" scope="request" />
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Sản phẩm bán chạy | Shoes Sneaker</title>
    <%@ include file="/WEB-INF/jspf/typography.jspf" %>
    <%@ include file="/WEB-INF/jspf/admin-head.jspf" %>
</head>
<body class="ss-admin">
    <jsp:include page="LeftAdmin.jsp" />
    <main><div class="container">
        <section class="card">
            <div class="card-header"><div><h5>Top 10 sản phẩm bán chạy</h5><p>Những sản phẩm được khách hàng lựa chọn nhiều nhất.</p></div><form action="xuatExcelTop10ProductControl" method="get"><sakuga-button type="submit" class="ss-sk-sm">Xuất Excel</sakuga-button></form></div>
            <c:if test="${not empty mess}"><div class="alert alert-success" role="status"><c:out value="${mess}" /></div></c:if>
            <div class="card-body"><div class="table-responsive"><table class="table table-hover text-nowrap">
                <thead><tr><th scope="col">Mã sản phẩm</th><th scope="col">Tên sản phẩm</th><th scope="col">Hình ảnh</th><th scope="col">Giá bán</th><th scope="col">Đã bán</th></tr></thead>
                <tbody><c:forEach items="${listTop10Product}" var="t"><c:forEach items="${listAllProduct}" var="o"><c:if test="${t.productID == o.id}"><tr>
                    <td>#${o.id}</td><td><c:out value="${o.name}" /></td><td><img src="<c:out value='${o.image}'/>" alt="Ảnh sản phẩm" loading="lazy"></td><td><fmt:formatNumber value="${o.price}" maxFractionDigits="0" />đ</td><td><span class="admin-role admin-role--yes">${t.quantity} sản phẩm</span></td>
                </tr></c:if></c:forEach></c:forEach>
                <c:if test="${empty listTop10Product}"><tr class="admin-empty"><td colspan="5">Chưa có dữ liệu bán hàng để xếp hạng.</td></tr></c:if></tbody>
            </table></div></div>
        </section>
    </div></main>
</body>
</html>
