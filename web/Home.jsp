<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jspf/money.jspf" %>
<c:set var="pageTitle" value="Shoes Sneaker — Giày sneaker cho mọi phong cách" scope="request" />
<c:set var="pageDesc" value="Shoes Sneaker - giày sneaker nam nữ, chất lượng đảm bảo, giao hàng toàn quốc." scope="request" />
<%@ include file="/WEB-INF/jspf/head.jspf" %>
</head>

<body class="ss-page">
    <jsp:include page="Menu.jsp" />

    <main class="ss-main">
        <section class="ss-hero">
            <div class="ss-speedlines ss-speedlines--dark" aria-hidden="true"></div>
            <div class="ss-hero__deco" aria-hidden="true"></div>
            <div class="ss-container ss-hero__inner">
                <div class="ss-hero__copy" data-fx-reveal>
                    <span class="ss-eyebrow">Drop 026 / Bộ sưu tập 2026</span>
                    <h1 class="ss-hero__title">
                        <span>Không chỉ</span>
                        <span class="is-outline">là giày.</span>
                        <span class="is-hot ss-glitch" data-text="Là cá tính.">Là cá tính.</span>
                    </h1>
                    <p class="ss-hero__text">
                        Từ Nike, Adidas, MLB đến Puma và New Balance — chọn cho mình một đôi
                        vừa vặn, bền bỉ và đúng gu. Giao hàng toàn quốc, thanh toán khi nhận hàng.
                    </p>
                    <div class="ss-hero__actions">
                        <a class="ss-btn ss-btn--primary ss-btn--lg" href="${ssCtx}/shop" data-magnet="8" data-fx-burst="lines">
                            Mua sắm ngay <i class="fa fa-arrow-right" aria-hidden="true"></i>
                        </a>
                        <a class="ss-btn ss-btn--outline ss-btn--lg" href="#danh-muc">Xem danh mục</a>
                    </div>
                    <p class="ss-hero__meta">
                        Hiện có <strong>${totalProduct}</strong> sản phẩm trong cửa hàng
                        <span>Giao nhanh 24h nội thành</span>
                    </p>
                    <div class="ss-hero__stats">
                        <div class="ss-hero__stat">
                            <b><ss-count to="${totalProduct}" duration="1400">0</ss-count>+</b>
                            <span>Sản phẩm</span>
                        </div>
                        <div class="ss-hero__stat">
                            <b>4.9/5</b>
                            <span>Khách hàng</span>
                        </div>
                        <div class="ss-hero__stat">
                            <b>60<span style="font-size:12px"> ngày</span></b>
                            <span>Bảo hành</span>
                        </div>
                    </div>
                </div>

                <ss-stage class="ss-hero__stage" data-fx-reveal data-fx-delay="120">
                <div class="ss-hero__media">
                    <span class="ss-hero__badge">New<br />drop</span>
                    <c:choose>
                        <c:when test="${not empty listP}">
                            <img src="${listP[0].image}" alt="<c:out value='${listP[0].name}' />" />
                        </c:when>
                        <c:otherwise>
                            <img src="${ssCtx}/images/placeholder.svg" alt="Shoes Sneaker" />
                        </c:otherwise>
                    </c:choose>
                    <span class="ss-sticker ss-hero__sticker">
                        <i class="fa fa-bolt" aria-hidden="true"></i> Fresh kicks only
                    </span>
                </div>
                </ss-stage>
            </div>

            <ss-petals count="14"></ss-petals>
        </section>

        <div class="ss-band">
            <ss-marquee duration="26s">
                <span>Giày tuyển chọn</span>
                <span>Streetwear</span>
                <span>Limited drop</span>
                <span>Chính hãng</span>
                <span>Free ship</span>
                <span>Đổi trả 30 ngày</span>
            </ss-marquee>
        </div>

        <section class="ss-block ss-block--tight">
            <div class="ss-container ss-usp" data-fx-reveal>
                <div class="ss-usp__item">
                    <span class="ss-usp__icon"><i class="fa fa-truck" aria-hidden="true"></i></span>
                    <div>
                        <h2 class="ss-usp__title">Giao hàng toàn quốc</h2>
                        <p class="ss-usp__text">Vận chuyển khắp Việt Nam</p>
                    </div>
                </div>
                <div class="ss-usp__item">
                    <span class="ss-usp__icon"><i class="fa fa-money" aria-hidden="true"></i></span>
                    <div>
                        <h2 class="ss-usp__title">Thanh toán khi nhận</h2>
                        <p class="ss-usp__text">Nhận hàng rồi mới trả tiền</p>
                    </div>
                </div>
                <div class="ss-usp__item">
                    <span class="ss-usp__icon"><i class="fa fa-shield" aria-hidden="true"></i></span>
                    <div>
                        <h2 class="ss-usp__title">Bảo hành dài hạn</h2>
                        <p class="ss-usp__text">Bảo hành lên đến 60 ngày</p>
                    </div>
                </div>
                <div class="ss-usp__item">
                    <span class="ss-usp__icon"><i class="fa fa-refresh" aria-hidden="true"></i></span>
                    <div>
                        <h2 class="ss-usp__title">Đổi hàng dễ dàng</h2>
                        <p class="ss-usp__text">Đổi trong 30 ngày</p>
                    </div>
                </div>
            </div>
        </section>

        <c:if test="${not empty listCC}">
            <section class="ss-block ss-block--tight" id="danh-muc">
                <div class="ss-container">
                    <div class="ss-section__head" data-fx-reveal>
                        <div>
                            <span class="ss-section__index">01 / Danh mục</span>
                            <h2 class="ss-section__title">Chọn gu của bạn</h2>
                            <p class="ss-section__desc">Chọn nhanh theo thương hiệu bạn yêu thích.</p>
                        </div>
                        <a class="ss-btn ss-btn--ghost ss-btn--sm" href="${ssCtx}/shop">Xem tất cả</a>
                    </div>
                    <div class="ss-cat-grid" data-reveal-group>
                        <c:forEach items="${listCC}" var="o" varStatus="loop" begin="0" end="2">
                            <a class="ss-cat-card" href="${ssCtx}/shop?cid=${o.cid}" data-fx-reveal>
                                <span class="ss-cat-card__bg" aria-hidden="true"></span>
                                <div class="ss-cat-card__head">
                                    <span class="ss-cat-card__label">Brand / 0${loop.index + 1}</span>
                                    <h3 class="ss-cat-card__title"><c:out value="${o.cname}" /></h3>
                                </div>
                                <span class="ss-cat-card__link">
                                    Khám phá <i class="fa fa-arrow-right" aria-hidden="true"></i>
                                </span>
                            </a>
                        </c:forEach>
                    </div>
                    <ss-spark class="ss-chip-row" style="margin-top: 18px;">
                        <a class="ss-chip" href="${ssCtx}/shop">Tất cả sản phẩm</a>
                        <c:forEach items="${listCC}" var="o">
                            <a class="ss-chip" href="${ssCtx}/shop?cid=${o.cid}"><c:out value="${o.cname}" /></a>
                        </c:forEach>
                    </ss-spark>
                </div>
            </section>
        </c:if>

        <section class="ss-block">
            <div class="ss-container">
                <div class="ss-section__head" data-fx-reveal>
                    <div>
                        <span class="ss-section__index">02 / Sản phẩm</span>
                        <h2 class="ss-section__title">Mới lên kệ</h2>
                        <p class="ss-section__desc">Danh sách được nhóm theo thương hiệu.</p>
                    </div>
                    <ss-search-bar class="ss-search" style="max-width: 300px;">
                        <label class="ss-sr-only" for="ssHomeSearch">Lọc sản phẩm</label>
                        <input class="ss-search__input" id="ssHomeSearch" type="text" name="txt" value="<c:out value='${txtS}'/>"
                            placeholder="Lọc nhanh sản phẩm..." autocomplete="off" oninput="searchByName(this)" />
                        <button class="ss-search__btn" type="button" aria-label="Tìm kiếm">
                            <i class="fa fa-search" aria-hidden="true"></i>
                        </button>
                    </ss-search-bar>
                </div>

                <div id="content" class="ss-cat-feed">
                    <c:choose>
                        <c:when test="${not empty categorizedProducts}">
                            <c:forEach items="${categorizedProducts}" var="categoryEntry">
                                <div class="ss-cat">
                                    <div class="ss-cat__head">
                                        <h3 class="ss-cat__title"><c:out value="${categoryEntry.key}" /></h3>
                                        <span class="ss-muted">${categoryEntry.value.size()} sản phẩm</span>
                                    </div>
                                    <div class="ss-product-grid">
                                        <c:forEach items="${categoryEntry.value}" var="o">
                                            <%@ include file="/WEB-INF/jspf/productCard.jspf" %>
                                        </c:forEach>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:when test="${empty listP}">
                            <div class="ss-empty">
                                <div class="ss-empty__icon"><i class="fa fa-shopping-bag" aria-hidden="true"></i></div>
                                <h3>Chưa có sản phẩm để hiển thị</h3>
                                <c:choose>
                                    <c:when test="${databaseUnavailable}">
                                        <p>Không kết nối được database. Vui lòng kiểm tra SQL Server và cấu hình DB_URL.</p>
                                    </c:when>
                                    <c:otherwise>
                                        <p>Cửa hàng đang cập nhật sản phẩm mới, vui lòng quay lại sau.</p>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="ss-cat">
                                <div class="ss-cat__head">
                                    <h3 class="ss-cat__title">Tất cả sản phẩm</h3>
                                    <span class="ss-muted">${listP.size()} sản phẩm</span>
                                </div>
                                <div class="ss-product-grid">
                                    <c:forEach items="${listP}" var="o">
                                        <%@ include file="/WEB-INF/jspf/productCard.jspf" %>
                                    </c:forEach>
                                </div>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </section>

        <section class="ss-block ss-block--tight">
            <div class="ss-container">
                <div class="ss-stats" data-fx-reveal>
                    <div class="ss-stat">
                        <span class="ss-stat__value"><ss-count to="12000" suffix="+">0</ss-count></span>
                        <span class="ss-stat__label">Khách hàng tin chọn</span>
                    </div>
                    <div class="ss-stat">
                        <span class="ss-stat__value"><ss-count to="98" suffix="%">0</ss-count></span>
                        <span class="ss-stat__label">Đánh giá hài lòng</span>
                    </div>
                    <div class="ss-stat">
                        <span class="ss-stat__value">24<span style="font-size:18px">h</span></span>
                        <span class="ss-stat__label">Giao nội thành</span>
                    </div>
                    <div class="ss-stat">
                        <span class="ss-stat__value">30<span style="font-size:18px"> ngày</span></span>
                        <span class="ss-stat__label">Đổi trả miễn phí</span>
                    </div>
                </div>
            </div>
        </section>

        <section class="ss-block">
            <div class="ss-container">
                <div class="ss-editorial" data-fx-reveal>
                    <div class="ss-editorial__media">
                        <c:choose>
                            <c:when test="${not empty listP}">
                                <img src="${listP[0].image}" alt="<c:out value='${listP[0].name}' />" loading="lazy" />
                            </c:when>
                            <c:otherwise>
                                <img src="${ssCtx}/images/placeholder.svg" alt="Shoes Sneaker" />
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <div class="ss-editorial__body">
                        <span class="ss-editorial__stamp">Shoes<br />Sneaker<br />Club</span>
                        <span class="ss-eyebrow ss-eyebrow--light">Về chúng tôi</span>
                        <h2 class="ss-section__title">Không chạy theo xu hướng. Chọn đúng đôi.</h2>
                        <p class="ss-editorial__text">
                            Uy tín lâu năm chuyên cung cấp giày thể thao sneaker nam, nữ với chất lượng
                            đảm bảo và giá tốt nhất tại Hà Nội. Bạn đang cần một đôi giày sneaker đẹp,
                            hợp thời trang đến từ các thương hiệu lớn nhưng không đủ hầu bao cho hàng
                            chính hãng? Hãy đến với Shoes Sneaker — nơi bạn thoả lòng mong ước mà chỉ
                            phải chi ra một phần nhỏ so với giá store.
                        </p>
                        <div class="ss-editorial__actions">
                            <a class="ss-btn ss-btn--lime" href="${ssCtx}/shop">Khám phá cửa hàng</a>
                            <a class="ss-btn ss-btn--ghost-light" href="${ssCtx}/invoiceDetail">Đơn hàng của tôi</a>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </main>

    <jsp:include page="Footer.jsp" />

    <script>
        var ssSearchTimer = null;

        function searchByName(inputElement) {
            if (!inputElement) {
                return;
            }
            var txtSearch = inputElement.value.trim();
            if (ssSearchTimer) {
                clearTimeout(ssSearchTimer);
            }
            ssSearchTimer = setTimeout(function () {
                ssLoadGrid('/searchAjax', { txt: txtSearch });
            }, 300);
        }

        function loadByCategory(categoryId) {
            if (!categoryId) {
                return;
            }
            ssLoadGrid('/category', { cid: categoryId });
        }

        function load(cateid) {
            loadByCategory(cateid);
        }
    </script>
</body>

</html>
