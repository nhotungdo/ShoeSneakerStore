(function () {
    'use strict';
    var root = document.getElementById('logreg-forms');
    if (!root) return;
    var tabs = root.querySelectorAll('[data-auth-tab]');
    function activate(mode, focus) {
        root.setAttribute('data-auth-mode', mode);
        document.getElementById('login-panel').hidden = mode !== 'login';
        document.getElementById('signup-panel').hidden = mode !== 'signup';
        root.querySelectorAll('.auth-tabs a').forEach(function (tab) {
            var active = tab.getAttribute('data-auth-tab') === mode;
            tab.classList.toggle('is-active', active);
            if (active) tab.setAttribute('aria-current', 'page');
            else tab.removeAttribute('aria-current');
        });
        document.title = (mode === 'signup' ? 'Đăng ký' : 'Đăng nhập') + ' | Shoes Sneaker';
        if (focus) document.getElementById(mode === 'signup' ? 'signup-user' : 'login-user').focus();
    }
    tabs.forEach(function (tab) {
        tab.addEventListener('click', function (event) {
            if (event.ctrlKey || event.metaKey || event.shiftKey || event.altKey) return;
            event.preventDefault();
            root.querySelectorAll('.auth-alert').forEach(function (alert) { alert.hidden = true; });
            activate(tab.getAttribute('data-auth-tab'), true);
        });
    });
    root.querySelectorAll('[data-password-toggle]').forEach(function (button) {
        button.addEventListener('click', function () {
            var input = document.getElementById(button.getAttribute('data-password-toggle'));
            var show = input.type === 'password';
            input.type = show ? 'text' : 'password';
            button.textContent = show ? 'Ẩn' : 'Hiện';
            button.setAttribute('aria-label', show ? 'Ẩn mật khẩu' : 'Hiện mật khẩu');
            button.setAttribute('aria-pressed', String(show));
        });
    });
    var pass = document.getElementById('signup-pass');
    var confirm = document.getElementById('signup-repass');
    function matchPasswords() {
        var message = confirm.value && pass.value !== confirm.value ? 'Mật khẩu xác nhận chưa khớp.' : '';
        confirm.setCustomValidity(message);
        document.getElementById('password-match').textContent = message;
    }
    pass.addEventListener('input', matchPasswords);
    confirm.addEventListener('input', matchPasswords);
    activate(root.getAttribute('data-auth-mode'), false);
})();
