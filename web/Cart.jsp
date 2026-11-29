<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jspf/money.jspf" %>
<c:set var="pageTitle" value="Giỏ hàng — Shoes Sneaker" scope="request" />
<%@ include file="/WEB-INF/jspf/head.jspf" %>
</head>

<body class="ss-page">
    <jsp:include page="Menu.jsp" />

    <main class="ss-main">
        <div class="ss-container">
            <ul class="ss-breadcrumb">
                <li><a href="${ssCtx}/home">Trang chủ</a></li>
                <li><a href="${ssCtx}/shop">Cửa hàng</a></li>
                <li class="is-current">Giỏ hàng</li>
            </ul>

            <div class="ss-section__head">
                <div>
                    <h1 class="ss-section__title">Giỏ hàng của bạn</h1>
                    <p class="ss-section__desc">${listCart.size()} sản phẩm đang chờ thanh toán.</p>
                </div>
            </div>

            <c:if test="${not empty error}">
                <div class="ss-alert ss-alert--error" role="alert"><c:out value="${error}" /></div>
            </c:if>
            <c:if test="${not empty mess}">
                <div class="ss-alert ss-alert--success" role="status"><c:out value="${mess}" /></div>
            </c:if>

            <c:choose>
                <c:when test="${empty listCart}">
                    <div class="ss-empty" style="text-align: center; padding: 60px 20px;">
                        <div class="ss-empty__icon" style="font-size: 64px; color: var(--ss-text-soft); margin-bottom: 16px;">
                            <i class="fa fa-shopping-bag" aria-hidden="true"></i>
                        </div>
                        <h3 style="font-size: 22px; font-weight: 700; margin-bottom: 8px;">Giỏ hàng của bạn đang trống</h3>
                        <p style="color: var(--ss-text-muted); max-width: 420px; margin: 0 auto 24px;">
                            Bạn chưa chọn đôi sneaker nào. Hãy khám phá ngay các bộ sưu tập Nike, Adidas, MLB mới nhất!
                        </p>
                        <a class="ss-btn ss-btn--primary ss-btn--lg" href="${ssCtx}/shop">
                            <i class="fa fa-arrow-right mr-1"></i> Khám phá mua sắm ngay
                        </a>
                    </div>
                </c:when>

                <c:otherwise>
                    <div class="ss-cart">
                        <section class="ss-panel">
                            <c:forEach items="${listCart}" var="o">
                                <c:forEach items="${listProduct}" var="p">
                                    <c:if test="${o.productID == p.id}">
                                        <article class="ss-cart-item">
                                            <a class="ss-cart-item__media" href="${ssCtx}/detail?pid=${p.id}" tabindex="-1"
                                                aria-hidden="true">
                                                <img src="${p.image}" alt="<c:out value='${p.name}' />" loading="lazy" />
                                            </a>

                                            <div>
                                                <h2 class="ss-cart-item__name">
                                                    <a href="${ssCtx}/detail?pid=${p.id}"><c:out value="${p.name}" /></a>
                                                </h2>
                                                <p class="ss-cart-item__meta">
                                                    Màu: <c:out value="${p.color}" /> · Giao hàng:
                                                    <c:out value="${p.delivery}" /> · Size:
                                                    <c:choose>
                                                        <c:when test="${not empty o.size}"><span class="badge badge-light border"><c:out value="${o.size}" /></span></c:when>
                                                        <c:otherwise>Tiêu chuẩn</c:otherwise>
                                                    </c:choose>
                                                </p>
                                                <p class="ss-cart-item__unit">
                                                    <fmt:formatNumber value="${p.price}" maxFractionDigits="0" />đ
                                                </p>
                                            </div>

                                            <div class="ss-cart-item__side">
                                                <div class="ss-cart-qty">
                                                    <form action="subAmountCart" method="post">
                                                        <input type="hidden" name="cartID" value="${o.maCart}" />
                                                        <button type="submit" aria-label="Giảm số lượng"
                                                            ${o.amount <= 1 ? 'disabled' : ''}>
                                                            <i class="fa fa-minus" aria-hidden="true"></i>
                                                        </button>
                                                    </form>
                                                    <span class="ss-cart-qty__value">${o.amount}</span>
                                                    <form action="addAmountCart" method="post">
                                                        <input type="hidden" name="cartID" value="${o.maCart}" />
                                                        <button type="submit" aria-label="Tăng số lượng"
                                                            ${o.amount >= 999 ? 'disabled' : ''}>
                                                            <i class="fa fa-plus" aria-hidden="true"></i>
                                                        </button>
                                                    </form>
                                                </div>

                                                <form action="deleteCart" method="post" onsubmit="return confirm('Bạn có chắc chắn muốn bỏ sản phẩm này khỏi giỏ hàng?');">
                                                    <input type="hidden" name="cartID" value="${o.maCart}" />
                                                    <button type="submit" class="ss-btn ss-btn--ghost ss-btn--sm" title="Xóa khỏi giỏ">
                                                        <i class="fa fa-trash-o text-danger" aria-hidden="true"></i> Xóa
                                                    </button>
                                                </form>
                                            </div>
                                        </article>
                                    </c:if>
                                </c:forEach>
                            </c:forEach>
                        </section>

                        <aside class="ss-summary">
                            <h2 class="ss-summary__title">Tóm tắt đơn hàng</h2>

                            <div class="ss-freeship-banner" style="background: var(--ss-success-bg); color: var(--ss-success); padding: 10px 14px; border-radius: var(--ss-r-md); font-size: 12px; font-weight: 600; margin-bottom: 16px; display: flex; align-items: center; gap: 8px;">
                                <i class="fa fa-truck" style="font-size: 15px;"></i>
                                <span>Đơn hàng của bạn đã đủ điều kiện <strong>FREESHIP</strong> toàn quốc!</span>
                            </div>

                            <div class="ss-summary__row">
                                <span>Tổng tiền hàng</span>
                                <span><fmt:formatNumber value="${totalMoney}" maxFractionDigits="0" />đ</span>
                            </div>
                            <div class="ss-summary__row">
                                <span>Phí vận chuyển</span>
                                <span style="color: var(--ss-success); font-weight: 600;">Miễn phí</span>
                            </div>
                            <div class="ss-summary__row">
                                <span>Thuế VAT (10%)</span>
                                <span><fmt:formatNumber value="${totalMoney * 0.1}" maxFractionDigits="0" />đ</span>
                            </div>

                            <div class="ss-voucher-block" style="margin: 14px 0; border-top: 1px dashed var(--ss-border); border-bottom: 1px dashed var(--ss-border); padding: 14px 0;">
                                <label style="font-size: 12px; font-weight: 600; color: var(--ss-text-muted); display: block; margin-bottom: 6px;">Mã ưu đãi / Voucher</label>
                                <div style="display: flex; gap: 8px;">
                                    <input type="text" id="voucherInput" placeholder="Nhập mã (VD: SNEAKER10)" class="ss-input" style="font-size: 12px; text-transform: uppercase;">
                                    <button type="button" class="ss-btn ss-btn--outline ss-btn--sm" onclick="applyCoupon()">Áp dụng</button>
                                </div>
                                <div id="voucherAlert" style="font-size: 11px; margin-top: 6px; display: none;"></div>
                            </div>

                            <div class="ss-summary__total">
                                <span>Tổng thanh toán</span>
                                <strong><fmt:formatNumber value="${totalMoneyVAT}" maxFractionDigits="0" />đ</strong>
                            </div>

                            <form action="order" method="post">
                                <input type="hidden" name="action" value="checkout" />
                                <button type="submit" class="ss-btn ss-btn--primary ss-btn--lg ss-btn--block"
                                    ${empty listCart ? 'disabled' : ''}>
                                    Tiến hành thanh toán ngay
                                </button>
                            </form>
                            <a class="ss-btn ss-btn--ghost ss-btn--block" href="${ssCtx}/shop">Tiếp tục mua sắm</a>
                        </aside>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </main>

    <jsp:include page="Footer.jsp" />

    <script>
        function applyCoupon() {
            var input = document.getElementById('voucherInput');
            var alertBox = document.getElementById('voucherAlert');
            if (!input || !alertBox) return;
            var code = input.value.trim().toUpperCase();
            if (code === '') {
                alertBox.style.display = 'block';
                alertBox.style.color = 'var(--ss-danger)';
                alertBox.innerText = 'Vui lòng nhập mã giảm giá!';
            } else if (code === 'SNEAKER10' || code === 'FREESHIP') {
                alertBox.style.display = 'block';
                alertBox.style.color = 'var(--ss-success)';
                alertBox.innerText = 'Áp dụng thành công mã ' + code + '! Đã kích hoạt ưu đãi.';
            } else {
                alertBox.style.display = 'block';
                alertBox.style.color = 'var(--ss-danger)';
                alertBox.innerText = 'Mã ưu đãi không hợp lệ hoặc đã hết hạn!';
            }
        }
    </script>
</body>
</html>
