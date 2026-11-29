<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="adminTitle" value="Chỉnh sửa sản phẩm" scope="request" />
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Chỉnh sửa sản phẩm | Shoes Sneaker</title>
    <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.11.2/css/all.css">
    <%@ include file="/WEB-INF/jspf/typography.jspf" %>
    <%@ include file="/WEB-INF/jspf/admin-head.jspf" %>
</head>
<body class="ss-admin">
    <jsp:include page="LeftAdmin.jsp" />
    <main><div class="container">
        <form class="card" action="${pageContext.request.contextPath}/edit" method="post">
            <div class="card-header"><div><h5>Thông tin sản phẩm #${detail.id}</h5><p>Cập nhật nội dung và giá bán của sản phẩm.</p></div><a class="btn btn-default" href="${pageContext.request.contextPath}/manager">← Danh sách sản phẩm</a></div>
            <div class="card-body admin-product-form">
                <input value="${detail.id}" name="id" type="hidden">
                <div class="form-group"><label for="edit-name">Tên sản phẩm</label><input id="edit-name" name="name" value="<c:out value='${detail.name}'/>" type="text" class="form-control" required></div>
                <div class="form-group"><label for="edit-price">Giá bán (đ)</label><input id="edit-price" name="price" value="${detail.price}" type="number" min="0" step="any" class="form-control"></div>
                <div class="form-group"><label for="edit-image">Đường dẫn hình ảnh chính</label><input id="edit-image" name="image" value="<c:out value='${detail.image}'/>" type="text" class="form-control"></div>
                <div class="form-group"><label for="edit-image2">Hình ảnh bổ sung 2</label><input id="edit-image2" name="image2" value="<c:out value='${detail.image2}'/>" type="text" class="form-control"></div>
                <div class="form-group"><label for="edit-image3">Hình ảnh bổ sung 3</label><input id="edit-image3" name="image3" value="<c:out value='${detail.image3}'/>" type="text" class="form-control"></div>
                <div class="form-group"><label for="edit-image4">Hình ảnh bổ sung 4</label><input id="edit-image4" name="image4" value="<c:out value='${detail.image4}'/>" type="text" class="form-control"></div>
                <div class="form-group"><label for="edit-model">Dòng sản phẩm</label><input id="edit-model" name="model" value="<c:out value='${detail.model}'/>" type="text" class="form-control" required></div>
                <div class="form-group"><label for="edit-color">Màu sắc</label><input id="edit-color" name="color" value="<c:out value='${detail.color}'/>" type="text" class="form-control" required></div>
                <div class="form-group"><label for="edit-delivery">Thông tin giao hàng</label><textarea id="edit-delivery" name="delivery" class="form-control" rows="3" required><c:out value="${detail.delivery}" /></textarea></div>
                <div class="form-group"><label for="edit-category">Danh mục</label><select id="edit-category" name="category" class="form-select"><c:forEach items="${listCC}" var="o"><option value="${o.cid}"><c:out value="${o.cname}" /></option></c:forEach></select></div>
                <div class="form-group admin-form-wide"><label for="edit-title">Tiêu đề giới thiệu</label><textarea id="edit-title" name="title" class="form-control" rows="2" required><c:out value="${detail.title}" /></textarea></div>
                <div class="form-group admin-form-wide"><label for="edit-description">Mô tả sản phẩm</label><textarea id="edit-description" name="description" class="form-control" rows="5"><c:out value="${detail.description}" /></textarea></div>
            </div>
            <div class="admin-form-actions"><a class="btn btn-default" href="${pageContext.request.contextPath}/manager">Hủy thay đổi</a><button type="submit" class="btn btn-success"><i class="fas fa-check" aria-hidden="true"></i> Lưu thay đổi</button></div>
        </form>
    </div></main>
</body>
</html>
