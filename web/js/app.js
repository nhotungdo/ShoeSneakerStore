/* ==========================================================================
   ShoeSneakerStore - app.js
   Hanh vi dung chung cho khung giao dien moi. Khong phu thuoc jQuery de
   khong dung do cac trang con nap jQuery rieng.
   Luu y: KHONG dinh nghia lai loadAmountCart() neu trang da dinh nghia.
   ========================================================================== */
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

    /* ---------- Nap fragment HTML vao #content (loc / tim kiem san pham) ---------- */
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
        xhr.onload = function () {
            var container = document.getElementById('content');
            if (xhr.status === 200 && container) {
                container.innerHTML = xhr.responseText;
            }
            if (typeof onDone === 'function') {
                onDone(xhr.status);
            }
        };
        xhr.send();
    };

    /* ---------- Gio hang: chi them fallback neu trang chua co ---------- */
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

    /* ---------- Menu mobile ---------- */
    function initMobileNav() {
        var burger = document.getElementById('ssBurger');
        var nav = document.getElementById('ssMobileNav');
        if (!burger || !nav) {
            return;
        }

        function setOpen(open) {
            nav.classList.toggle('is-open', open);
            burger.setAttribute('aria-expanded', open ? 'true' : 'false');
        }

        burger.addEventListener('click', function () {
            setOpen(!nav.classList.contains('is-open'));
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
    }

    /* ---------- Dong dropdown khi bam ra ngoai ---------- */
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

    /* ---------- Nut len dau trang ---------- */
    function initBackToTop() {
        var button = document.getElementById('backToTop');
        if (!button) {
            return;
        }

        function toggle() {
            if (window.pageYOffset > 300) {
                button.classList.add('is-visible');
            } else {
                button.classList.remove('is-visible');
            }
        }

        window.addEventListener('scroll', toggle, { passive: true });
        toggle();

        button.addEventListener('click', function () {
            window.scrollTo({ top: 0, behavior: 'smooth' });
        });
    }

    /* ---------- Bo chon so luong ---------- */
    function initQuantity() {
        var boxes = document.querySelectorAll('.ss-qty');
        for (var i = 0; i < boxes.length; i++) {
            (function (box) {
                var input = box.querySelector('input[type="number"]');
                if (!input) {
                    return;
                }
                var buttons = box.querySelectorAll('[data-step]');
                for (var j = 0; j < buttons.length; j++) {
                    buttons[j].addEventListener('click', function () {
                        var step = parseInt(this.getAttribute('data-step'), 10) || 1;
                        var min = input.min === '' ? 1 : parseInt(input.min, 10);
                        var max = input.max === '' ? 999 : parseInt(input.max, 10);
                        var next = (parseInt(input.value, 10) || 0) + step;
                        if (isNaN(min)) { min = 1; }
                        if (isNaN(max)) { max = 999; }
                        input.value = Math.min(max, Math.max(min, next));
                        input.dispatchEvent(new Event('change', { bubbles: true }));
                    });
                }
            })(boxes[i]);
        }
    }

    onReady(function () {
        initCartBadge();
        initMobileNav();
        initDropdowns();
        initBackToTop();
        initQuantity();
    });
})();
