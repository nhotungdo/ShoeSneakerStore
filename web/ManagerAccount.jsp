<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="adminTitle" value="Quản lý tài khoản" scope="request" />
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Quản lý tài khoản | Shoes Sneaker</title>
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
                        <h5><strong>Quản lý tài khoản người dùng</strong></h5>
                        <p>Danh sách tài khoản khách hàng, người bán hàng và quản trị viên</p>
                    </div>
                    <div class="d-flex align-items-center gap-2">
                        <button type="button" class="btn btn-success" data-toggle="modal" data-target="#addAccountModal">
                            <i class="fas fa-user-plus mr-1" aria-hidden="true"></i> Thêm tài khoản mới
                        </button>
                        <form action="xuatExcelAccountControl" method="get" class="m-0"> 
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
                                    <th scope="col">Tên người dùng</th>
                                    <th scope="col">Email liên hệ</th>
                                    <th scope="col">Quyền bán hàng</th>
                                    <th scope="col">Quyền quản trị</th>
                                    <th scope="col" style="width: 120px;" class="text-center">Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${listA}" var="o">
                                    <tr>
                                        <td><strong>#${o.id}</strong></td>
                                        <td>
                                            <div class="d-flex align-items-center gap-2">
                                                <span class="admin-avatar" style="width: 32px; height: 32px; font-size: 11px;">
                                                    <i class="fas fa-user" aria-hidden="true"></i>
                                                </span>
                                                <span class="font-weight-bold text-dark"><c:out value="${o.user}" /></span>
                                            </div>
                                        </td>
                                        <td><c:out value="${o.email}" /></td>
                                        <td>
                                            <span class="admin-role ${o.isSell == 1 ? 'admin-role--yes' : ''}">
                                                <i class="fas ${o.isSell == 1 ? 'fa-check-circle mr-1 text-success' : 'fa-times-circle mr-1 text-muted'}"></i>
                                                ${o.isSell == 1 ? 'Người bán hàng' : 'Khách hàng'}
                                            </span>
                                        </td>
                                        <td>
                                            <span class="admin-role ${o.isAdmin == 1 ? 'admin-role--yes' : ''}">
                                                <i class="fas ${o.isAdmin == 1 ? 'fa-shield-alt mr-1 text-danger' : 'fa-user mr-1 text-muted'}"></i>
                                                ${o.isAdmin == 1 ? 'Quản trị viên' : 'Thường'}
                                            </span>
                                        </td>
                                        <td class="text-center">
                                            <c:choose>
                                                <c:when test="${sessionScope.acc.id == o.id}">
                                                    <span class="badge badge-light border px-2 py-1 text-muted">Đang đăng nhập</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <a href="deleteAccount?id=${o.id}" class="btn btn-danger btn-sm" onclick="return confirm('Bạn có chắc chắn muốn xóa tài khoản ${o.user}?');" title="Xóa tài khoản">
                                                        <i class="fas fa-trash-alt" aria-hidden="true"></i> Xóa
                                                    </a>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty listA}">
                                    <tr class="admin-empty">
                                        <td colspan="6">Chưa có tài khoản nào được ghi nhận.</td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </section>
        </div>
    </main>

    <!-- Modal Thêm Tài Khoản -->
    <div id="addAccountModal" class="modal fade" tabindex="-1" role="dialog" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" role="document">
            <div class="modal-content">
                <form action="addAccount" method="post">
                    <div class="modal-header">						
                        <h5 class="modal-title font-weight-bold">Tạo tài khoản mới</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Đóng">&times;</button>
                    </div>
                    <div class="modal-body">					
                        <div class="form-group">
                            <label class="font-weight-bold">Tên đăng nhập (*)</label>
                            <input name="user" type="text" class="form-control" placeholder="Nhập username" required>
                        </div>
                        <div class="form-group">
                            <label class="font-weight-bold">Mật khẩu (*)</label>
                            <input name="pass" type="password" class="form-control" placeholder="Nhập mật khẩu" required>
                        </div>
                        <div class="form-group">
                            <label class="font-weight-bold">Email (*)</label>
                            <input name="email" type="email" class="form-control" placeholder="example@email.com" required>
                        </div>
                        <div class="p-3 bg-light rounded border mb-2">
                            <label class="font-weight-bold mb-2 d-block">Phân quyền tài khoản</label>
                            <div class="form-check mb-2">
                                <input name="isSell" value="1" type="checkbox" class="form-check-input" id="isSell">
                                <label class="form-check-label font-weight-normal" for="isSell">
                                    Quyền người bán hàng (Được thêm và quản lý sản phẩm của mình)
                                </label>
                            </div>
                            <div class="form-check">
                                <input name="isAdmin" value="1" type="checkbox" class="form-check-input" id="isAdmin">
                                <label class="form-check-label font-weight-normal" for="isAdmin">
                                    Quyền quản trị viên (Toàn quyền quản trị hệ thống và xem báo cáo)
                                </label>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-default" data-dismiss="modal">Hủy bỏ</button>
                        <button type="submit" class="btn btn-success"><i class="fas fa-check mr-1"></i> Tạo tài khoản</button>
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
