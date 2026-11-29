<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jspf/money.jspf" %>
<c:set var="pageTitle" value="Thanh toán đơn hàng — Shoes Sneaker" scope="request" />
<c:set var="pageDesc" value="Nhập thông tin nhận hàng để hoàn tất đơn giày sneaker của bạn." scope="request" />
<%@ include file="/WEB-INF/jspf/head.jspf" %>
<style>
    .ss-checkout-layout {
        display: grid;
        grid-template-columns: 1.2fr 0.8fr;
        gap: 32px;
        align-items: start;
        margin-top: 24px;
    }
    .ss-payment-card {
        border: 2px solid var(--ss-border);
        border-radius: var(--ss-r-md);
        padding: 16px;
        margin-bottom: 12px;
        cursor: pointer;
        transition: all 0.2s ease;
        display: flex;
        align-items: center;
        gap: 12px;
    }
    .ss-payment-card:hover {
        border-color: var(--ss-accent-400);
        background: var(--ss-surface-2);
    }
    .ss-payment-card.is-selected {
        border-color: var(--ss-accent-500);
        background: var(--ss-accent-100);
    }
    .ss-order-items {
        max-height: 320px;
        overflow-y: auto;
        padding-right: 8px;
        margin-bottom: 20px;
    }
    .ss-order-item-row {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 10px 0;
        border-bottom: 1px solid var(--ss-border);
    }
    .ss-order-item-row img {
        width: 52px;
        height: 52px;
        border-radius: var(--ss-r-sm);
        object-fit: cover;
        background: var(--ss-surface-2);
    }
    @media (max-width: 991px) {
        .ss-checkout-layout {
            grid-template-columns: 1fr;
        }
    }
</style>
</head>

