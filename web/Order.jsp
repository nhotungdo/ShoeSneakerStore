<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jspf/money.jspf" %>
<c:set var="pageTitle" value="Thanh toán đơn hàng — Shoes Sneaker" scope="request" />
<c:set var="pageDesc" value="Nhập thông tin nhận hàng để hoàn tất đơn giày sneaker của bạn." scope="request" />
<%@ include file="/WEB-INF/jspf/head.jspf" %>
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

            <div class="ss-section__head" data-fx-reveal>
                <div>
                    <span class="ss-section__index">Checkout / 02</span>
                    <h1 class="ss-section__title">Xác nhận đơn hàng</h1>
                    <p class="ss-section__desc">Vui lòng kiểm tra kỹ thông tin nhận hàng trước khi bấm đặt hàng.</p>
                </div>
            </div>

            <ol class="ss-steps">
                <li class="is-done"><b>1</b> Giỏ hàng</li>
                <li class="is-active"><b>2</b> Thông tin</li>
                <li><b>3</b> Hoàn tất</li>
            </ol>

            <c:if test="${not empty error}">
                <div class="ss-alert ss-alert--error" role="alert"><c:out value="${error}" /></div>
            </c:if>
            <c:if test="${not empty mess}">
                <div class="ss-alert ss-alert--success" role="status"><c:out value="${mess}" /></div>
            </c:if>

            <div class="ss-checkout">
                <div>
                    <form action="order" method="post" id="checkoutForm">
                        <input type="hidden" name="cartFingerprint" value="${cartFingerprint}" />

                        <section class="ss-checkout__section">
                            <h2 class="ss-checkout__title"><b>1</b> Thông tin nhận hàng</h2>
                            <div class="ss-form-grid">
                                <div class="ss-field">
                                    <label class="ss-label" for="name">Họ và tên người nhận (*)</label>
                                    <input class="ss-input" id="name" name="name" type="text" maxlength="100"
                                        placeholder="Ví dụ: Nguyễn Văn A"
                                        value="<c:out value='${not empty param.name ? param.name : sessionScope.acc.user}' />"
                                        required autofocus />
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
                                    placeholder="email@example.com"
                                    value="<c:out value='${not empty param.email ? param.email : sessionScope.acc.email}' />"
                                    required />
                            </div>

                            <div class="ss-field">
                                <label class="ss-label" for="deliveryAddress">Địa chỉ giao hàng chi tiết (*)</label>
                                <input class="ss-input" id="deliveryAddress" name="deliveryAddress" type="text" maxlength="255"
                                    placeholder="Số nhà, ngõ/ngách, tên đường, phường/xã, quận/huyện, tỉnh/TP"
                                    value="<c:out value='${param.deliveryAddress}' />" required />
                            </div>
                        </section>

                        <section class="ss-checkout__section">
                            <h2 class="ss-checkout__title"><b>2</b> Phương thức thanh toán</h2>
                            <div class="ss-pay-methods">
                                <label class="ss-pay-method is-selected" onclick="selectPayment(this)">
                                    <input type="radio" name="paymentMethod" value="COD" checked />
                                    <span>
                                        <strong style="display: block; font-size: 13px;">Thanh toán khi nhận hàng (COD)</strong>
                                        <small class="ss-muted">Thanh toán tiền mặt cho nhân viên giao hàng.</small>
                                    </span>
                                </label>

                                <label class="ss-pay-method" onclick="selectPayment(this)">
                                    <input type="radio" name="paymentMethod" value="QR" />
                                    <span>
                                        <strong style="display: block; font-size: 13px;">Chuyển khoản VietQR / Mobile Banking</strong>
                                        <small class="ss-muted">Nhân viên sẽ liên hệ xác nhận trước khi giao.</small>
                                    </span>
                                </label>
                            </div>

                            <sakuga-button type="submit" id="placeOrderBtn" class="ss-sk-block"
                                style="margin-top: 22px;">Hoàn tất đặt hàng ngay</sakuga-button>
                            <a class="ss-btn ss-btn--ghost ss-btn--block" href="${ssCtx}/managerCart">
                                <i class="fa fa-arrow-left" aria-hidden="true"></i> Quay lại giỏ hàng
                            </a>
                        </section>
                    </form>
                </div>

                <aside class="ss-summary">
                    <h2 class="ss-summary__title">Sản phẩm trong đơn</h2>

                    <div class="ss-order-list">
                        <c:forEach items="${listCart}" var="o">
                            <c:forEach items="${listProduct}" var="p">
                                <c:if test="${o.productID == p.id}">
                                    <div class="ss-order-line">
                                        <img src="${p.image}" alt="<c:out value='${p.name}' />" loading="lazy"
                                            onerror="this.onerror=null;this.src='${ssCtx}/images/placeholder.svg';" />
                                        <div class="ss-order-line__body">
                                            <div class="ss-order-line__name"><c:out value="${p.name}" /></div>
                                            <div class="ss-order-line__meta">
                                                Size: ${not empty o.size ? o.size : 'Tiêu chuẩn'} · SL: ${o.amount}
                                            </div>
                                        </div>
                                        <div class="ss-order-line__price">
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
                        <span style="color: var(--success); font-weight: 700;">Miễn phí</span>
                    </div>
                    <div class="ss-summary__row">
                        <span>Thuế VAT (10%)</span>
                        <span><fmt:formatNumber value="${vatMoney}" maxFractionDigits="0" />đ</span>
                    </div>
                    <div class="ss-summary__total">
                        <span>Tổng thanh toán</span>
                        <strong><fmt:formatNumber value="${totalMoneyVAT}" maxFractionDigits="0" />đ</strong>
                    </div>

                    <div class="ss-panel ss-panel--paper" style="padding: 14px; box-shadow: none;">
                        <p class="ss-help" style="margin: 0; display: flex; gap: 8px;">
                            <i class="fa fa-shield" aria-hidden="true" style="color: var(--success);"></i>
                            Kiểm tra giày trước khi thanh toán.
                        </p>
                        <p class="ss-help" style="margin: 8px 0 0; display: flex; gap: 8px;">
                            <i class="fa fa-refresh" aria-hidden="true" style="color: var(--info);"></i>
                            Đổi size trong 7 ngày nếu không vừa.
                        </p>
                        <p class="ss-help" style="margin: 8px 0 0; display: flex; gap: 8px;">
                            <i class="fa fa-phone" aria-hidden="true" style="color: var(--warning);"></i>
                            Hotline: <strong>0931 982 568</strong>
                        </p>
                    </div>
                </aside>
            </div>
        </div>
    </main>

    <jsp:include page="Footer.jsp" />

    <script>
        (function () {
            var form = document.getElementById('checkoutForm');
            var button = document.getElementById('placeOrderBtn');
            if (!form || !button) {
                return;
            }
            form.addEventListener('submit', function (event) {
                if (!window.fetch || !window.FormData || !window.URLSearchParams) {
                    return;
                }
                event.preventDefault();
                button.disabled = true;
                fetch(form.action, {
                    method: 'POST',
                    body: new URLSearchParams(new FormData(form)),
                    credentials: 'same-origin'
                }).then(function (response) {
                    var destination = response.url || form.action;
                    if (!response.ok) {
                        throw new Error('HTTP ' + response.status);
                    }
                    if (destination.indexOf('/invoiceDetail') === -1) {
                        window.location.href = destination;
                        return;
                    }
                    if (typeof button.done === 'function') {
                        button.done();
                    }
                    window.setTimeout(function () {
                        window.location.href = destination;
                    }, 900);
                }).catch(function () {
                    button.disabled = false;
                    form.submit();
                });
            });
        })();

        function selectPayment(el) {
            document.querySelectorAll('.ss-pay-method').forEach(function (card) {
                card.classList.remove('is-selected');
            });
            el.classList.add('is-selected');
            var radio = el.querySelector('input[type="radio"]');
            if (radio) {
                radio.checked = true;
            }
        }
    </script>
</body>
</html>
