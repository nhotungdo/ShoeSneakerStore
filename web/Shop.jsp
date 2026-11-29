<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jspf/money.jspf" %>
<c:set var="pageTitle" value="Cửa hàng — Shoes Sneaker" scope="request" />
<c:set var="pageDesc" value="Tất cả giày sneaker tại Shoes Sneaker: Nike, Adidas, MLB, Puma, New Balance." scope="request" />
<%@ include file="/WEB-INF/jspf/head.jspf" %>
</head>

<body class="ss-page">
    <jsp:include page="Menu.jsp" />

    <main class="ss-main">
        <div class="ss-container">
            <ul class="ss-breadcrumb">
                <li><a href="${ssCtx}/home">Trang chủ</a></li>
                <li class="is-current">Cửa hàng</li>
            </ul>

            <div class="ss-shop">
                <!-- Bộ lọc -->
                <aside class="ss-filters">
                    <div class="ss-panel">
                        <h2 class="ss-filters__title">Danh mục</h2>
                        <div class="ss-filter-list">
                            <a class="ss-filter-link" href="${ssCtx}/shop">Tất cả sản phẩm</a>
                            <c:forEach items="${listCC}" var="o">
                                <a class="ss-filter-link" href="${ssCtx}/shop"
                                    onclick="load(${o.cid}); return false;">${o.cname}</a>
                            </c:forEach>
                        </div>
                    </div>

                    <div class="ss-panel">
                        <h2 class="ss-filters__title">Tìm kiếm</h2>
                        <div class="ss-search">
                            <label class="ss-sr-only" for="shopSearch">Tìm sản phẩm</label>
                            <input class="ss-search__input" id="shopSearch" type="text" name="txt" value="${txtS}"
                                placeholder="Tên sản phẩm..." autocomplete="off" oninput="searchByName(this)" />
                            <button class="ss-search__btn" type="button" aria-label="Tìm kiếm">
                                <i class="fa fa-search" aria-hidden="true"></i>
                            </button>
                        </div>
                    </div>

                    <div class="ss-panel">
                        <h2 class="ss-filters__title">Khoảng giá</h2>
                        <label class="ss-radio">
                            <input type="radio" name="priceRange" value="under100" onchange="searchByPriceUnder100()" />
                            Dưới 100
                        </label>
                        <label class="ss-radio">
                            <input type="radio" name="priceRange" id="100to200" value="100to200"
                                onchange="searchByPrice100To200()" />
                            100 – 200
                        </label>
                        <label class="ss-radio">
                            <input type="radio" name="priceRange" id="above200" value="above200"
                                onchange="searchByPriceAbove200()" />
                            Trên 200
                        </label>

                        <div class="ss-range">
                            <label class="ss-sr-only" for="priceMin">Giá từ</label>
                            <input class="ss-input" id="priceMin" type="number" placeholder="Từ"
                                oninput="searchByPriceMinToMax()" />
                            <label class="ss-sr-only" for="priceMax">Giá đến</label>
                            <input class="ss-input" id="priceMax" type="number" placeholder="Đến"
                                oninput="searchByPriceMinToMax()" />
                        </div>
                    </div>

                    <div class="ss-panel">
                        <h2 class="ss-filters__title">Màu sắc</h2>
                        <div class="ss-color-list">
                            <button class="ss-color-dot" type="button" style="background:#ffffff"
                                title="Trắng" aria-label="Trắng" onclick="searchByColor('white')"></button>
                            <button class="ss-color-dot" type="button" style="background:#9e9e9e"
                                title="Xám" aria-label="Xám" onclick="searchByColor('gray')"></button>
                            <button class="ss-color-dot" type="button" style="background:#212529"
                                title="Đen" aria-label="Đen" onclick="searchByColor('black')"></button>
                            <button class="ss-color-dot" type="button" style="background:#12a150"
                                title="Xanh lá" aria-label="Xanh lá" onclick="searchByColor('green')"></button>
                            <button class="ss-color-dot" type="button" style="background:#2563eb"
                                title="Xanh dương" aria-label="Xanh dương" onclick="searchByColor('blue')"></button>
                            <button class="ss-color-dot" type="button" style="background:#f0b429"
                                title="Vàng" aria-label="Vàng" onclick="searchByColor('yellow')"></button>
                            <button class="ss-color-dot" type="button" style="background:#dc2626"
                                title="Đỏ" aria-label="Đỏ" onclick="searchByColor('red')"></button>
                            <button class="ss-color-dot" type="button" style="background:#0e9f9f"
                                title="Xanh ngọc" aria-label="Xanh ngọc" onclick="searchByColor('teal')"></button>
                        </div>
                    </div>

                    <a class="ss-btn ss-btn--outline ss-btn--sm ss-btn--block" href="${ssCtx}/shop">Xoá bộ lọc</a>
                </aside>

                <!-- Danh sách sản phẩm -->
                <section>
                    <div class="ss-section__head">
                        <div>
                            <h1 class="ss-section__title">Tất cả sản phẩm</h1>
                            <p class="ss-section__desc">
                                Trang <strong>${tag}</strong> / ${endPage} — ${listP.size()} sản phẩm
                            </p>
                        </div>
                    </div>

                    <div class="ss-product-grid ss-product-grid--3" id="content">
                        <c:forEach items="${listP}" var="o">
                            <%@ include file="/WEB-INF/jspf/productCard.jspf" %>
                        </c:forEach>
                        <c:if test="${empty listP}">
                            <div class="ss-empty">
                                <div class="ss-empty__icon"><i class="fa fa-shopping-bag" aria-hidden="true"></i></div>
                                <h3>Chưa có sản phẩm</h3>
                                <p>Cửa hàng đang cập nhật sản phẩm mới, vui lòng quay lại sau.</p>
                            </div>
                        </c:if>
                    </div>

                    <nav id="shopPagination" aria-label="Page navigation">
                        <ul class="ss-pagination">
                            <c:if test="${tag != 1}">
                                <li>
                                    <a href="${ssCtx}/shop?index=${tag-1}" aria-label="Trang trước">
                                        <i class="fa fa-angle-left" aria-hidden="true"></i>
                                    </a>
                                </li>
                            </c:if>
                            <c:forEach begin="1" end="${endPage}" var="i">
                                <li class="${tag == i ? 'is-active' : ''}">
                                    <a href="${ssCtx}/shop?index=${i}">${i}</a>
                                </li>
                            </c:forEach>
                            <c:if test="${tag != endPage}">
                                <li>
                                    <a href="${ssCtx}/shop?index=${tag+1}" aria-label="Trang sau">
                                        <i class="fa fa-angle-right" aria-hidden="true"></i>
                                    </a>
                                </li>
                            </c:if>
                        </ul>
                    </nav>
                </section>
            </div>
        </div>
    </main>

    <jsp:include page="Footer.jsp" />

    <script>
        var ssSearchTimer = null;

        function ssHidePagination() {
            var nav = document.getElementById('shopPagination');
            if (nav) {
                nav.style.display = 'none';
            }
        }

        function searchByColor(color) {
            ssLoadGrid('/searchColor', { color: color }, ssHidePagination);
        }

        function load(cateid) {
            ssLoadGrid('/categoryShop', { cid: cateid }, ssHidePagination);
        }

        function searchByName(param) {
            var txtSearch = param.value.trim();
            if (ssSearchTimer) {
                clearTimeout(ssSearchTimer);
            }
            ssSearchTimer = setTimeout(function () {
                ssLoadGrid('/searchAjaxShop', { txt: txtSearch }, ssHidePagination);
            }, 250);
        }

        function searchByPriceMinToMax() {
            ssLoadGrid('/searchAjaxPriceMinToMax', {
                priceMin: document.getElementById('priceMin').value,
                priceMax: document.getElementById('priceMax').value
            }, ssHidePagination);
        }

        function searchByPriceUnder100() {
            ssLoadGrid('/searchAjaxPriceUnder100Shop', null, ssHidePagination);
        }

        function searchByPrice100To200() {
            ssLoadGrid('/searchAjaxPrice100To200Shop', null, ssHidePagination);
        }

        function searchByPriceAbove200() {
            ssLoadGrid('/searchAjaxPriceAbove200Shop', null, ssHidePagination);
        }
    </script>
</body>

</html>
