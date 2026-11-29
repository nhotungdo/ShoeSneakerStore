<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="adminTitle" value="Quản lý nhà cung cấp" scope="request" />
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Quản lý nhà cung cấp | Shoes Sneaker</title>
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
                        <h5><strong>Quản lý đối tác & Nhà cung cấp</strong></h5>
                        <p>Danh sách các đối tác cung ứng giày và thương hiệu cho cửa hàng</p>
                    </div>
                    <div class="d-flex align-items-center gap-2">
                        <button type="button" class="btn btn-success" data-toggle="modal" data-target="#addSupplierModal">
                            <i class="fas fa-plus mr-1" aria-hidden="true"></i> Thêm nhà cung cấp mới
                        </button>
                        <form action="xuatExcelSupplierControl" method="get" class="m-0"> 
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-file-excel mr-1" aria-hidden="true"></i> Xuất Excel
                            </button> 
                        </form>    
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
                                    <th scope="col">Tên nhà cung cấp</th>
                                    <th scope="col">Số điện thoại</th>
                                    <th scope="col">Email</th> 
                                    <th scope="col">Địa chỉ kho / trụ sở</th> 
                                    <th scope="col">Thương hiệu cung ứng</th> 
                                    <th scope="col" style="width: 100px;" class="text-center">Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${listAllSupplier}" var="o">
                                    <tr>
                                        <td><strong>#${o.idSupplier}</strong></td>
                                        <td>
                                            <div class="font-weight-bold text-dark">
                                                <i class="fas fa-building text-secondary mr-1"></i> <c:out value="${o.nameSupplier}" />
                                            </div>
                                        </td>
                                        <td>
                                            <a href="tel:${o.phoneSupplier}" class="text-primary font-weight-bold">
                                                <i class="fas fa-phone-alt mr-1"></i> <c:out value="${o.phoneSupplier}" />
                                            </a>
                                        </td>
                                        <td>
                                            <a href="mailto:${o.emailSupplier}" class="text-dark">
                                                <i class="far fa-envelope mr-1 text-muted"></i> <c:out value="${o.emailSupplier}" />
                                            </a>
                                        </td>
                                        <td><c:out value="${o.addressSupplier}" /></td> 
                                        <td>
                                            <c:forEach items="${listAllCategory}" var="t">
                                                <c:if test="${o.cateID == t.cid}">
                                                    <span class="badge badge-light border text-dark font-weight-bold px-2 py-1">
                                                        <i class="fas fa-tag mr-1 text-danger"></i> <c:out value="${t.cname}" />
                                                    </span>
                                                </c:if> 
                                            </c:forEach> 
                                        </td>
                                        <td class="text-center">
                                            <a href="deleteSupplier?id=${o.idSupplier}" class="btn btn-danger btn-sm" onclick="return confirm('Bạn có chắc chắn muốn xóa nhà cung cấp #${o.idSupplier} (${o.nameSupplier})?');" title="Xóa nhà cung cấp">
                                                <i class="fas fa-trash-alt" aria-hidden="true"></i> Xóa
                                            </a>
                                        </td> 
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty listAllSupplier}">
                                    <tr class="admin-empty">
                                        <td colspan="7">Chưa có nhà cung cấp nào trong danh sách.</td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </section>
        </div>
    </main>

    <!-- Modal Thêm Nhà Cung Cấp -->
    <div id="addSupplierModal" class="modal fade" tabindex="-1" role="dialog" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" role="document">
            <div class="modal-content">
                <form action="addSupplier" method="post">
                    <div class="modal-header">						
                        <h5 class="modal-title font-weight-bold">Thêm nhà cung cấp mới</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Đóng">&times;</button>
                    </div>
                    <div class="modal-body">					
                        <div class="form-group">
                            <label class="font-weight-bold">Tên nhà cung cấp (*)</label>
                            <input name="nameSupplier" type="text" class="form-control" placeholder="Ví dụ: Công ty TNHH Phân Phối Nike VN" required>
                        </div>
                        <div class="form-group">
                            <label class="font-weight-bold">Số điện thoại (*)</label>
                            <input name="phoneSupplier" type="tel" class="form-control" placeholder="Ví dụ: 0912345678" required>
                        </div>
                        <div class="form-group">
                            <label class="font-weight-bold">Email liên hệ (*)</label>
                            <input name="emailSupplier" type="email" class="form-control" placeholder="contact@supplier.vn" required>
                        </div>
                        <div class="form-group">
                            <label class="font-weight-bold">Địa chỉ kho / trụ sở (*)</label>
                            <input name="addressSupplier" type="text" class="form-control" placeholder="Số nhà, đường, quận/huyện, tỉnh/thành..." required>
                        </div>
                        <div class="form-group">
                            <label class="font-weight-bold">Phân phối thương hiệu</label>
                            <select name="cateID" class="form-control">
                                <c:forEach items="${listAllCategory}" var="t">
                                    <option value="${t.cid}"><c:out value="${t.cname}" /></option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-default" data-dismiss="modal">Hủy bỏ</button>
                        <button type="submit" class="btn btn-success"><i class="fas fa-check mr-1"></i> Thêm đối tác</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Scripts -->
    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
