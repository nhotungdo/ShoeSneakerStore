<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Hồ sơ của tôi | Shoes Sneaker</title>
    <%@ include file="/WEB-INF/jspf/typography.jspf" %>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/auth.css" />
</head>

<body class="auth-page">
    <header class="auth-nav">
        <a class="auth-brand" href="${pageContext.request.contextPath}/home"
            aria-label="Shoes Sneaker - Trang chủ"><span>S</span> Shoes<em>Sneaker</em></a>
        <a class="auth-back" href="${pageContext.request.contextPath}/home">Về trang chủ
            <span aria-hidden="true">↗</span></a>
    </header>

    <main class="auth-layout">
        <aside class="auth-story" aria-label="Shoes Sneaker">
            <img class="auth-story__image" src="${pageContext.request.contextPath}/images/vector.jpg"
                alt="Bộ sưu tập giày sneaker nhiều phong cách" />
            <div class="auth-story__content">
                <span class="auth-kicker">TÀI KHOẢN CỦA BẠN</span>
                <h1>Thông tin đúng.<br>Đơn hàng mượt.</h1>
                <p>
                    Cập nhật tên đăng nhập, mật khẩu và email để chúng tôi liên hệ và giao hàng chính xác nhất.
                </p>
                <div class="auth-story__tags"><span>Bảo mật tài khoản</span><span>Giao hàng chính xác</span></div>
            </div>
            <span class="auth-story__edition">SHOES SNEAKER / MY ACCOUNT</span>
        </aside>

        <div class="auth-content">
            <div class="auth-form-card">
                <span class="auth-kicker auth-kicker--accent">HỒ SƠ CỦA TÔI</span>
                <h2>Cập nhật tài khoản</h2>
                <p class="auth-description">
                    Đang đăng nhập với <strong><c:out value="${sessionScope.acc.user}" /></strong>.
                </p>

                <c:if test="${not empty error}">
                    <div class="auth-alert auth-alert--error" role="alert"><c:out value="${error}" /></div>
                </c:if>
                <c:if test="${not empty mess}">
                    <div class="auth-alert auth-alert--success" role="status"><c:out value="${mess}" /></div>
                </c:if>

                <form class="auth-form" action="editProfile" method="post">
                    <div class="auth-field">
                        <label for="username">Tên đăng nhập</label>
                        <input id="username" name="username" type="text" autocomplete="username"
                            value="<c:out value='${sessionScope.acc.user}' />" required autofocus />
                    </div>

                    <div class="auth-field">
                        <label for="password">Mật khẩu</label>
                        <input id="password" name="password" type="password" autocomplete="new-password"
                            value="<c:out value='${sessionScope.acc.pass}' />" required />
                    </div>

                    <div class="auth-field">
                        <label for="email">Email</label>
                        <input id="email" name="email" type="email" autocomplete="email"
                            value="<c:out value='${sessionScope.acc.email}' />" required />
                    </div>

                    <button class="auth-submit" type="submit">Lưu thay đổi <span aria-hidden="true">→</span></button>
                </form>

                <p class="auth-switch">
                    <a href="${pageContext.request.contextPath}/invoiceDetail">Hóa đơn của tôi</a>
                    ·
                    <a href="${pageContext.request.contextPath}/managerCart">Giỏ hàng</a>
                </p>
                <div class="auth-form-foot"><span aria-hidden="true">◇</span> Thông tin của bạn được bảo mật.</div>
            </div>
        </div>
    </main>

    <footer class="auth-footer"><span>© Shoes Sneaker</span><span>YOUR STYLE. YOUR NEXT STEP.</span></footer>
</body>

</html>
