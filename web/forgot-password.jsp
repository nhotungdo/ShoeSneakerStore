<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Quên mật khẩu | Shoes Sneaker</title>
    <%@ include file="/WEB-INF/jspf/typography.jspf" %>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/auth.css" />
</head>

<body class="auth-page">
    <header class="auth-nav">
        <a class="auth-brand" href="${pageContext.request.contextPath}/home"
            aria-label="Shoes Sneaker - Trang chủ"><span>S</span> Shoes<em>Sneaker</em></a>
        <a class="auth-back" href="${pageContext.request.contextPath}/login">Quay lại đăng nhập
            <span aria-hidden="true">↗</span></a>
    </header>

    <main class="auth-layout">
        <aside class="auth-story" aria-label="Shoes Sneaker">
            <img class="auth-story__image" src="${pageContext.request.contextPath}/images/vector.jpg"
                alt="Bộ sưu tập giày sneaker nhiều phong cách" />
            <div class="auth-story__content">
                <span class="auth-kicker">KHÔI PHỤC TÀI KHOẢN</span>
                <h1>Quên mật khẩu?<br>Không sao cả.</h1>
                <p>
                    Nhập đúng tên đăng nhập và email bạn đã dùng khi tạo tài khoản, chúng tôi sẽ gửi
                    mật khẩu vào hộp thư đó.
                </p>
                <div class="auth-story__tags"><span>Gửi qua email</span><span>Hỗ trợ 8:00 - 22:00</span></div>
            </div>
            <span class="auth-story__edition">SHOES SNEAKER / ACCOUNT RECOVERY</span>
        </aside>

        <div class="auth-content">
            <div class="auth-form-card">
                <span class="auth-kicker auth-kicker--accent">LẤY LẠI MẬT KHẨU</span>
                <h2>Quên mật khẩu</h2>
                <p class="auth-description">Mật khẩu sẽ được gửi tới email bạn đăng ký.</p>

                <c:if test="${not empty error}">
                    <div class="auth-alert auth-alert--error" role="alert"><c:out value="${error}" /></div>
                </c:if>
                <c:if test="${not empty mess}">
                    <div class="auth-alert auth-alert--success" role="status"><c:out value="${mess}" /></div>
                </c:if>

                <form class="auth-form" action="forgotPassword" method="post">
                    <div class="auth-field">
                        <label for="username">Tên đăng nhập</label>
                        <input id="username" name="username" type="text" placeholder="Tên đăng nhập của bạn"
                            autocomplete="username" required autofocus />
                    </div>

                    <div class="auth-field">
                        <label for="email">Email</label>
                        <input id="email" name="email" type="email" placeholder="ban@example.com"
                            autocomplete="email" required />
                    </div>

                    <button class="auth-submit" type="submit">Gửi mật khẩu qua email <span
                            aria-hidden="true">→</span></button>
                </form>

                <p class="auth-switch">Đã nhớ ra? <a href="${pageContext.request.contextPath}/login">Đăng nhập</a></p>
                <div class="auth-form-foot"><span aria-hidden="true">◇</span> Mua sắm dễ dàng. Phong cách mỗi ngày.</div>
            </div>
        </div>
    </main>

    <footer class="auth-footer"><span>© Shoes Sneaker</span><span>YOUR STYLE. YOUR NEXT STEP.</span></footer>
</body>

</html>
