<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Hóa đơn của tôi - Shoe Sneaker Store</title>
        <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
        <meta http-equiv="x-ua-compatible" content="ie=edge">

        <!-- Font Awesome -->
        <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.11.2/css/all.css"/>
        <!-- Google Fonts Roboto -->
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap"/>
        <!-- Bootstrap CSS -->
        <link href="//maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css" rel="stylesheet"/>
        <!-- MDB -->
        <link rel="stylesheet" href="css/mdb.min.css"/>
        <!-- Custom styles -->
        <link rel="stylesheet" href="css/style.css"/>

        <style>
            body {
                background-color: #f8f9fa;
                padding-top: 80px;
            }
            .invoice-card {
                border: none;
                border-radius: 12px;
                box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            }
            .invoice-card .card-header {
                background: linear-gradient(135deg, #212529, #343a40);
                color: #fff;
                border-radius: 12px 12px 0 0;
            }
        </style>
    </head>
    <body>
        <jsp:include page="Menu.jsp"></jsp:include>

        <div class="container my-5">
            <div class="card invoice-card">
                <div class="card-header py-3">
                    <h4 class="mb-0 text-center font-weight-bold"><i class="fas fa-file-invoice-dollar mr-2"></i> Lịch Sử Đơn Hàng Của Bạn: ${user}</h4>
                </div>

                <div class="card-body p-4">
                    <c:if test="${mess != null}">
                        <div class="alert alert-success alert-dismissible fade show" role="alert">
                            ${mess}
                            <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                                <span aria-hidden="true">&times;</span>
                            </button>
                        </div>
                    </c:if>

                    <div class="table-responsive">
                        <table class="table table-hover text-center align-middle">
                            <thead class="thead-light">
                                <tr>
                                    <th scope="col">Mã Đơn</th>
                                    <th scope="col">Ngày Đặt</th>
                                    <th scope="col">Tổng Tiền (Gồm VAT)</th>
                                    <th scope="col">Thao Tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${invoices}" var="invoice">
                                    <tr>
                                        <td><strong>#${invoice.maHD}</strong></td>
                                        <td>${invoice.date}</td>
                                        <td class="text-danger font-weight-bold">$${String.format("%.2f", invoice.total)}</td>
                                        <td>
                                            <button class="btn btn-outline-primary btn-sm waves-effect" onclick="viewDetail(${invoice.maHD})">
                                                <i class="fas fa-eye mr-1"></i> Xem chi tiết
                                            </button>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty invoices}">
                                    <tr>
                                        <td colspan="4" class="py-5 text-muted">
                                            <i class="fas fa-shopping-bag fa-3x mb-3 d-block text-secondary"></i>
                                            Bạn chưa có đơn hàng nào. <a href="shop" class="font-weight-bold text-primary">Mua sắm ngay!</a>
                                        </td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        <!-- Modal xem chi tiết sản phẩm trong hóa đơn -->
        <div class="modal fade" id="detailModal" tabindex="-1" role="dialog" aria-labelledby="modalTitle" aria-hidden="true">
            <div class="modal-dialog modal-lg modal-dialog-centered" role="document">
                <div class="modal-content">
                    <div class="modal-header bg-dark text-white">
                        <h5 class="modal-title font-weight-bold" id="modalTitle">Chi tiết đơn hàng</h5>
                        <button type="button" class="close text-white" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body p-3" id="modalBodyContent">
                        <div class="text-center py-4">
                            <div class="spinner-border text-primary" role="status">
                                <span class="sr-only">Đang tải...</span>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary btn-sm" data-dismiss="modal">Đóng</button>
                    </div>
                </div>
            </div>
        </div>

        <jsp:include page="Footer.jsp"></jsp:include>

        <!-- Scripts -->
        <script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.12.9/umd/popper.min.js"></script>
        <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js"></script>
        <script>
            function viewDetail(maHD) {
                $('#modalTitle').text('Chi tiết đơn hàng #' + maHD);
                $('#modalBodyContent').html('<div class="text-center py-4"><div class="spinner-border text-primary" role="status"><span class="sr-only">Đang tải...</span></div></div>');
                $('#detailModal').modal('show');

                $.ajax({
                    url: '${pageContext.request.contextPath}/invoiceDetail',
                    type: 'GET',
                    data: {
                        action: 'detail',
                        maHD: maHD
                    },
                    success: function (data) {
                        $('#modalBodyContent').html(data);
                    },
                    error: function () {
                        $('#modalBodyContent').html('<div class="alert alert-danger text-center">Không thể tải chi tiết đơn hàng. Vui lòng thử lại sau!</div>');
                    }
                });
            }
        </script>
    </body>
</html>
