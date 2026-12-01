<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jspf/money.jspf" %>
<c:set var="adminTitle" value="Quản lý hóa đơn" scope="request" />
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Quản lý hóa đơn & Đơn hàng | Shoes Sneaker</title>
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
                        <h5><strong>Danh sách hóa đơn & Đơn hàng</strong></h5>
                        <p>Theo dõi các đơn hàng phát sinh, doanh thu và mặt hàng đã mua</p>
                    </div>
                    <div class="d-flex align-items-center flex-wrap gap-2">
                        <form action="xuatExcelControl" method="get" class="d-flex align-items-center gap-2 m-0"> 
                            <input oninput="searchByDate(this)" type="date" id="dateHoaDon" name="dateHoaDon" class="form-control" style="width: auto; min-width: 170px;" title="Lọc theo ngày xuất hóa đơn">
                            <sakuga-button type="submit" class="ss-sk-sm">Xuất Excel</sakuga-button> 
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
                                    <th scope="col" style="width: 100px;">Mã Đơn</th>
                                    <th scope="col">Tài khoản khách</th>
                                    <th scope="col">Tổng tiền (gồm VAT)</th>
                                    <th scope="col">Ngày xuất</th>
                                    <th scope="col" style="width: 130px;" class="text-center">Thao tác</th>
                                </tr>
                            </thead>
                            <tbody id="content">
                                <c:forEach items="${listAllInvoice}" var="i">
                                    <tr>
                                        <td><strong>#${i.maHD}</strong></td>
                                        <td>
                                            <c:set var="matchedAccount" value="" />
                                            <c:forEach items="${listAllAccount}" var="a">
                                                <c:if test="${i.accountID == a.id}">
                                                    <span class="font-weight-bold text-dark"><c:out value="${a.user}" /></span>
                                                    <c:set var="matchedAccount" value="${a.user}" />
                                                </c:if>
                                            </c:forEach>
                                            <c:if test="${empty matchedAccount}">
                                                <span class="text-muted">Khách vãng lai (#${i.accountID})</span>
                                            </c:if>
                                        </td>
                                        <td class="font-weight-bold text-danger">
                                            <fmt:formatNumber value="${i.total}" maxFractionDigits="0" />đ
                                        </td>
                                        <td>${i.date}</td> 
                                        <td class="text-center">
                                            <sakuga-button type="button" variant="secondary" class="ss-sk-sm"
                                                onclick="viewDetail(${i.maHD})">Xem chi tiết</sakuga-button>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty listAllInvoice}">
                                    <tr class="admin-empty">
                                        <td colspan="5">Chưa có hóa đơn nào được ghi nhận trong hệ thống.</td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table> 
                    </div>
                </div>
            </section>
        </div>
    </main>

    <!-- Modal xem chi tiết sản phẩm trong hóa đơn -->
    <div class="modal fade" id="detailModal" tabindex="-1" role="dialog" aria-labelledby="modalTitle" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered" role="document">
            <div class="modal-content">
                <div class="modal-header bg-dark text-white">
                    <h5 class="modal-title font-weight-bold text-white" id="modalTitle">Chi tiết đơn hàng</h5>
                    <button type="button" class="close text-white" data-dismiss="modal" aria-label="Đóng">&times;</button>
                </div>
                <div class="modal-body p-4" id="modalBodyContent">
                    <div class="ss-progress-holder" id="invoiceProgress">
                        <sakuga-progress label="Đang tải chi tiết đơn hàng"></sakuga-progress>
                    </div>
                    <div id="invoiceDetail"></div>
                </div>
                <div class="modal-footer">
                    <sakuga-button type="button" variant="secondary" class="ss-sk-sm"
                        data-dismiss="modal">Đóng</sakuga-button>
                </div>
            </div>
        </div>
    </div>

    <!-- Scripts -->
    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
    <script src="${pageContext.request.contextPath}/js/progress.js"></script>
    <script>
        function searchByDate(param) {
            var txtSearchDate = param.value;
            $.ajax({
                url: "${pageContext.request.contextPath}/searchAjaxHoaDon",
                type: "GET",
                data: {
                    ngayXuat: txtSearchDate
                },
                success: function (responseData) {
                    document.getElementById("content").innerHTML = responseData;
                }
            });
        }

        // --- Sakuga progress: thanh tien do khi tai chi tiet hoa don ---
        var invoiceFallbackTimer = null;

        function invoiceProgressBar() {
            return document.querySelector('#invoiceProgress sakuga-progress');
        }

        function setInvoiceProgress(value, instant) {
            var bar = invoiceProgressBar();
            if (bar && typeof bar.set === 'function') {
                bar.set(value, instant);
            }
        }

        // Thanh da tu chay het (mot nhip sau khi request xong) -> bo lop cho va de lo noi dung.
        document.addEventListener('sakuga:done', function (event) {
            if (!event.target || event.target.tagName !== 'SAKUGA-PROGRESS') {
                return;
            }
            if (invoiceFallbackTimer) {
                clearTimeout(invoiceFallbackTimer);
                invoiceFallbackTimer = null;
            }
            var holder = document.getElementById('invoiceProgress');
            if (holder) {
                holder.hidden = true;
            }
        });

        $('#detailModal').on('hidden.bs.modal', function () {
            var holder = document.getElementById('invoiceProgress');
            if (holder) {
                holder.hidden = false;
            }
            var bar = invoiceProgressBar();
            if (bar) {
                bar.reset();
            }
        });

        function viewDetail(maHD) {
            var holder = document.getElementById('invoiceProgress');
            var detail = document.getElementById('invoiceDetail');
            var bar = invoiceProgressBar();
            var barReady = !!(bar && typeof bar.set === 'function');

            $('#modalTitle').text('Chi tiết hóa đơn #' + maHD);
            detail.innerHTML = '';
            // progress.js khong tai duoc thi khong chan noi dung
            if (holder) {
                holder.hidden = !barReady;
            }
            if (barReady) {
                bar.reset();
                bar.set(0.05);
            }
            $('#detailModal').modal('show');

            $.ajax({
                url: '${pageContext.request.contextPath}/invoiceDetail',
                type: 'GET',
                data: {
                    action: 'detail',
                    maHD: maHD
                },
                xhr: function () {
                    var xhr = $.ajaxSettings.xhr();
                    if (xhr.addEventListener) {
                        xhr.addEventListener('progress', function (e) {
                            if (e.lengthComputable && e.total) {
                                setInvoiceProgress(Math.min(0.95, e.loaded / e.total));
                            }
                        });
                    }
                    return xhr;
                },
                success: function (data) {
                    detail.innerHTML = data;
                    setInvoiceProgress(1);
                    if (invoiceFallbackTimer) {
                        clearTimeout(invoiceFallbackTimer);
                    }
                    if (barReady) {
                        // luoi an toan: khong de lop cho mac ket neu su kien khong toi
                        invoiceFallbackTimer = setTimeout(function () {
                            if (holder) {
                                holder.hidden = true;
                            }
                        }, 4000);
                    }
                },
                error: function () {
                    if (holder) {
                        holder.hidden = true;
                    }
                    if (bar) {
                        bar.reset();
                    }
                    detail.innerHTML = '<div class="alert alert-danger text-center">Không thể tải chi tiết hóa đơn. Vui lòng thử lại sau!</div>';
                }
            });
        }
    </script>
</body>
</html>
