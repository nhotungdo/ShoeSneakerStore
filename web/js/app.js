(function () {
    'use strict';

    var script = document.currentScript || document.querySelector('script[data-ctx]');
    var CTX = (script && script.getAttribute('data-ctx')) || '';

    window.ssCtx = CTX;

    function onReady(fn) {
        if (document.readyState === 'loading') {
            document.addEventListener('DOMContentLoaded', fn);
        } else {
            fn();
        }
    }

    window.ssLoadGrid = function (path, params, onDone) {
        var query = [];
        if (params) {
            for (var key in params) {
                if (Object.prototype.hasOwnProperty.call(params, key)) {
                    query.push(encodeURIComponent(key) + '=' + encodeURIComponent(params[key] == null ? '' : params[key]));
                }
            }
        }
        var xhr = new XMLHttpRequest();
        xhr.open('GET', CTX + path + (query.length ? '?' + query.join('&') : ''), true);
        xhr.setRequestHeader('X-Requested-With', 'XMLHttpRequest');
        xhr.onload = function () {
            var container = document.getElementById('content');
            if (xhr.status === 200 && container) {
                container.innerHTML = xhr.responseText;
                if (window.SSFX && typeof window.SSFX.enhance === 'function') {
                    window.SSFX.enhance(container);
                }
            }
            if (typeof onDone === 'function') {
                onDone(xhr.status);
            }
        };
        xhr.send();
    };

    function initCartBadge() {
        if (typeof window.loadAmountCart !== 'function') {
            window.loadAmountCart = function () {
                var badge = document.getElementById('amountCart');
                if (!badge || !window.XMLHttpRequest) {
                    return;
                }
                var xhr = new XMLHttpRequest();
                xhr.open('GET', CTX + '/loadAllAmountCart', true);
                xhr.onload = function () {
                    if (xhr.status === 200) {
                        var value = (xhr.responseText || '').replace(/\s+/g, '');
                        if (value !== '') {
                            badge.innerHTML = value;
                        }
                    }
                };
                xhr.send();
            };
        }

        var body = document.body;
        var onloadAttr = (body && body.getAttribute('onload')) || '';
        if (onloadAttr.indexOf('loadAmountCart') === -1 && typeof window.loadAmountCart === 'function') {
            window.loadAmountCart();
        }
    }

    function initHeaderState() {
        var header = document.querySelector('.ss-header');
        if (!header || document.querySelector('ss-site-header')) {
            return;
        }

        function update() {
            header.classList.toggle('is-scrolled', window.pageYOffset > 8);
        }

        window.addEventListener('scroll', update, { passive: true });
        update();
    }

    function initMobileNav() {
        var burger = document.getElementById('ssBurger');
        var nav = document.getElementById('ssMobileNav');
        if (!burger || !nav || document.querySelector('ss-site-header')) {
            return;
        }
        var header = nav.closest('.ss-header');

        function setOpen(open) {
            nav.classList.toggle('is-open', open);
            if (header) {
                header.classList.toggle('is-nav-open', open);
            }
            burger.setAttribute('aria-expanded', open ? 'true' : 'false');
            burger.setAttribute('aria-label', open ? 'Đóng menu' : 'Mở menu');
        }

        burger.addEventListener('click', function () {
            setOpen(!nav.classList.contains('is-open'));
        });

        nav.addEventListener('click', function (event) {
            if (event.target.closest('a')) {
                setOpen(false);
            }
        });

        window.addEventListener('resize', function () {
            if (window.innerWidth >= 992) {
                setOpen(false);
            }
        });

        document.addEventListener('keydown', function (event) {
            if (event.key === 'Escape') {
                setOpen(false);
            }
        });

        var backdrop = document.querySelector('.ss-nav-backdrop');
        if (backdrop) {
            backdrop.addEventListener('click', function () {
                setOpen(false);
            });
        }
    }

    function initDropdowns() {
        document.addEventListener('click', function (event) {
            var open = document.querySelectorAll('details.ss-dropdown[open]');
            for (var i = 0; i < open.length; i++) {
                if (!open[i].contains(event.target)) {
                    open[i].removeAttribute('open');
                }
            }
        });

        document.addEventListener('keydown', function (event) {
            if (event.key !== 'Escape') {
                return;
            }
            var open = document.querySelectorAll('details.ss-dropdown[open]');
            for (var i = 0; i < open.length; i++) {
                open[i].removeAttribute('open');
            }
        });
    }

    function initFilterToggle() {
        document.addEventListener('click', function (event) {
            var button = event.target.closest('[data-ss-filter-toggle]');
            if (!button) {
                return;
            }
            var target = document.querySelector(button.getAttribute('data-ss-filter-toggle'));
            if (!target) {
                return;
            }
            var open = target.classList.toggle('is-open');
            button.setAttribute('aria-expanded', open ? 'true' : 'false');
        });
    }

    function initBackToTop() {
        var button = document.getElementById('backToTop');
        if (!button) {
            return;
        }

        function toggle() {
            button.classList.toggle('is-visible', window.pageYOffset > 320);
        }

        window.addEventListener('scroll', toggle, { passive: true });
        toggle();

        button.addEventListener('click', function () {
            window.scrollTo({ top: 0, behavior: 'smooth' });
        });
    }

    onReady(function () {
        initCartBadge();
        initHeaderState();
        initMobileNav();
        initDropdowns();
        initFilterToggle();
        initBackToTop();
    });
})();