<body class="ss-page">
    <jsp:include page="Menu.jsp" />

    <main class="ss-main">
        <div class="ss-container">
            <ul class="ss-breadcrumb">
                <li><a href="${ssCtx}/home">Trang chủ</a></li>
                <li><a href="${ssCtx}/managerCart">Giỏ hàng</a></li>
                <li class="is-current">Thanh toán</li>
            </ul>

            <div class="ss-section__head">
                <div>
                    <h1 class="ss-section__title">Xác nhận đơn hàng &amp; Giao nhận</h1>
                    <p class="ss-section__desc">Vui lòng kiểm tra kỹ thông tin nhận hàng trước khi bấm đặt hàng.</p>
                </div>
            </div>

            <c:if test="${not empty error}">
                <div class="ss-alert ss-alert--error" role="alert"><c:out value="${error}" /></div>
            </c:if>
            <c:if test="${not empty mess}">
                <div class="ss-alert ss-alert--success" role="status"><c:out value="${mess}" /></div>
            </c:if>

            <div class="ss-checkout-layout">
                <!-- Cột trái: Form thông tin người nhận -->
                <div class="ss-panel">
                    <h2 class="ss-summary__title" style="font-size: 18px; margin-bottom: 20px;">
                        <i class="fa fa-map-marker" style="color: var(--ss-accent-500); margin-right: 8px;"></i> Thông tin nhận hàng
                    </h2>
                    <form action="order" method="post" id="checkoutForm">
                        <div class="ss-form-grid">
                            <div class="ss-field">
                                <label class="ss-label" for="name">Họ và tên người nhận (*)</label>
                                <input class="ss-input" id="name" name="name" type="text" maxlength="100"
                                    placeholder="Ví dụ: Nguyễn Văn A" value="<c:out value='${param.name}' />" required autofocus />
                            </div>

                            <div class="ss-field">
                                <label class="ss-label" for="phoneNumber">Số điện thoại (*)</label>
                                <input class="ss-input" id="phoneNumber" name="phoneNumber" type="tel" maxlength="20"
                                    placeholder="Ví dụ: 0912 345 678" value="<c:out value='${param.phoneNumber}' />" required />
                            </div>
                        </div>

                        <div class="ss-field">
                            <label class="ss-label" for="email">Địa chỉ Email (*)</label>
                            <input class="ss-input" id="email" name="email" type="email" maxlength="150"
                                placeholder="email@example.com" value="<c:out value='${param.email}' />" required />
                        </div>

                        <div class="ss-field">
                            <label class="ss-label" for="deliveryAddress">Địa chỉ giao hàng chi tiết (*)</label>
                            <input class="ss-input" id="deliveryAddress" name="deliveryAddress" type="text" maxlength="255"
                                placeholder="Số nhà, ngõ/ngách, tên đường, phường/xã, quận/huyện, tỉnh/TP"
                                value="<c:out value='${param.deliveryAddress}' />" required />
                        </div>

                        <h3 class="ss-summary__title" style="font-size: 16px; margin: 24px 0 12px;">
                            <i class="fa fa-credit-card" style="color: var(--ss-accent-500); margin-right: 8px;"></i> Phương thức thanh toán
                        </h3>

                        <label class="ss-payment-card is-selected" onclick="selectPayment(this)">
                            <input type="radio" name="paymentMethod" value="COD" checked style="accent-color: var(--ss-accent-500);">
                            <div>
                                <strong style="display: block; font-size: 14px;">Thanh toán khi nhận hàng (COD)</strong>
                                <small class="text-muted">Bạn thanh toán tiền mặt trực tiếp cho nhân viên giao hàng khi nhận giày.</small>
                            </div>
                        </label>

                        <label class="ss-payment-card" onclick="selectPayment(this)">
                            <input type="radio" name="paymentMethod" value="QR" style="accent-color: var(--ss-accent-500);">
                            <div>
                                <strong style="display: block; font-size: 14px;">Chuyển khoản VietQR / Mobile Banking</strong>
                                <small class="text-muted">Quét mã QR tự động xác nhận sau khi đặt hàng.</small>
                            </div>
                        </label>

                        <button type="submit" class="ss-btn ss-btn--primary ss-btn--lg ss-btn--block" style="margin-top: 24px;">
                            <i class="fa fa-check-circle" aria-hidden="true"></i> Hoàn tất đặt hàng ngay
                        </button>
                        <a class="ss-btn ss-btn--ghost ss-btn--block" href="${ssCtx}/managerCart">
                            ← Quay lại giỏ hàng
                        </a>
                    </form>
                </div>

                <!-- Cột phải: Tóm tắt đơn hàng -->
                <aside class="ss-panel">
                    <h2 class="ss-summary__title" style="font-size: 18px; margin-bottom: 16px;">
                        <i class="fa fa-shopping-bag" style="color: var(--ss-accent-500); margin-right: 8px;"></i> Sản phẩm trong đơn
                    </h2>

                    <div class="ss-order-items">
                        <c:forEach items="${listCart}" var="o">
                            <c:forEach items="${listProduct}" var="p">
                                <c:if test="${o.productID == p.id}">
                                    <div class="ss-order-item-row">
                                        <img src="${p.image}" alt="${p.name}" loading="lazy">
                                        <div style="flex: 1; min-width: 0;">
                                            <div style="font-size: 13px; font-weight: 600; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;">
                                                <c:out value="${p.name}" />
                                            </div>
                                            <div style="font-size: 11px; color: var(--ss-text-muted);">
                                                Size: ${not empty o.size ? o.size : 'Tiêu chuẩn'} · Số lượng: ${o.amount}
                                            </div>
                                        </div>
                                        <div style="font-size: 13px; font-weight: 700; color: var(--ss-accent-600); white-space: nowrap;">
                                            <fmt:formatNumber value="${p.price * o.amount}" maxFractionDigits="0" />đ
                                        </div>
                                    </div>
                                </c:if>
                            </c:forEach>
                        </c:forEach>
                    </div>

                    <div class="ss-summary__row">
                        <span>Tạm tính tiền hàng</span>
                        <span><fmt:formatNumber value="${totalMoney}" maxFractionDigits="0" />đ</span>
                    </div>
                    <div class="ss-summary__row">
                        <span>Phí vận chuyển</span>
                        <span style="color: var(--ss-success); font-weight: 600;">Miễn phí (Freeship)</span>
                    </div>
                    <div class="ss-summary__row">
                        <span>Thuế VAT (10%)</span>
                        <span><fmt:formatNumber value="${totalMoney * 0.1}" maxFractionDigits="0" />đ</span>
                    </div>
                    <div class="ss-summary__total" style="border-top: 2px dashed var(--ss-border); padding-top: 14px; margin-top: 10px;">
                        <span>Tổng thanh toán</span>
                        <strong style="color: var(--ss-accent-600); font-size: 20px;">
                            <fmt:formatNumber value="${totalMoneyVAT}" maxFractionDigits="0" />đ
                        </strong>
                    </div>

                    <div style="margin-top: 24px; padding: 14px; background: var(--ss-surface-2); border-radius: var(--ss-r-md);">
                        <ul style="list-style: none; padding: 0; margin: 0; font-size: 12px; color: var(--ss-text-muted); display: flex; flex-direction: column; gap: 8px;">
                            <li><i class="fa fa-shield" style="color: var(--ss-success); margin-right: 6px;"></i> 100% Giày chính hãng, kiểm tra trước khi nhận.</li>
                            <li><i class="fa fa-refresh" style="color: var(--ss-info); margin-right: 6px;"></i> Đổi size trong vòng 7 ngày nếu không vừa chân.</li>
                            <li><i class="fa fa-phone" style="color: var(--ss-warning); margin-right: 6px;"></i> Hotline hỗ trợ giao nhận: <strong>0931 982 568</strong></li>
                        </ul>
                    </div>
                </aside>
            </div>
        </div>
    </main>

    <jsp:include page="Footer.jsp" />

    <script>
        function selectPayment(el) {
            document.querySelectorAll('.ss-payment-card').forEach(function(card) {
                card.classList.remove('is-selected');
            });
            el.classList.add('is-selected');
            var radio = el.querySelector('input[type="radio"]');
            if (radio) radio.checked = true;
        }
    </script>
</body>
</html>
