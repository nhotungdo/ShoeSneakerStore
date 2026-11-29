<%--
    productGrid.jsp - Fragment HTML tra ve cho cac servlet AJAX
    (/searchAjax, /category, /categoryShop, /searchAjaxShop, /searchColor,
     /searchAjaxPrice*, /searchAjaxColor*).

    Servlet set request attribute "listP" (List<entity.Product>) roi forward
    vao day, nen card sau khi loc/tim kiem giong het card server-render
    vi dung chung /WEB-INF/jspf/productCard.jspf.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jspf/money.jspf" %>
<c:set var="ssCtx" value="${pageContext.request.contextPath}" />
<c:choose>
    <c:when test="${empty listP}">
        <div class="ss-empty">
            <div class="ss-empty__icon"><i class="fa fa-search" aria-hidden="true"></i></div>
            <h3>Không tìm thấy sản phẩm</h3>
            <p>Thử từ khóa khác hoặc bỏ bộ lọc để xem toàn bộ sản phẩm.</p>
        </div>
    </c:when>
    <c:otherwise>
        <c:forEach items="${listP}" var="o">
            <%@ include file="/WEB-INF/jspf/productCard.jspf" %>
        </c:forEach>
    </c:otherwise>
</c:choose>
