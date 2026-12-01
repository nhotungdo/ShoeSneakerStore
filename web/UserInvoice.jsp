<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jspf/money.jspf" %>
<c:set var="pageTitle" value="Hóa đơn của tôi — Shoes Sneaker" scope="request" />
<c:set var="pageDesc" value="Theo dõi lịch sử đơn hàng và xem chi tiết hóa đơn của bạn." scope="request" />
<%@ include file="/WEB-INF/jspf/head.jspf" %>
</head>

<body class="ss-page">
    <jsp:include page="Menu.jsp" />

    <main class="ss-main">
        <div class="ss-container">
            <ul class="ss-breadcrumb">
                <li><a href="${ssCtx}/home">Trang chủ</a></li>
                <li class="is-current">Hóa đơn của tôi</li>
            </ul>

            <div class="ss-section__head" data-fx-reveal>
                <div>
                    <span class="ss-section__index">Account / Orders</span>
                    <h1 class="ss-section__title">Lịch sử đơn hàng</h1>
                    <p class="ss-section__desc">
                        Xin chào <strong><c:out value="${user}" /></strong> — toàn bộ đơn sneaker bạn đã đặt
                        đều được lưu tại đây.
                    </p>
                </div>
                <a class="ss-btn ss-btn--outline ss-btn--sm" href="${ssCtx}/shop">
                    <i class="fa fa-shopping-bag" aria-hidden="true"></i> Tiếp tục mua sắm
                </a>
            </div>

            <c:if test="${not empty placedMaHD}">
                <section class="ss-order-success" data-fx-reveal>
                    <div class="ss-order-success__icon"><i class="fa fa-check" aria-hidden="true"></i></div>
                    <div class="ss-order-success__body">
                        <span class="ss-eyebrow">Order confirmed</span>
                        <h2 class="ss-summary__title" style="font-size: 20px; margin: 2px 0 6px;">Đặt hàng thành công!</h2>
                        <p class="ss-order-success__meta">
                            Mã đơn <strong>#${placedMaHD}</strong>
                            <c:if test="${not empty placedOrder}">
                                · Tổng thanh toán
                                <strong><fmt:formatNumber value="${placedOrder.total}" maxFractionDigits="0" />đ</strong>
                            </c:if>
                        </p>
                        <c:if test="${not empty placedOrder}">
                            <ul class="ss-order-success__contact">
                                <li><i class="fa fa-user" aria-hidden="true"></i>
                                    <c:out value="${placedOrder.receiverName}" /> · <c:out value="${placedOrder.receiverPhone}" /></li>
                                <li><i class="fa fa-map-marker" aria-hidden="true"></i>
                                    <c:out value="${placedOrder.shippingAddress}" /></li>
                                <li><i class="fa fa-envelope-o" aria-hidden="true"></i>
                                    <c:out value="${placedOrder.receiverEmail}" /></li>
                                <c:if test="${not empty placedPaymentMethod}">
                                    <li><i class="fa fa-credit-card" aria-hidden="true"></i>
                                        ${placedPaymentMethod == 'QR' ? 'Chuyển khoản VietQR / Mobile Banking' : 'Thanh toán khi nhận hàng (COD)'}</li>
                                </c:if>
                            </ul>
                        </c:if>
                        <div style="display: flex; gap: 8px; flex-wrap: wrap;">
                            <sakuga-button type="button" class="ss-sk-sm" onclick="viewDetail(${placedMaHD})">
                                Xem chi tiết đơn
                            </sakuga-button>
                            <a class="ss-btn ss-btn--ghost ss-btn--sm" href="${ssCtx}/shop">Tiếp tục mua sắm</a>
                        </div>
                    </div>
                </section>
            </c:if>

            <c:if test="${not empty mess}">
                <div class="ss-alert ss-alert--success" role="status"><c:out value="${mess}" /></div>
            </c:if>

            <c:choose>
                <c:when test="${empty invoices}">
                    <div class="ss-empty">
                        <div class="ss-empty__icon"><i class="fa fa-file-text-o" aria-hidden="true"></i></div>
                        <h3>Bạn chưa có đơn hàng nào</h3>
                        <p style="max-width: 42ch; margin: 0 auto 20px;">
                            Mỗi khi hoàn tất đặt hàng, chi tiết đơn và hóa đơn thanh toán sẽ xuất hiện tại đây.
                        </p>
                        <a class="ss-btn ss-btn--primary ss-btn--lg" href="${ssCtx}/shop">
                            Mua sắm ngay <i class="fa fa-arrow-right" aria-hidden="true"></i>
                        </a>
                    </div>
                </c:when>

                <c:otherwise>
                    <div class="ss-panel">
                        <div class="ss-spread" style="margin-bottom: 14px;">
                            <span class="ss-section__index">Orders / ${invoices.size()}</span>
                            <span class="ss-muted" style="font-size: 11px;">Cập nhật mới nhất trước</span>
                        </div>
                        <div class="ss-table-wrap">
                            <table class="ss-table">
                                <thead>
                                    <tr>
                                        <th scope="col">Mã đơn</th>
                                        <th scope="col">Ngày đặt</th>
                                        <th scope="col">Trạng thái</th>
                                        <th scope="col">Tổng tiền (gồm VAT)</th>
                                        <th scope="col" class="text-right">Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${invoices}" var="invoice">
                                        <tr>
                                            <td><strong style="font-family: var(--font-mono);">#${invoice.maHD}</strong></td>
                                            <td><c:out value="${invoice.date}" /></td>
                                            <td>
                                                <span class="ss-invoice-status">
                                                    <i class="fa fa-check-circle" aria-hidden="true"></i> Đang chuẩn bị hàng
                                                </span>
                                            </td>
                                            <td>
                                                <span class="ss-price__now">
                                                    <fmt:formatNumber value="${invoice.total}" maxFractionDigits="0" />đ
                                                </span>
                                            </td>
                                            <td class="text-right">
                                                <sakuga-button type="button" variant="secondary" class="ss-sk-sm"
                                                    onclick="viewDetail(${invoice.maHD})">Xem chi tiết</sakuga-button>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="ss-modal" id="detailModal" role="dialog" aria-modal="true" aria-labelledby="modalTitle">
            <div class="ss-modal__dialog" style="max-width: 760px;">
                <div class="ss-modal__head">
                    <h2 class="ss-modal__title" id="modalTitle">Chi tiết đơn hàng</h2>
                    <div style="display: flex; gap: 8px; align-items: center;">
                        <sakuga-button type="button" variant="secondary" class="ss-sk-sm"
                            onclick="window.print()" title="In đơn hàng">In</sakuga-button>
                        <button class="ss-modal__close" type="button" id="ssModalClose" aria-label="Đóng">&times;</button>
                    </div>
                </div>
                <div class="ss-modal__body" id="invoiceDetailBody" style="padding: 24px;"></div>
            </div>
        </div>
    </main>

    <jsp:include page="Footer.jsp" />

    <script>
        var ssCtx = '${pageContext.request.contextPath}';
        var ssModal = document.getElementById('detailModal');
        var ssModalBody = document.getElementById('invoiceDetailBody');
        var ssModalTitle = document.getElementById('modalTitle');

        function viewDetail(maHD) {
            ssModalTitle.textContent = 'Chi tiết đơn hàng #' + maHD;
            ssModalBody.innerHTML = '<div class="ss-loading">Đang tải chi tiết đơn hàng...</div>';
            ssOpenModal();

            var xhr = new XMLHttpRequest();
            xhr.open('GET', ssCtx + '/invoiceDetail?action=detail&maHD=' + encodeURIComponent(maHD), true);
            xhr.onload = function () {
                ssModalBody.innerHTML = xhr.status === 200
                    ? xhr.responseText
                    : '<div class="ss-alert ss-alert--error">Không thể tải chi tiết đơn hàng. Vui lòng thử lại sau.</div>';
            };
            xhr.send();
        }

        function ssOpenModal() {
            ssModal.classList.add('is-open');
            document.body.style.overflow = 'hidden';
        }

        function ssCloseModal() {
            ssModal.classList.remove('is-open');
            document.body.style.overflow = '';
        }

        document.getElementById('ssModalClose').addEventListener('click', ssCloseModal);
        ssModal.addEventListener('click', function (event) {
            if (event.target === ssModal) {
                ssCloseModal();
            }
        });
        document.addEventListener('keydown', function (event) {
            if (event.key === 'Escape') {
                ssCloseModal();
            }
        });
    </script>
</body>
</html>
