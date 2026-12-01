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

            <div class="ss-section__head" data-fx-reveal>
                <div>
                    <span class="ss-section__index">Bag / 01</span>
                    <h1 class="ss-section__title">Giỏ hàng của bạn</h1>
                    <p class="ss-section__desc">${listCart.size()} sản phẩm đang chờ thanh toán.</p>
                </div>
            </div>

            <ol class="ss-steps">
                <li class="is-active"><b>1</b> Giỏ hàng</li>
                <li><b>2</b> Thông tin</li>
                <li><b>3</b> Hoàn tất</li>
            </ol>

            <c:if test="${not empty error}">
                <div class="ss-alert ss-alert--error" role="alert"><c:out value="${error}" /></div>
            </c:if>
            <c:if test="${not empty mess}">
                <div class="ss-alert ss-alert--success" role="status"><c:out value="${mess}" /></div>
            </c:if>

            <c:choose>
                <c:when test="${empty listCart}">
                    <div class="ss-empty">
                        <div class="ss-empty__icon"><i class="fa fa-shopping-bag" aria-hidden="true"></i></div>
                        <h3>Giỏ hàng của bạn đang trống</h3>
                        <p>Bạn chưa chọn đôi sneaker nào. Hãy khám phá ngay các bộ sưu tập Nike, Adidas, MLB mới nhất!</p>
                        <a class="ss-btn ss-btn--primary ss-btn--lg" href="${ssCtx}/shop">
                            <i class="fa fa-arrow-right" aria-hidden="true"></i> Khám phá mua sắm ngay
                        </a>
                    </div>
                </c:when>

                <c:otherwise>
                    <div class="ss-cart">
                        <section>
                            <c:forEach items="${listCart}" var="o">
                                <c:forEach items="${listProduct}" var="p">
                                    <c:if test="${o.productID == p.id}">
                                        <article class="ss-cart-item">
                                            <a class="ss-cart-item__media" href="${ssCtx}/detail?pid=${p.id}" tabindex="-1"
                                                aria-hidden="true">
                                                <img src="${p.image}" alt="<c:out value='${p.name}' />" loading="lazy"
                                                    onerror="this.onerror=null;this.src='${ssCtx}/images/placeholder.svg';" />
                                            </a>

                                            <div>
                                                <h2 class="ss-cart-item__name">
                                                    <a href="${ssCtx}/detail?pid=${p.id}"><c:out value="${p.name}" /></a>
                                                </h2>
                                                <p class="ss-cart-item__meta">
                                                    Màu: <c:out value="${p.color}" /> · Giao hàng:
                                                    <c:out value="${p.delivery}" /> · Size:
                                                    <c:choose>
                                                        <c:when test="${not empty o.size}">
                                                            <span class="ss-badge"><c:out value="${o.size}" /></span>
                                                        </c:when>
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

                                                <form action="deleteCart" method="post"
                                                    onsubmit="return confirm('Bạn có chắc chắn muốn bỏ sản phẩm này khỏi giỏ hàng?');">
                                                    <input type="hidden" name="cartID" value="${o.maCart}" />
                                                    <sakuga-button type="submit" variant="secondary" class="ss-sk-sm"
                                                        title="Xóa khỏi giỏ">Xóa</sakuga-button>
                                                </form>
                                            </div>
                                        </article>
                                    </c:if>
                                </c:forEach>
                            </c:forEach>
                        </section>

                        <aside class="ss-summary">
                            <h2 class="ss-summary__title">Tóm tắt đơn hàng <span class="ss-badge ss-badge--new">${listCart.size()}</span></h2>

                            <div class="ss-alert ss-alert--success" style="margin-bottom: 12px;">
                                <span>Đơn hàng của bạn đã đủ điều kiện <strong>FREESHIP</strong> toàn quốc!</span>
                            </div>

                            <div class="ss-summary__row">
                                <span>Tổng tiền hàng</span>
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

                            <form action="order" method="post">
                                <input type="hidden" name="action" value="checkout" />
                                <sakuga-button type="submit" class="ss-sk-block"
                                    ${empty listCart ? 'disabled' : ''}>Tiến hành thanh toán ngay</sakuga-button>
                            </form>
                            <a class="ss-btn ss-btn--ghost ss-btn--block" href="${ssCtx}/shop">Tiếp tục mua sắm</a>

                            <p class="ss-help ss-center" style="margin: 14px 0 0;">
                                <i class="fa fa-lock" aria-hidden="true"></i> Thanh toán an toàn &amp; bảo mật
                            </p>
                        </aside>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </main>

    <jsp:include page="Footer.jsp" />
</body>
</html>
