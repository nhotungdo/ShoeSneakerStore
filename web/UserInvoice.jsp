<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jspf/money.jspf" %>
<c:set var="pageTitle" value="Hóa đơn của tôi — Shoes Sneaker" scope="request" />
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

            <div class="ss-section__head">
                <div>
                    <h1 class="ss-section__title">Lịch sử đơn hàng của tôi</h1>
                    <p class="ss-section__desc">
                        Xin chào <strong><c:out value="${user}" /></strong> — đây là toàn bộ đơn hàng sneaker bạn đã đặt.
                    </p>
                </div>
                <a class="ss-btn ss-btn--outline ss-btn--sm" href="${ssCtx}/shop">
                    <i class="fa fa-shopping-bag mr-1"></i> Tiếp tục mua sắm
                </a>
            </div>

            <c:if test="${not empty mess}">
                <div class="ss-alert ss-alert--success" role="status"><c:out value="${mess}" /></div>
            </c:if>

            <c:choose>
                <c:when test="${empty invoices}">
                    <div class="ss-empty" style="text-align: center; padding: 60px 20px;">
                        <div class="ss-empty__icon" style="font-size: 64px; color: var(--ss-text-soft); margin-bottom: 16px;">
                            <i class="fa fa-file-text-o" aria-hidden="true"></i>
                        </div>
                        <h3 style="font-size: 22px; font-weight: 700; margin-bottom: 8px;">Bạn chưa có đơn hàng nào</h3>
                        <p style="color: var(--ss-text-muted); max-width: 420px; margin: 0 auto 24px;">
                            Mỗi khi bạn hoàn tất đặt hàng, chi tiết đơn và hóa đơn thanh toán sẽ xuất hiện tại đây.
                        </p>
                        <a class="ss-btn ss-btn--primary ss-btn--lg" href="${ssCtx}/shop">
                            <i class="fa fa-arrow-right mr-1"></i> Mua sắm ngay
                        </a>
                    </div>
                </c:when>

                <c:otherwise>
                    <div class="ss-panel">
                        <div class="ss-table-wrap">
                            <table class="ss-table">
                                <thead>
                                    <tr>
                                        <th scope="col" style="width: 100px;">Mã đơn</th>
                                        <th scope="col">Ngày đặt</th>
                                        <th scope="col">Trạng thái giao hàng</th>
                                        <th scope="col">Tổng tiền (gồm VAT)</th>
                                        <th scope="col" class="text-right">Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${invoices}" var="invoice">
                                        <tr>
                                            <td><strong>#${invoice.maHD}</strong></td>
                                            <td><c:out value="${invoice.date}" /></td>
                                            <td>
                                                <span class="badge" style="background: var(--ss-success-bg); color: var(--ss-success); font-weight: 600; padding: 6px 10px; border-radius: 999px;">
                                                    <i class="fa fa-check-circle mr-1"></i> Đang chuẩn bị hàng
                                                </span>
                                            </td>
                                            <td>
                                                <span class="ss-price__now font-weight-bold" style="color: var(--ss-accent-600);">
                                                    <fmt:formatNumber value="${invoice.total}" maxFractionDigits="0" />đ
                                                </span>
                                            </td>
                                            <td class="text-right">
                                                <button class="ss-btn ss-btn--outline ss-btn--sm" type="button"
                                                    onclick="viewDetail(${invoice.maHD})">
                                                    <i class="fa fa-eye" aria-hidden="true"></i> Xem chi tiết
                                                </button>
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
                        <button class="ss-btn ss-btn--ghost ss-btn--sm" onclick="window.print()" type="button" title="In đơn hàng">
                            <i class="fa fa-print mr-1"></i> In
                        </button>
                        <button class="ss-modal__close" type="button" id="ssModalClose" aria-label="Đóng">&times;</button>
                    </div>
                </div>
                <div class="ss-modal__body" id="invoiceDetailBody" style="padding: 24px;"></div>
            </div>
        </div>
    </main>

    <jsp:include page="Footer.jsp" />

    <script>
        var ssModal = document.getElementById('detailModal');
        var ssModalBody = document.getElementById('invoiceDetailBody');
        var ssModalTitle = document.getElementById('modalTitle');

        function viewDetail(maHD) {
            ssModalTitle.textContent = 'Chi tiết đơn hàng #' + maHD;
            ssModalBody.innerHTML = '<div style="text-align: center; padding: 32px;"><p class="ss-muted">Đang tải chi tiết đơn hàng...</p></div>';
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
