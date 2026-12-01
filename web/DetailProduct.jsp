<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jspf/money.jspf" %>
<c:set var="pageTitle" value="${detail.name} — Shoes Sneaker" scope="request" />
<c:set var="pageDesc" value="${detail.title}" scope="request" />
<%@ include file="/WEB-INF/jspf/head.jspf" %>
</head>

<body class="ss-page">
    <jsp:include page="Menu.jsp" />

    <main class="ss-main">
        <div class="ss-container">
            <ul class="ss-breadcrumb">
                <li><a href="${ssCtx}/home">Trang chủ</a></li>
                <li><a href="${ssCtx}/shop">Cửa hàng</a></li>
                <li class="is-current">${detail.name}</li>
            </ul>

            <div class="ss-detail">
                <ss-gallery data-fx-reveal>
                    <div class="ss-gallery">
                        <div class="ss-gallery__main">
                            <span class="ss-sticker ss-gallery__tag">New arrival</span>
                            <img id="ssMainImage" data-ss-gallery-main src="<c:out value='${detail.image}'/>" alt="<c:out value='${detail.name}'/>"
                                onerror="this.onerror=null;this.src='${ssCtx}/images/placeholder.svg';" />
                        </div>
                        <div class="ss-gallery__thumbs">
                            <button class="ss-gallery__thumb is-active" type="button" data-ss-gallery-thumb
                                data-src="<c:out value='${detail.image}'/>" data-alt="<c:out value='${detail.name}'/>" aria-current="true">
                                <img src="<c:out value='${detail.image}'/>" alt="<c:out value='${detail.name}'/> - ảnh 1" />
                            </button>
                            <c:if test="${not empty detail.image2}">
                                <button class="ss-gallery__thumb" type="button" data-ss-gallery-thumb
                                    data-src="<c:out value='${detail.image2}'/>" data-alt="<c:out value='${detail.name}'/> - ảnh 2">
                                    <img src="<c:out value='${detail.image2}'/>" alt="<c:out value='${detail.name}'/> - ảnh 2" />
                                </button>
                            </c:if>
                            <c:if test="${not empty detail.image3}">
                                <button class="ss-gallery__thumb" type="button" data-ss-gallery-thumb
                                    data-src="<c:out value='${detail.image3}'/>" data-alt="<c:out value='${detail.name}'/> - ảnh 3">
                                    <img src="<c:out value='${detail.image3}'/>" alt="<c:out value='${detail.name}'/> - ảnh 3" />
                                </button>
                            </c:if>
                            <c:if test="${not empty detail.image4}">
                                <button class="ss-gallery__thumb" type="button" data-ss-gallery-thumb
                                    data-src="<c:out value='${detail.image4}'/>" data-alt="<c:out value='${detail.name}'/> - ảnh 4">
                                    <img src="<c:out value='${detail.image4}'/>" alt="<c:out value='${detail.name}'/> - ảnh 4" />
                                </button>
                            </c:if>
                        </div>
                    </div>
                </ss-gallery>

                <div class="ss-detail__info" data-fx-reveal data-fx-delay="100">
                    <div class="ss-detail__kicker">
                        <span class="ss-tag">In stock</span>
                        <span class="ss-badge ss-badge--new">Fresh drop</span>
                        <span class="ss-muted" style="font-size: 12px;">Mã: #${detail.id}</span>
                    </div>

                    <h1 class="ss-detail__title"><c:out value="${detail.name}" /></h1>

                    <p class="ss-detail__price">
                        <fmt:formatNumber value="${detail.price}" maxFractionDigits="0" />đ
                        <span class="ss-detail__save"><i class="fa fa-bolt" aria-hidden="true"></i> Giá tốt hôm nay</span>
                    </p>

                    <p class="ss-detail__desc"><c:out value="${detail.description}" /></p>

                    <div class="ss-detail__meta">
                        <span class="ss-pill"><i class="fa fa-tag" aria-hidden="true"></i> <c:out value="${detail.model}" /></span>
                        <span class="ss-pill"><i class="fa fa-tint" aria-hidden="true"></i> <c:out value="${detail.color}" /></span>
                        <span class="ss-pill"><i class="fa fa-truck" aria-hidden="true"></i> <c:out value="${detail.delivery}" /></span>
                    </div>

                    <table class="ss-spec">
                        <tbody>
                            <tr>
                                <th scope="row">Model</th>
                                <td><c:out value="${detail.model}" /></td>
                            </tr>
                            <tr>
                                <th scope="row">Màu sắc</th>
                                <td><c:out value="${detail.color}" /></td>
                            </tr>
                            <tr>
                                <th scope="row">Giao hàng</th>
                                <td><c:out value="${detail.delivery}" /></td>
                            </tr>
                        </tbody>
                    </table>

                    <form action="addCart?pid=${detail.id}" method="post" class="ss-buy" id="buyForm">
                        <div class="ss-buy__row">
                            <span class="ss-buy__label">Số lượng</span>
                            <ss-qty>
                                <button type="button" data-step="-1" aria-label="Giảm số lượng">
                                    <i class="fa fa-minus" aria-hidden="true"></i>
                                </button>
                                <input name="quantity" type="number" min="1" max="999" value="1" required />
                                <button type="button" data-step="1" aria-label="Tăng số lượng">
                                    <i class="fa fa-plus" aria-hidden="true"></i>
                                </button>
                            </ss-qty>
                        </div>

                        <div class="ss-buy__row">
                            <div class="ss-spread" style="width: 100%;">
                                <span class="ss-buy__label" style="margin: 0;">Chọn kích cỡ (EU)</span>
                                <a class="ss-link" href="#sizeGuideModal" data-ss-modal="#sizeGuideModal"
                                    style="font-size: 11px;">
                                    <i class="fa fa-ruler" aria-hidden="true"></i> Bảng size
                                </a>
                            </div>
                            <ss-size-pick class="ss-size">
                                <label><input type="radio" name="size" value="39" /><span>39</span></label>
                                <label><input type="radio" name="size" value="40" checked /><span>40</span></label>
                                <label><input type="radio" name="size" value="41" /><span>41</span></label>
                                <label><input type="radio" name="size" value="42" /><span>42</span></label>
                                <label><input type="radio" name="size" value="43" /><span>43</span></label>
                                <label><input type="radio" name="size" value="44" /><span>44</span></label>
                            </ss-size-pick>
                        </div>

                        <div class="ss-buy__row ss-buy__row--sakuga">
                            <input type="hidden" name="go" id="buyGo" value="cart" />
                            <sakuga-button type="submit" id="buyNowBtn" data-go="checkout">Mua ngay</sakuga-button>
                            <sakuga-button type="submit" id="addCartBtn" data-go="cart" variant="secondary">Thêm vào giỏ</sakuga-button>
                        </div>
                    </form>

                    <div class="ss-detail__benefits">
                        <div class="ss-detail__benefit">
                            <i class="fa fa-check-circle" aria-hidden="true"></i> Kiểm hàng trước khi thanh toán
                        </div>
                        <div class="ss-detail__benefit">
                            <i class="fa fa-refresh" aria-hidden="true"></i> Đổi size miễn phí trong 7 ngày
                        </div>
                        <div class="ss-detail__benefit">
                            <i class="fa fa-shield" aria-hidden="true"></i> Bảo hành keo &amp; đế 60 ngày
                        </div>
                        <div class="ss-detail__benefit">
                            <i class="fa fa-headphones" aria-hidden="true"></i> Hỗ trợ tư vấn size 8:00 - 22:00
                        </div>
                    </div>
                </div>
            </div>

            <section class="ss-block ss-detail__tabs">
                <ss-tabs>
                    <div class="ss-tabs" role="tablist" aria-label="Thông tin sản phẩm">
                        <button class="ss-tabs__item is-active" type="button" role="tab" data-ss-tab="description"
                            aria-controls="description" aria-selected="true">Mô tả</button>
                        <button class="ss-tabs__item" type="button" role="tab" data-ss-tab="info"
                            aria-controls="info" aria-selected="false">Thông tin thêm</button>
                        <button class="ss-tabs__item" type="button" role="tab" data-ss-tab="reviews"
                            aria-controls="reviews" aria-selected="false">
                            Đánh giá (<span id="reviewCount">${countAllReview}</span>)
                        </button>
                    </div>

                    <div class="ss-tab-panel is-active" id="description" role="tabpanel">
                        <div class="ss-panel">
                            <span class="ss-section__index">Story / 01</span>
                            <h2 class="ss-section__title">Mô tả sản phẩm</h2>
                            <p class="ss-muted">
                                <strong><fmt:formatNumber value="${detail.price}" maxFractionDigits="0" />đ</strong>
                            </p>
                            <p><c:out value="${detail.description}" /></p>
                        </div>
                    </div>

                    <div class="ss-tab-panel" id="info" role="tabpanel">
                        <div class="ss-panel">
                            <span class="ss-section__index">Spec / 02</span>
                            <h2 class="ss-section__title">Thông tin thêm</h2>
                            <table class="ss-spec">
                                <tbody>
                                    <tr>
                                        <th scope="row">Khối lượng</th>
                                        <td>0.3 kg</td>
                                    </tr>
                                    <tr>
                                        <th scope="row">Kích thước</th>
                                        <td>50 × 60 cm</td>
                                    </tr>
                                    <tr>
                                        <th scope="row">Model</th>
                                        <td><c:out value="${detail.model}" /></td>
                                    </tr>
                                    <tr>
                                        <th scope="row">Màu sắc</th>
                                        <td><c:out value="${detail.color}" /></td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>

                    <div class="ss-tab-panel" id="reviews" role="tabpanel">
                        <div class="ss-spread">
                            <div>
                                <span class="ss-section__index">Reviews / 03</span>
                                <h2 class="ss-section__title"><span>${countAllReview}</span> đánh giá</h2>
                            </div>
                            <span class="ss-sticker ss-sticker--flat">Verified buyers</span>
                        </div>

                        <div class="ss-panel" style="margin-top: 18px;">
                            <label class="ss-label" for="form76">Viết đánh giá của bạn</label>
                            <textarea id="form76" class="ss-textarea" rows="4" maxlength="5000"
                                placeholder="Chia sẻ cảm nhận về sản phẩm..."></textarea>
                            <div class="ss-center" style="margin-top: 12px;">
                                <sakuga-button type="button" onclick="addReview(${detail.id})">Gửi đánh giá</sakuga-button>
                            </div>
                        </div>

                        <div style="margin-top: 18px;">
                            <c:forEach items="${listAllReview}" var="r">
                                <div class="ss-review">
                                    <div class="ss-review__avatar" aria-hidden="true">?</div>
                                    <div>
                                        <div class="ss-review__head">
                                            <c:forEach items="${listAllAcount}" var="a">
                                                <c:if test="${r.accountID == a.id}">
                                                    <strong><c:out value="${a.user}" /></strong>
                                                </c:if>
                                            </c:forEach>
                                            <span class="ss-soft">${r.dateReview}</span>
                                        </div>
                                        <p class="ss-review__body"><c:out value="${r.contentReview}" /></p>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </ss-tabs>
            </section>

            <c:if test="${not empty listRelatedProduct}">
                <section class="ss-block ss-block--tight">
                    <div class="ss-section__head">
                        <div>
                            <span class="ss-section__index">More / 04</span>
                            <h2 class="ss-section__title">Mix cùng gu</h2>
                            <p class="ss-section__desc">Cùng bộ sưu tập với sản phẩm bạn đang xem.</p>
                        </div>
                        <a class="ss-btn ss-btn--ghost ss-btn--sm" href="${ssCtx}/shop">Xem tất cả</a>
                    </div>
                    <div class="ss-product-grid">
                        <c:forEach items="${listRelatedProduct}" var="o">
                            <%@ include file="/WEB-INF/jspf/productCard.jspf" %>
                        </c:forEach>
                    </div>
                </section>
            </c:if>
        </div>
    </main>

    <jsp:include page="Footer.jsp" />

    <script>
        (function () {
            var form = document.getElementById('buyForm');
            var goInput = document.getElementById('buyGo');
            var buyNow = document.getElementById('buyNowBtn');
            var addToCart = document.getElementById('addCartBtn');
            if (!form || !goInput || !buyNow || !addToCart) {
                return;
            }
            var buttons = [buyNow, addToCart];

            for (var i = 0; i < buttons.length; i++) {
                (function (btn) {
                    btn.addEventListener('click', function () {
                        goInput.value = btn.getAttribute('data-go') || 'cart';
                    }, true);
                })(buttons[i]);
            }

            form.addEventListener('submit', function (event) {
                if (!window.fetch || !window.FormData || !window.URLSearchParams) {
                    return;
                }
                event.preventDefault();

                var pressed = goInput.value === 'checkout' ? buyNow : addToCart;
                for (var j = 0; j < buttons.length; j++) {
                    buttons[j].disabled = true;
                }

                fetch(form.action, {
                    method: 'POST',
                    body: new URLSearchParams(new FormData(form)),
                    credentials: 'same-origin'
                }).then(function (response) {
                    var destination = response.url || form.action;
                    if (!response.ok) {
                        throw new Error('HTTP ' + response.status);
                    }
                    if (destination.indexOf('/login') !== -1) {
                        window.location.href = destination;
                        return;
                    }
                    if (typeof pressed.done === 'function') {
                        pressed.done();
                    }
                    window.setTimeout(function () {
                        window.location.href = destination;
                    }, 900);
                }).catch(function () {
                    for (var k = 0; k < buttons.length; k++) {
                        buttons[k].disabled = false;
                    }
                    form.submit();
                });
            });
        })();
    </script>
    <script>
        var SS_CTX = '${pageContext.request.contextPath}';

        function addReview(pID) {
            var textarea = document.getElementById('form76');
            if (!textarea) {
                return;
            }
            var body = 'productID=' + encodeURIComponent(pID)
                + '&contentReview=' + encodeURIComponent(textarea.value);

            var xhr = new XMLHttpRequest();
            xhr.open('POST', SS_CTX + '/addReview', true);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded; charset=UTF-8');
            xhr.onload = function () {
                if (xhr.status === 200) {
                    var row = document.getElementById('reviews');
                    if (row) {
                        row.insertAdjacentHTML('beforeend', xhr.responseText);
                    }
                    textarea.value = '';
                    var count = document.getElementById('reviewCount');
                    if (count) {
                        count.textContent = (parseInt(count.textContent, 10) || 0) + 1;
                    }
                } else if (xhr.status === 401) {
                    window.location.href = SS_CTX + '/login';
                } else {
                    alert(xhr.status === 403 ? 'Bạn chỉ có thể đánh giá sản phẩm đã mua.'
                        : 'Không thể gửi đánh giá. Vui lòng kiểm tra nội dung và thử lại.');
                }
            };
            xhr.send(body);
        }

        function openSizeGuide() {
            var modal = document.getElementById('sizeGuideModal');
            if (modal && modal.open) {
                modal.open();
            }
        }

        function closeSizeGuide() {
            var modal = document.getElementById('sizeGuideModal');
            if (modal && modal.close) {
                modal.close();
            }
        }
    </script>

    <ss-modal id="sizeGuideModal" aria-labelledby="sizeGuideTitle">
        <div class="ss-modal__dialog">
            <div class="ss-modal__head">
                <h3 class="ss-modal__title" id="sizeGuideTitle">
                    <i class="fa fa-ruler-horizontal" aria-hidden="true"></i> Bảng quy đổi size giày
                </h3>
                <button class="ss-modal__close" type="button" data-ss-close aria-label="Đóng">&times;</button>
            </div>
            <div class="ss-modal__body">
                <p class="ss-muted">
                    Đo chiều dài từ gót chân đến đầu ngón chân dài nhất để chọn size chuẩn nhất.
                </p>
                <div class="ss-table-wrap">
                    <table class="ss-table" style="text-align: center;">
                        <thead>
                            <tr>
                                <th>Size EU</th>
                                <th>Size US</th>
                                <th>Chiều dài chân</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr><td><strong>39</strong></td><td>6.5</td><td>24.5 cm</td></tr>
                            <tr><td><strong>40</strong></td><td>7.0</td><td>25.0 cm</td></tr>
                            <tr><td><strong>41</strong></td><td>8.0</td><td>25.5 cm</td></tr>
                            <tr><td><strong>42</strong></td><td>8.5</td><td>26.0 cm</td></tr>
                            <tr><td><strong>43</strong></td><td>9.5</td><td>26.5 cm</td></tr>
                            <tr><td><strong>44</strong></td><td>10.0</td><td>27.0 cm</td></tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </ss-modal>
</body>

</html>
