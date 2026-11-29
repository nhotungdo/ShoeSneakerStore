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
                <!-- Ảnh sản phẩm -->
                <div class="ss-gallery">
                    <div class="ss-gallery__main">
                        <img id="ssMainImage" src="${detail.image}" alt="${detail.name}" />
                    </div>
                    <div class="ss-gallery__thumbs">
                        <button class="ss-gallery__thumb is-active" type="button" onclick="ssSelectImage(this)"
                            data-src="${detail.image}">
                            <img src="${detail.image}" alt="${detail.name} - ảnh 1" />
                        </button>
                        <c:if test="${not empty detail.image2}">
                            <button class="ss-gallery__thumb" type="button" onclick="ssSelectImage(this)"
                                data-src="${detail.image2}">
                                <img src="${detail.image2}" alt="${detail.name} - ảnh 2" />
                            </button>
                        </c:if>
                        <c:if test="${not empty detail.image3}">
                            <button class="ss-gallery__thumb" type="button" onclick="ssSelectImage(this)"
                                data-src="${detail.image3}">
                                <img src="${detail.image3}" alt="${detail.name} - ảnh 3" />
                            </button>
                        </c:if>
                        <c:if test="${not empty detail.image4}">
                            <button class="ss-gallery__thumb" type="button" onclick="ssSelectImage(this)"
                                data-src="${detail.image4}">
                                <img src="${detail.image4}" alt="${detail.name} - ảnh 4" />
                            </button>
                        </c:if>
                    </div>
                </div>

                <!-- Thông tin sản phẩm -->
                <div>
                    <h1 class="ss-detail__title">${detail.name}</h1>
                    <p class="ss-detail__price">
                        <fmt:formatNumber value="${detail.price}" maxFractionDigits="0" />đ
                    </p>
                    <p class="ss-detail__desc">${detail.description}</p>

                    <table class="ss-spec">
                        <tbody>
                            <tr>
                                <th scope="row">Model</th>
                                <td>${detail.model}</td>
                            </tr>
                            <tr>
                                <th scope="row">Màu sắc</th>
                                <td>${detail.color}</td>
                            </tr>
                            <tr>
                                <th scope="row">Giao hàng</th>
                                <td>${detail.delivery}</td>
                            </tr>
                        </tbody>
                    </table>

                    <form action="addCart?pid=${detail.id}" method="post" class="ss-buy">
                        <div class="ss-buy__row">
                            <span class="ss-buy__label">Số lượng</span>
                            <div class="ss-qty">
                                <button type="button" data-step="-1" aria-label="Giảm số lượng">
                                    <i class="fa fa-minus" aria-hidden="true"></i>
                                </button>
                                <input name="quantity" type="number" min="1" max="999" value="1" required />
                                <button type="button" data-step="1" aria-label="Tăng số lượng">
                                    <i class="fa fa-plus" aria-hidden="true"></i>
                                </button>
                            </div>
                        </div>

                        <div class="ss-buy__row" style="flex-direction: column; align-items: flex-start; gap: 8px;">
                            <div style="display: flex; justify-content: space-between; width: 100%; align-items: center;">
                                <span class="ss-buy__label font-weight-bold">Chọn Kích cỡ (Size EU)</span>
                                <a href="javascript:void(0)" onclick="openSizeGuide()" style="font-size: 12px; color: var(--ss-accent-500); text-decoration: underline;">
                                    <i class="fa fa-ruler"></i> Bảng hướng dẫn chọn size
                                </a>
                            </div>
                            <div class="ss-size" style="display: flex; gap: 8px; flex-wrap: wrap;">
                                <label style="cursor: pointer;">
                                    <input type="radio" name="size" value="39" />
                                    <span class="ss-size-pill">39</span>
                                </label>
                                <label style="cursor: pointer;">
                                    <input type="radio" name="size" value="40" checked />
                                    <span class="ss-size-pill">40</span>
                                </label>
                                <label style="cursor: pointer;">
                                    <input type="radio" name="size" value="41" />
                                    <span class="ss-size-pill">41</span>
                                </label>
                                <label style="cursor: pointer;">
                                    <input type="radio" name="size" value="42" />
                                    <span class="ss-size-pill">42</span>
                                </label>
                                <label style="cursor: pointer;">
                                    <input type="radio" name="size" value="43" />
                                    <span class="ss-size-pill">43</span>
                                </label>
                                <label style="cursor: pointer;">
                                    <input type="radio" name="size" value="44" />
                                    <span class="ss-size-pill">44</span>
                                </label>
                            </div>
                        </div>

                        <div class="ss-buy__row" style="margin-top: 16px;">
                            <button class="ss-btn ss-btn--primary ss-btn--lg" type="submit" style="flex: 1;">
                                <i class="fa fa-shopping-bag mr-1"></i> Mua ngay
                            </button>
                            <button class="ss-btn ss-btn--dark ss-btn--lg" type="submit" style="flex: 1;">
                                <i class="fa fa-shopping-cart mr-1"></i> Thêm vào giỏ
                            </button>
                        </div>
                    </form>
                </div>
            </div>

            <!-- Tab thông tin -->
            <section class="ss-block">
                <div class="ss-tabs" role="tablist">
                    <button class="ss-tabs__item is-active" type="button" role="tab" aria-selected="true"
                        onclick="ssShowTab('description', this)">Mô tả</button>
                    <button class="ss-tabs__item" type="button" role="tab" aria-selected="false"
                        onclick="ssShowTab('info', this)">Thông tin thêm</button>
                    <button class="ss-tabs__item" type="button" role="tab" aria-selected="false"
                        onclick="ssShowTab('reviews', this)">
                        Đánh giá (<span id="reviewCount">${countAllReview}</span>)
                    </button>
                </div>

                <div class="ss-tab-panel is-active" id="description" role="tabpanel">
                    <h2 class="ss-section__title">Mô tả sản phẩm</h2>
                    <p class="ss-muted">
                        <strong><fmt:formatNumber value="${detail.price}" maxFractionDigits="0" />đ</strong>
                    </p>
                    <p>${detail.description}</p>
                </div>

                <div class="ss-tab-panel" id="info" role="tabpanel">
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
                                <td>${detail.model}</td>
                            </tr>
                            <tr>
                                <th scope="row">Màu sắc</th>
                                <td>${detail.color}</td>
                            </tr>
                        </tbody>
                    </table>
                </div>

                <div class="ss-tab-panel" id="reviews" role="tabpanel">
                    <h2 class="ss-section__title">
                        <span>${countAllReview}</span> đánh giá cho ${detail.name}
                    </h2>

                    <div class="ss-panel" style="margin-top: var(--ss-sp-4);">
                        <label class="ss-label" for="form76">Viết đánh giá của bạn</label>
                        <textarea id="form76" class="ss-textarea" rows="4" maxlength="5000"
                            placeholder="Chia sẻ cảm nhận về sản phẩm..."></textarea>
                        <div class="ss-center" style="margin-top: var(--ss-sp-3);">
                            <button class="ss-btn ss-btn--primary" type="button" onclick="addReview(${detail.id})">
                                Gửi đánh giá
                            </button>
                        </div>
                    </div>

                    <div style="margin-top: var(--ss-sp-4);">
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
            </section>

            <!-- Sản phẩm liên quan -->
            <c:if test="${not empty listRelatedProduct}">
                <section class="ss-block ss-block--tight">
                    <div class="ss-section__head">
                        <div>
                            <h2 class="ss-section__title">Sản phẩm liên quan</h2>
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
        var SS_CTX = '${pageContext.request.contextPath}';

        // Doi anh lon khi bam thumbnail
        function ssSelectImage(button) {
            var main = document.getElementById('ssMainImage');
            if (!main) {
                return;
            }
            main.src = button.getAttribute('data-src');
            var thumbs = document.querySelectorAll('.ss-gallery__thumb');
            for (var i = 0; i < thumbs.length; i++) {
                thumbs[i].classList.remove('is-active');
            }
            button.classList.add('is-active');
        }

        // Chuyen tab mo ta / thong tin / danh gia
        function ssShowTab(id, button) {
            var panels = document.querySelectorAll('.ss-tab-panel');
            for (var i = 0; i < panels.length; i++) {
                panels[i].classList.toggle('is-active', panels[i].id === id);
            }
            var tabs = document.querySelectorAll('.ss-tabs__item');
            for (var j = 0; j < tabs.length; j++) {
                var isActive = tabs[j] === button;
                tabs[j].classList.toggle('is-active', isActive);
                tabs[j].setAttribute('aria-selected', isActive ? 'true' : 'false');
            }
        }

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
            if (modal) modal.style.display = 'flex';
        }
        function closeSizeGuide() {
            var modal = document.getElementById('sizeGuideModal');
            if (modal) modal.style.display = 'none';
        }
    </script>

    <!-- Modal Hướng dẫn chọn size giày -->
    <div id="sizeGuideModal" style="display: none; position: fixed; inset: 0; z-index: 9999; background: rgba(0,0,0,0.6); align-items: center; justify-content: center; backdrop-filter: blur(4px);">
        <div style="background: #fff; width: 90%; max-width: 500px; border-radius: 14px; overflow: hidden; box-shadow: 0 20px 60px rgba(0,0,0,0.3);">
            <div style="display: flex; justify-content: space-between; align-items: center; padding: 18px 24px; border-bottom: 1px solid var(--ss-border); background: var(--ss-surface-2);">
                <h4 style="margin: 0; font-size: 16px; font-weight: 700;"><i class="fa fa-ruler-horizontal mr-2"></i> Bảng quy đổi Size giày Sneaker</h4>
                <button type="button" onclick="closeSizeGuide()" style="border: none; background: none; font-size: 22px; cursor: pointer; color: var(--ss-text-muted);">&times;</button>
            </div>
            <div style="padding: 24px;">
                <p style="font-size: 13px; color: var(--ss-text-muted); margin-bottom: 16px;">
                    Đo chiều dài từ gót chân đến đầu ngón chân dài nhất để chọn size chuẩn nhất:
                </p>
                <table class="ss-spec" style="width: 100%; text-align: center; font-size: 13px;">
                    <thead>
                        <tr style="background: var(--ss-surface-3);">
                            <th style="padding: 8px;">Size EU</th>
                            <th style="padding: 8px;">Size US</th>
                            <th style="padding: 8px;">Chiều dài chân (cm)</th>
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
            <div style="padding: 14px 24px; background: var(--ss-surface-2); text-align: right; border-top: 1px solid var(--ss-border);">
                <button type="button" class="ss-btn ss-btn--primary ss-btn--sm" onclick="closeSizeGuide()">Đã hiểu</button>
            </div>
        </div>
    </div>
</body>

</html>
