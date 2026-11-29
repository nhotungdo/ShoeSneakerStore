<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jspf/money.jspf" %>
<c:set var="adminTitle" value="Quản lý sản phẩm" scope="request" />
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Quản lý sản phẩm | Shoes Sneaker</title>
    <%@ include file="/WEB-INF/jspf/typography.jspf" %>
    <%@ include file="/WEB-INF/jspf/admin-head.jspf" %>
</head>
<body class="ss-admin">
    <jsp:include page="LeftAdmin.jsp" />
    <main>
        <div class="container">
            <section class="card">
                <div class="card-header">
                    <div>
                        <h5><strong>Quản lý sản phẩm</strong></h5>
                        <p>Danh sách tất cả giày sneaker trong hệ thống cửa hàng</p>
                    </div>
                    <div class="d-flex align-items-center gap-2">
                        <button type="button" class="btn btn-success" data-toggle="modal" data-target="#addEmployeeModal">
                            <i class="fas fa-plus" aria-hidden="true"></i> Thêm sản phẩm mới
                        </button>
                        <c:if test="${sessionScope.acc.isAdmin == 1}">
                            <form action="xuatExcelProductControl" method="get" class="m-0"> 
                                <button type="submit" class="btn btn-primary">
                                    <i class="fas fa-file-excel mr-1" aria-hidden="true"></i> Xuất Excel
                                </button> 
                            </form>   
                        </c:if>
                    </div>
                </div>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger" role="alert">
                        <c:out value="${error}" />
                    </div>
                </c:if>
                <c:if test="${not empty mess}">
                    <div class="alert alert-success" role="alert">
                        <c:out value="${mess}" />
                    </div>
                </c:if>

                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-hover text-nowrap">
                            <thead>
                                <tr>
                                    <th scope="col" style="width: 70px;">Mã</th>
                                    <th scope="col" style="width: 80px;">Hình ảnh</th>
                                    <th scope="col">Tên sản phẩm</th>
                                    <th scope="col">Giá bán</th>
                                    <th scope="col" style="width: 120px;" class="text-center">Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${listP}" var="o">
                                    <tr>
                                        <td><strong>#${o.id}</strong></td>
                                        <td>
                                            <img src="<c:out value='${o.image}'/>" alt="${o.name}" loading="lazy" style="width: 52px; height: 52px; object-fit: cover; border-radius: 8px;">
                                        </td>
                                        <td>
                                            <div class="font-weight-bold text-dark"><c:out value="${o.name}" /></div>
                                            <small class="text-muted"><c:out value="${o.model}" /> · <c:out value="${o.color}" /></small>
                                        </td>
                                        <td class="font-weight-bold text-danger">
                                            <fmt:formatNumber value="${o.price}" maxFractionDigits="0" />đ
                                        </td>
                                        <td class="text-center">
                                            <a href="loadProduct?pid=${o.id}" class="btn btn-warning btn-sm" title="Sửa sản phẩm">
                                                <i class="fas fa-pen" aria-hidden="true"></i> Sửa
                                            </a>
                                            <a href="delete?pid=${o.id}" class="btn btn-danger btn-sm" onclick="return confirm('Bạn có chắc chắn muốn xóa sản phẩm #${o.id}?');" title="Xóa sản phẩm">
                                                <i class="fas fa-trash-alt" aria-hidden="true"></i> Xóa
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty listP}">
                                    <tr class="admin-empty">
                                        <td colspan="5">Không có sản phẩm nào được hiển thị.</td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>

                    <c:if test="${endPage > 1}">
                        <div class="clearfix">
                            <ul class="pagination">
                                <c:if test="${tag > 1}">
                                    <li class="page-item">
                                        <a href="manager?index=${tag-1}" class="page-link"><i class="fas fa-chevron-left"></i> Trước</a>
                                    </li>
                                </c:if> 	
                                <c:forEach begin="1" end="${endPage}" var="i">
                                    <li class="page-item ${tag == i ? 'active' : ''}">
                                        <a href="manager?index=${i}" class="page-link">${i}</a>
                                    </li>  
                                </c:forEach>
                                <c:if test="${tag < endPage}">
                                    <li class="page-item">
                                        <a href="manager?index=${tag+1}" class="page-link">Sau <i class="fas fa-chevron-right"></i></a>
                                    </li>
                                </c:if> 	
                            </ul>
                        </div>
                    </c:if>
                </div>
            </section>
        </div>
    </main>

    <!-- Modal Thêm Sản Phẩm -->
    <div id="addEmployeeModal" class="modal fade admin-product-modal" tabindex="-1" role="dialog" aria-hidden="true">
        <div class="modal-dialog modal-lg" role="document">
            <div class="modal-content">
                <form action="add" method="post">
                    <div class="modal-header">						
                        <h5 class="modal-title font-weight-bold">Thêm sản phẩm sneaker mới</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Đóng">&times;</button>
                    </div>
                    <div class="modal-body admin-product-fields">
                        <div class="form-group" style="grid-column: 1 / -1;">
                            <label class="font-weight-bold">Tên sản phẩm (*)</label>
                            <input name="name" type="text" class="form-control" placeholder="Ví dụ: Nike Air Force 1 '07" required>
                        </div>
                        <div class="form-group">
                            <label class="font-weight-bold">Giá bán (đ) (*)</label>
                            <input name="price" type="number" min="0" step="1" class="form-control" placeholder="Ví dụ: 2500000" required>
                        </div>
                        <div class="form-group">
                            <label class="font-weight-bold">Danh mục (*)</label>
                            <select name="category" class="form-control" required>
                                <c:forEach items="${listCC}" var="o">
                                    <option value="${o.cid}"><c:out value="${o.cname}" /></option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Dòng sản phẩm (Model)</label>
                            <input name="model" type="text" class="form-control" placeholder="Ví dụ: Air Force 1">
                        </div>
                        <div class="form-group">
                            <label>Màu sắc</label>
                            <input name="color" type="text" class="form-control" placeholder="Ví dụ: Trắng / Đỏ / Đen">
                        </div>
                        <div class="form-group" style="grid-column: 1 / -1;">
                            <label>Đường dẫn hình ảnh chính (URL)</label>
                            <input name="image" type="url" class="form-control" placeholder="https://example.com/shoe.jpg" id="addImgMain">
                        </div>
                        <div class="form-group">
                            <label>Hình ảnh phụ 2</label>
                            <input name="image2" type="url" class="form-control" placeholder="https://example.com/shoe2.jpg">
                        </div>
                        <div class="form-group">
                            <label>Hình ảnh phụ 3</label>
                            <input name="image3" type="url" class="form-control" placeholder="https://example.com/shoe3.jpg">
                        </div>
                        <div class="form-group">
                            <label>Hình ảnh phụ 4</label>
                            <input name="image4" type="url" class="form-control" placeholder="https://example.com/shoe4.jpg">
                        </div>
                        <div class="form-group">
                            <label>Thông tin giao hàng</label>
                            <input name="delivery" type="text" class="form-control" placeholder="Ví dụ: Giao hàng toàn quốc 2-4 ngày" value="Giao hàng toàn quốc từ 2 - 4 ngày làm việc">
                        </div>
                        <div class="form-group" style="grid-column: 1 / -1;">
                            <label class="font-weight-bold">Tiêu đề tóm tắt (*)</label>
                            <textarea name="title" class="form-control" rows="2" placeholder="Tóm tắt điểm nhấn của giày..." required></textarea>
                        </div>
                        <div class="form-group" style="grid-column: 1 / -1;">
                            <label>Mô tả chi tiết sản phẩm</label>
                            <textarea name="description" class="form-control" rows="4" placeholder="Mô tả chất liệu, thiết kế, công nghệ đế..."></textarea>
                        </div>
                    </div>
                    <div class="modal-footer">  
                        <button type="button" class="btn btn-default" data-dismiss="modal">Hủy bỏ</button>
                        <button type="submit" class="btn btn-success"><i class="fas fa-check mr-1"></i> Thêm sản phẩm</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Bootstrap 4 JS dependencies for modal -->
    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
