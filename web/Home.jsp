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
        <!-- Hero -->
        <section class="ss-hero">
            <div class="ss-container ss-hero__inner">
                <div>
                    <span class="ss-eyebrow">Bộ sưu tập 2026</span>
                    <h1 class="ss-hero__title">Giày sneaker chính hãng cho mọi phong cách</h1>
                    <p class="ss-hero__text">
                        Từ Nike, Adidas, MLB đến Puma và New Balance — chọn cho mình một đôi
                        vừa vặn, bền bỉ và đúng gu. Giao hàng toàn quốc, thanh toán khi nhận hàng.
                    </p>
                    <div class="ss-hero__actions">
                        <a class="ss-btn ss-btn--primary ss-btn--lg" href="${ssCtx}/shop">Mua sắm ngay</a>
                        <a class="ss-btn ss-btn--outline ss-btn--lg" href="#danh-muc">Xem danh mục</a>
                    </div>
                    <p class="ss-muted">
                        Hiện có <strong>${totalProduct}</strong> sản phẩm trong cửa hàng
                    </p>
                </div>

                <div class="ss-hero__media">
                    <c:choose>
                        <c:when test="${not empty listP}">
                            <img src="${listP[0].image}" alt="${listP[0].name}" />
                        </c:when>
                        <c:otherwise>
                            <img src="${ssCtx}/images/placeholder.svg" alt="" />
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </section>

        <!-- Ưu điểm -->
        <section class="ss-block ss-block--tight">
            <div class="ss-container ss-usp">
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

        <!-- Danh mục -->
        <section class="ss-block ss-block--tight" id="danh-muc">
            <div class="ss-container">
                <div class="ss-section__head">
                    <div>
                        <h2 class="ss-section__title">Danh mục sản phẩm</h2>
                        <p class="ss-section__desc">Chọn nhanh theo thương hiệu bạn yêu thích.</p>
                    </div>
                    <a class="ss-btn ss-btn--ghost ss-btn--sm" href="${ssCtx}/shop">Xem tất cả</a>
                </div>
                <div class="ss-chip-row">
                    <a class="ss-chip" href="${ssCtx}/shop">Tất cả sản phẩm</a>
                    <c:forEach items="${listCC}" var="o">
                        <a class="ss-chip" href="${ssCtx}/categoryShop?cid=${o.cid}"><c:out value="${o.cname}" /></a>
                    </c:forEach>
                </div>
            </div>
        </section>

        <!-- Sản phẩm -->
        <section class="ss-block">
            <div class="ss-container">
                <div class="ss-section__head">
                    <div>
                        <h2 class="ss-section__title">Sản phẩm</h2>
                        <p class="ss-section__desc">Danh sách được nhóm theo thương hiệu.</p>
                    </div>
                    <div class="ss-search">
                        <label class="ss-sr-only" for="ssHomeSearch">Lọc sản phẩm</label>
                        <input class="ss-search__input" id="ssHomeSearch" type="text" name="txt" value="${txtS}"
                            placeholder="Lọc nhanh sản phẩm..." autocomplete="off" oninput="searchByName(this)" />
                        <button class="ss-search__btn" type="button" aria-label="Tìm kiếm">
                            <i class="fa fa-search" aria-hidden="true"></i>
                        </button>
                    </div>
                </div>

                <div id="content">
                    <c:choose>
                        <c:when test="${not empty categorizedProducts}">
                            <c:forEach items="${categorizedProducts}" var="categoryEntry">
                                <div class="ss-cat">
                                    <div class="ss-cat__head">
                                        <h3 class="ss-cat__title">${categoryEntry.key}</h3>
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

        <!-- Về chúng tôi -->
        <section class="ss-block ss-block--tight">
            <div class="ss-container">
                <div class="ss-about">
                    <div>
                        <span class="ss-eyebrow">Về chúng tôi</span>
                        <h2 class="ss-section__title">Shoes Sneaker</h2>
                        <p class="ss-section__desc">
                            Uy tín lâu năm chuyên cung cấp giày thể thao sneaker nam, nữ hàng Replica 1:1-Like Auth
                            với chất lượng đảm bảo và giá tốt nhất tại Hà Nội.
                        </p>
                        <p class="ss-muted">
                            Bạn đang cần một đôi giày sneaker đẹp, hợp thời trang đến từ các thương hiệu lớn nhưng
                            không đủ hầu bao cho hàng chính hãng? Hãy đến với Shoes Sneaker — nơi bạn thoả lòng
                            mong ước mà chỉ phải chi ra một phần nhỏ so với giá store, vẫn sắm được đôi giày
                            chất lượng từ rep 1:1 đến siêu cấp like auth.
                        </p>
                        <a class="ss-btn ss-btn--dark" href="${ssCtx}/shop">Khám phá cửa hàng</a>
                    </div>
                    <div class="ss-about__media">
                        <c:choose>
                            <c:when test="${not empty listP}">
                                <img src="${listP[0].image}" alt="${listP[0].name}" loading="lazy" />
                            </c:when>
                            <c:otherwise>
                                <img src="${ssCtx}/images/placeholder.svg" alt="" />
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </section>
    </main>

    <jsp:include page="Footer.jsp" />

    <script>
        var ssSearchTimer = null;

        // ssLoadGrid() nam trong js/app.js, nap fragment vao #content
        // Tim kiem co debounce de khong ban request lien tuc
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
