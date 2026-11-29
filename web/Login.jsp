<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="showSignup" value="${showSignup or (pageContext.request.method eq 'GET' and (param.mode eq 'signup' or requestScope['jakarta.servlet.forward.servlet_path'] eq '/signup'))}" />
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>${showSignup ? 'Đăng ký' : 'Đăng nhập'} | Shoes Sneaker</title>
    <%@ include file="/WEB-INF/jspf/typography.jspf" %>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/auth.css">
    <script src="${pageContext.request.contextPath}/js/login_register.js" defer></script>
</head>
<body class="auth-page">
    <header class="auth-nav">
        <a class="auth-brand" href="${pageContext.request.contextPath}/home" aria-label="Shoes Sneaker - Trang chủ"><span>S</span> Shoes<em>Sneaker</em></a>
        <a class="auth-back" href="${pageContext.request.contextPath}/shop">Khám phá cửa hàng <span aria-hidden="true">↗</span></a>
    </header>
    <main class="auth-layout" id="logreg-forms" data-auth-mode="${showSignup ? 'signup' : 'login'}">
        <aside class="auth-story" aria-label="Shoes Sneaker">
            <img class="auth-story__image" src="${pageContext.request.contextPath}/images/vector.jpg" alt="Bộ sưu tập giày sneaker nhiều phong cách">
            <div class="auth-story__content">
                <span class="auth-kicker">FOR EVERY STEP.</span>
                <h1>Phong cách riêng.<br>Dấu ấn của bạn.</h1>
                <p>Đôi giày phù hợp cho mọi hành trình. Khám phá bộ sưu tập và tìm phong cách thuộc về bạn.</p>
                <div class="auth-story__tags"><span>Đa dạng thương hiệu</span><span>Đổi hàng dễ dàng</span></div>
            </div>
            <span class="auth-story__edition">SHOES SNEAKER / EVERYDAY COLLECTION</span>
        </aside>
        <div class="auth-content">
            <div class="auth-form-card">
                <div class="auth-tabs" aria-label="Tài khoản">
                    <a href="${pageContext.request.contextPath}/login" data-auth-tab="login" class="${showSignup ? '' : 'is-active'}" ${showSignup ? '' : 'aria-current="page"'}>Đăng nhập</a>
                    <a href="${pageContext.request.contextPath}/login?mode=signup" data-auth-tab="signup" class="${showSignup ? 'is-active' : ''}" ${showSignup ? 'aria-current="page"' : ''}>Đăng ký</a>
                </div>
                <c:if test="${not empty error}"><div class="auth-alert auth-alert--error" role="alert"><c:out value="${error}" /></div></c:if>
                <c:if test="${not empty mess}"><div class="auth-alert auth-alert--success" role="status"><c:out value="${mess}" /></div></c:if>

                <section id="login-panel" ${showSignup ? 'hidden' : ''}>
                    <span class="auth-kicker auth-kicker--accent">CHÀO MỪNG TRỞ LẠI</span>
                    <h2>Đăng nhập tài khoản</h2>
                    <p class="auth-description">Tiếp tục hành trình tìm kiếm đôi giày yêu thích.</p>
                    <form class="login-form auth-form" action="${pageContext.request.contextPath}/login" method="post">
                        <div class="auth-field"><label for="login-user">Tên đăng nhập</label><input id="login-user" name="user" value="<c:out value='${username}'/>" type="text" placeholder="Nhập tên đăng nhập" autocomplete="username" required></div>
                        <div class="auth-field"><label for="login-pass">Mật khẩu</label><div class="auth-password"><input id="login-pass" name="pass" type="password" placeholder="Nhập mật khẩu" autocomplete="current-password" required><button type="button" data-password-toggle="login-pass" aria-label="Hiện mật khẩu" aria-pressed="false">Hiện</button></div></div>
                        <div class="auth-options"><label class="auth-check"><input type="checkbox" name="remember" value="1" ${not empty cookie.userC.value ? 'checked' : ''}> Ghi nhớ đăng nhập</label><a href="${pageContext.request.contextPath}/forgotPassword">Quên mật khẩu?</a></div>
                        <button type="submit" class="auth-submit">Đăng nhập <span aria-hidden="true">→</span></button>
                    </form>
                    <p class="auth-switch">Chưa có tài khoản? <a id="btn-signup" href="${pageContext.request.contextPath}/login?mode=signup" data-auth-tab="signup">Đăng ký ngay</a></p>
                </section>

                <section id="signup-panel" ${showSignup ? '' : 'hidden'}>
                    <span class="auth-kicker auth-kicker--accent">BẮT ĐẦU HÀNH TRÌNH MỚI</span>
                    <h2>Tạo tài khoản của bạn</h2>
                    <p class="auth-description">Gia nhập Shoes Sneaker để mua sắm và theo dõi đơn hàng dễ dàng hơn.</p>
                    <form class="auth-form" id="signup-form" action="${pageContext.request.contextPath}/signup" method="post">
                        <div class="auth-field"><label for="signup-user">Tên đăng nhập</label><input id="signup-user" name="user" value="<c:out value='${signupUser}'/>" type="text" placeholder="Chọn tên đăng nhập" autocomplete="username" required></div>
                        <div class="auth-field"><label for="signup-email">Địa chỉ email</label><input id="signup-email" name="email" value="<c:out value='${showSignup ? param.email : ""}'/>" type="email" placeholder="ban@example.com" autocomplete="email" required></div>
                        <div class="auth-field"><label for="signup-pass">Mật khẩu</label><div class="auth-password"><input id="signup-pass" name="pass" type="password" placeholder="Tạo mật khẩu" autocomplete="new-password" required><button type="button" data-password-toggle="signup-pass" aria-label="Hiện mật khẩu" aria-pressed="false">Hiện</button></div></div>
                        <div class="auth-field"><label for="signup-repass">Xác nhận mật khẩu</label><div class="auth-password"><input id="signup-repass" name="repass" type="password" placeholder="Nhập lại mật khẩu" autocomplete="new-password" aria-describedby="password-match" required><button type="button" data-password-toggle="signup-repass" aria-label="Hiện mật khẩu" aria-pressed="false">Hiện</button></div><small id="password-match" aria-live="polite"></small></div>
                        <button type="submit" class="auth-submit">Tạo tài khoản <span aria-hidden="true">→</span></button>
                    </form>
                    <p class="auth-switch">Đã có tài khoản? <a id="cancel_signup" href="${pageContext.request.contextPath}/login" data-auth-tab="login">Đăng nhập</a></p>
                </section>
                <div class="auth-form-foot"><span aria-hidden="true">◇</span> Mua sắm dễ dàng. Phong cách mỗi ngày.</div>
            </div>
        </div>
    </main>
    <footer class="auth-footer"><span>© Shoes Sneaker</span><span>YOUR STYLE. YOUR NEXT STEP.</span></footer>
</body>
</html>
