(function () {
    'use strict';

    function fx() {
        return window.SSFX || null;
    }

    function escapeHtml(value) {
        return String(value == null ? '' : value)
            .replace(/&/g, '&amp;')
            .replace(/</g, '&lt;')
            .replace(/>/g, '&gt;')
            .replace(/"/g, '&quot;')
            .replace(/'/g, '&#39;');
    }

    function define(tag, constructor) {
        if (!customElements.get(tag)) {
            customElements.define(tag, constructor);
        }
    }

    var CARD_PROPS = ['href', 'name', 'meta', 'price', 'old-price', 'image', 'placeholder', 'badge', 'badge-tone', 'cta', 'quick'];

    class SSProductCard extends HTMLElement {
        static get observedAttributes() {
            return CARD_PROPS;
        }

        connectedCallback() {
            this.render();
        }

        attributeChangedCallback(name, oldValue, newValue) {
            if (oldValue !== newValue && this.isConnected) {
                this.render();
            }
        }

        render() {
            var href = this.getAttribute('href') || '#';
            var name = this.getAttribute('name') || '';
            var meta = this.getAttribute('meta') || '';
            var price = this.getAttribute('price') || '';
            var oldPrice = this.getAttribute('old-price') || '';
            var image = this.getAttribute('image') || '';
            var placeholder = this.getAttribute('placeholder') || '';
            var badge = this.getAttribute('badge') || '';
            var badgeTone = this.getAttribute('badge-tone') || '';
            var cta = this.getAttribute('cta') || 'Xem chi tiết';
            var quick = this.getAttribute('quick') || 'Xem';

            var badgeClass = 'ss-product-card__badge';
            if (badgeTone) {
                badgeClass += ' ss-product-card__badge--' + badgeTone.replace(/[^a-z-]/gi, '');
            }

            var oldPriceHtml = oldPrice ? '<span class="ss-price__old">' + escapeHtml(oldPrice) + '</span>' : '';

            this.innerHTML =
                '<article class="ss-product-card">' +
                    '<div class="ss-product-card__media">' +
                        '<a href="' + escapeHtml(href) + '" tabindex="-1" aria-hidden="true">' +
                            '<img src="' + escapeHtml(image) + '" alt="' + escapeHtml(name) + '" loading="lazy" decoding="async">' +
                        '</a>' +
                        (badge ? '<div class="ss-product-card__badges"><span class="' + badgeClass + '">' + escapeHtml(badge) + '</span></div>' : '') +
                        '<a class="ss-product-card__quick" href="' + escapeHtml(href) + '">' +
                            '<i class="fa fa-eye" aria-hidden="true"></i> ' + escapeHtml(quick) +
                        '</a>' +
                    '</div>' +
                    '<div class="ss-product-card__body">' +
                        (meta ? '<p class="ss-product-card__meta">' + escapeHtml(meta) + '</p>' : '') +
                        '<h3 class="ss-product-card__title"><a href="' + escapeHtml(href) + '">' + escapeHtml(name) + '</a></h3>' +
                        '<div class="ss-product-card__foot">' +
                            '<p class="ss-price">' +
                                '<span class="ss-price__now">' + escapeHtml(price) + '</span>' +
                                oldPriceHtml +
                            '</p>' +
                            '<a class="ss-product-card__cta" href="' + escapeHtml(href) + '" aria-label="' + escapeHtml(cta) + '" data-fx-burst="spark">' +
                                '<i class="fa fa-arrow-right" aria-hidden="true"></i>' +
                            '</a>' +
                        '</div>' +
                    '</div>' +
                '</article>';

            var img = this.querySelector('img');
            var previewLink = this.querySelector('.ss-product-card__quick');
            if (typeof HTMLDialogElement !== 'undefined' && HTMLDialogElement.prototype.showModal) {
                previewLink.setAttribute('aria-haspopup', 'dialog');
                previewLink.setAttribute('aria-label', quick + ' — ' + name);
                previewLink.addEventListener('click', function (event) {
                    if (event.ctrlKey || event.metaKey || event.shiftKey || event.altKey) {
                        return;
                    }
                    event.preventDefault();
                    var preview = document.querySelector('ss-product-preview');
                    if (!preview) {
                        preview = document.createElement('ss-product-preview');
                        document.body.appendChild(preview);
                    }
                    preview.open({
                        href: href, name: name, meta: meta, price: price, oldPrice: oldPrice,
                        image: image, placeholder: placeholder, cta: cta
                    }, previewLink);
                });
            }
            if (img && placeholder) {
                img.addEventListener('error', function () {
                    if (img.getAttribute('src') !== placeholder) {
                        img.setAttribute('src', placeholder);
                    }
                });
            }

            var card = this.querySelector('.ss-product-card');
            if (card && !card.hasAttribute('data-ss-tilt')) {
                card.setAttribute('data-ss-tilt', '');
                card.setAttribute('data-tilt-limit', '5');
            }

            var api = fx();
            if (api) {
                api.enhance(this);
            }
        }
    }

    class SSProductPreview extends HTMLElement {
        connectedCallback() {
            if (this.firstElementChild) {
                return;
            }
            this.innerHTML =
                '<dialog class="ss-preview" aria-labelledby="ss-preview-title">' +
                    '<div class="ss-preview__layout">' +
                        '<button class="ss-modal__close ss-preview__close" type="button" autofocus aria-label="Đóng">&times;</button>' +
                        '<div class="ss-preview__media"><img alt=""></div>' +
                        '<div class="ss-preview__body">' +
                            '<p class="ss-product-card__meta"></p>' +
                            '<h2 id="ss-preview-title"></h2>' +
                            '<p class="ss-price"><span class="ss-price__now"></span><s class="ss-price__old"></s></p>' +
                            '<a class="ss-btn ss-btn--primary"></a>' +
                        '</div>' +
                    '</div>' +
                '</dialog>';
            var dialog = this.firstElementChild;
            this.querySelector('button').addEventListener('click', function () {
                dialog.close();
            });
            dialog.addEventListener('click', function (event) {
                if (event.target === dialog) {
                    dialog.close();
                }
            });
            dialog.addEventListener('close', () => {
                if (this.opener && this.opener.isConnected) {
                    this.opener.focus({ preventScroll: true });
                }
            });
        }

        open(product, opener) {
            this.opener = opener;
            var image = this.querySelector('img');
            image.onerror = function () {
                if (product.placeholder && image.getAttribute('src') !== product.placeholder) {
                    image.src = product.placeholder;
                }
            };
            image.alt = product.name;
            if (product.image || product.placeholder) {
                image.src = product.image || product.placeholder;
            } else {
                image.removeAttribute('src');
            }
            var meta = this.querySelector('.ss-product-card__meta');
            meta.textContent = product.meta;
            meta.hidden = !product.meta;
            this.querySelector('h2').textContent = product.name;
            this.querySelector('.ss-price__now').textContent = product.price;
            var oldPrice = this.querySelector('.ss-price__old');
            oldPrice.textContent = product.oldPrice;
            oldPrice.hidden = !product.oldPrice;
            var details = this.querySelector('a');
            details.href = product.href;
            details.textContent = product.cta;
            this.firstElementChild.showModal();
            var api = fx();
            if (api) {
                api.enhance(this);
            }
        }
    }

    define('ss-product-preview', SSProductPreview);

    class SSTabs extends HTMLElement {
        connectedCallback() {
            var self = this;
            requestAnimationFrame(function () {
                self.init();
            });
        }

        init() {
            if (this._inited) {
                return;
            }
            this._inited = true;
            this.buttons = Array.prototype.slice.call(this.querySelectorAll('.ss-tabs__item, [data-ss-tab]'));
            this.panels = Array.prototype.slice.call(this.querySelectorAll('.ss-tab-panel'));
            if (!this.buttons.length) {
                return;
            }

            var self = this;
            this.buttons.forEach(function (button, index) {
                button.setAttribute('role', 'tab');
                if (!button.id) {
                    button.id = 'ss-tab-' + index;
                }
                var key = button.getAttribute('data-ss-tab') || button.getAttribute('aria-controls') || button.id;
                button.setAttribute('data-ss-tab', key);
                button.addEventListener('click', function (event) {
                    self.activate(key, true, event);
                });
                button.addEventListener('keydown', function (event) {
                    if (event.key !== 'ArrowRight' && event.key !== 'ArrowLeft') {
                        return;
                    }
                    event.preventDefault();
                    var step = event.key === 'ArrowRight' ? 1 : -1;
                    var next = (index + step + self.buttons.length) % self.buttons.length;
                    self.buttons[next].focus();
                    self.activate(self.buttons[next].getAttribute('data-ss-tab'), true);
                });
            });

            this.panels.forEach(function (panel) {
                panel.setAttribute('role', 'tabpanel');
            });

            var active = this.buttons.filter(function (button) {
                return button.classList.contains('is-active');
            })[0] || this.buttons[0];
            this.activate(active.getAttribute('data-ss-tab'), false);
        }

        activate(key, animate, event) {
            if (!key) {
                return;
            }
            this.buttons.forEach(function (button) {
                var active = button.getAttribute('data-ss-tab') === key;
                button.classList.toggle('is-active', active);
                button.setAttribute('aria-selected', active ? 'true' : 'false');
                button.setAttribute('tabindex', active ? '0' : '-1');
            });
            this.panels.forEach(function (panel) {
                var active = panel.id === key;
                panel.classList.toggle('is-active', active);
                panel.hidden = !active;
            });
            if (animate) {
                var api = fx();
                if (api) {
                    api.pulse(this);
                    if (event && event.currentTarget) {
                        api.burstAt(event.currentTarget, { type: 'spark' });
                    }
                }
            }
            this.dispatchEvent(new CustomEvent('ss:tab', {
                bubbles: true,
                detail: { key: key }
            }));
        }
    }

    class SSQty extends HTMLElement {
        connectedCallback() {
            if (this._inited) {
                return;
            }
            this._inited = true;
            this.input = this.querySelector('input[type="number"]');
            if (!this.input) {
                return;
            }
            var self = this;
            var buttons = this.querySelectorAll('[data-step]');
            for (var i = 0; i < buttons.length; i++) {
                buttons[i].setAttribute('type', 'button');
                buttons[i].addEventListener('click', function (event) {
                    var step = parseInt(this.getAttribute('data-step'), 10) || 1;
                    self.step(step, event);
                });
            }
        }

        step(step, event) {
            var input = this.input;
            var min = input.min === '' ? 1 : parseInt(input.min, 10);
            var max = input.max === '' ? 999 : parseInt(input.max, 10);
            if (isNaN(min)) {
                min = 1;
            }
            if (isNaN(max)) {
                max = 999;
            }
            var current = parseInt(input.value, 10);
            if (isNaN(current)) {
                current = min;
            }
            input.value = Math.min(max, Math.max(min, current + step));
            input.dispatchEvent(new Event('input', { bubbles: true }));
            input.dispatchEvent(new Event('change', { bubbles: true }));
            this.classList.remove('is-bump');
            void this.offsetWidth;
            this.classList.add('is-bump');
            window.setTimeout(function () {
                this.classList.remove('is-bump');
            }.bind(this), 280);
            var api = fx();
            if (api) {
                api.pulse(this);
                if (event && event.currentTarget) {
                    api.burstAt(event.currentTarget, { type: 'spark' });
                }
            }
        }
    }

    class SSGallery extends HTMLElement {
        connectedCallback() {
            if (this._inited) {
                return;
            }
            this._inited = true;
            this.main = this.querySelector('[data-ss-gallery-main]');
            this.thumbs = Array.prototype.slice.call(this.querySelectorAll('[data-ss-gallery-thumb]'));
            if (!this.main || !this.thumbs.length) {
                return;
            }
            var self = this;
            this.thumbs.forEach(function (thumb) {
                thumb.addEventListener('click', function (event) {
                    self.select(thumb, event, true);
                });
            });
        }

        select(thumb, event, animate) {
            var src = thumb.getAttribute('data-src') || thumb.getAttribute('src');
            var alt = thumb.getAttribute('data-alt') || this.main.getAttribute('alt') || '';
            if (src) {
                this.main.setAttribute('src', src);
            }
            this.main.setAttribute('alt', alt);
            this.thumbs.forEach(function (item) {
                item.classList.toggle('is-active', item === thumb);
                item.setAttribute('aria-current', item === thumb ? 'true' : 'false');
            });
            if (animate) {
                var api = fx();
                if (api) {
                    api.pulse(this.main);
                    if (event && event.currentTarget) {
                        api.burstAt(event.currentTarget, { type: 'spark' });
                    }
                }
            }
            this.dispatchEvent(new CustomEvent('ss:gallery', {
                bubbles: true,
                detail: { src: src }
            }));
        }
    }

    class SSModal extends HTMLElement {
        connectedCallback() {
            if (this._inited) {
                return;
            }
            this._inited = true;
            this.classList.add('ss-modal');
            this.setAttribute('role', 'dialog');
            this.setAttribute('aria-modal', 'true');

            var self = this;
            this.addEventListener('click', function (event) {
                if (event.target === self || event.target.hasAttribute('data-ss-close')) {
                    self.close();
                }
            });

            this._onKey = function (event) {
                if (!self.classList.contains('is-open')) {
                    return;
                }
                if (event.key === 'Escape') {
                    self.close();
                    return;
                }
                if (event.key !== 'Tab') {
                    return;
                }
                var focusable = self.querySelectorAll('a[href], button:not([disabled]), input:not([disabled]), select:not([disabled]), textarea:not([disabled]), [tabindex]:not([tabindex="-1"])');
                if (!focusable.length) {
                    return;
                }
                var first = focusable[0];
                var last = focusable[focusable.length - 1];
                if (event.shiftKey && document.activeElement === first) {
                    event.preventDefault();
                    last.focus();
                } else if (!event.shiftKey && document.activeElement === last) {
                    event.preventDefault();
                    first.focus();
                }
            };
            document.addEventListener('keydown', this._onKey);

            var openers = document.querySelectorAll('[data-ss-modal="#' + this.id + '"]');
            for (var i = 0; i < openers.length; i++) {
                openers[i].addEventListener('click', function (event) {
                    event.preventDefault();
                    self.open();
                });
            }
        }

        disconnectedCallback() {
            if (this._onKey) {
                document.removeEventListener('keydown', this._onKey);
            }
        }

        open() {
            this.classList.add('is-open');
            document.body.classList.add('ss-modal-open');
            this._lastFocus = document.activeElement;
            var target = this.querySelector('[autofocus], button, a[href], input, select, textarea');
            if (target) {
                window.setTimeout(function () {
                    target.focus();
                }, 80);
            }
        }

        close() {
            this.classList.remove('is-open');
            document.body.classList.remove('ss-modal-open');
            if (this._lastFocus && this._lastFocus.focus) {
                this._lastFocus.focus();
            }
            this.dispatchEvent(new CustomEvent('ss:modal-close', { bubbles: true }));
        }
    }

    class SSMarquee extends HTMLElement {
        connectedCallback() {
            if (this._inited) {
                return;
            }
            this._inited = true;
            if (this.querySelector('.ss-marquee')) {
                return;
            }
            var group = document.createElement('div');
            group.className = 'ss-marquee__group';
            while (this.firstChild) {
                group.appendChild(this.firstChild);
            }
            group.setAttribute('aria-hidden', 'false');
            var clone = group.cloneNode(true);
            clone.setAttribute('aria-hidden', 'true');
            var track = document.createElement('div');
            track.className = 'ss-marquee__track';
            track.appendChild(group);
            track.appendChild(clone);
            var viewport = document.createElement('div');
            viewport.className = 'ss-marquee';
            viewport.appendChild(track);
            this.appendChild(viewport);
            var duration = this.getAttribute('duration');
            if (duration) {
                track.style.animationDuration = duration;
            }
        }
    }

    class SSCount extends HTMLElement {
        connectedCallback() {
            if (this._started) {
                return;
            }
            this._started = true;
            var api = fx();
            if (api && api.reducedMotion) {
                this.renderValue(this.number());
                return;
            }
            var self = this;
            if (!('IntersectionObserver' in window)) {
                this.animate();
                return;
            }
            this._observer = new IntersectionObserver(function (entries) {
                if (!entries[0].isIntersecting) {
                    return;
                }
                self._observer.disconnect();
                self.animate();
            }, { threshold: 0.4 });
            this._observer.observe(this);
        }

        number() {
            return parseFloat(this.getAttribute('to') || this.getAttribute('value') || this.textContent || '0') || 0;
        }

        format(value) {
            var decimals = parseInt(this.getAttribute('decimals') || '0', 10) || 0;
            var prefix = this.getAttribute('prefix') || '';
            var suffix = this.getAttribute('suffix') || '';
            var formatted = value.toLocaleString('vi-VN', {
                minimumFractionDigits: decimals,
                maximumFractionDigits: decimals
            });
            return prefix + formatted + suffix;
        }

        renderValue(value) {
            this.textContent = this.format(value);
        }

        animate() {
            var self = this;
            var to = this.number();
            var from = parseFloat(this.getAttribute('from') || '0') || 0;
            var duration = parseInt(this.getAttribute('duration') || '1200', 10) || 1200;
            var startTime = 0;
            function frame(now) {
                if (!startTime) {
                    startTime = now;
                }
                var progress = Math.min(1, (now - startTime) / duration);
                var eased = 1 - Math.pow(1 - progress, 3);
                self.renderValue(from + (to - from) * eased);
                if (progress < 1) {
                    requestAnimationFrame(frame);
                } else {
                    self.renderValue(to);
                }
            }
            requestAnimationFrame(frame);
        }
    }

    class SSPetals extends HTMLElement {
        connectedCallback() {
            if (this._inited) {
                return;
            }
            this._inited = true;
            var api = fx();
            if (api && api.reducedMotion) {
                return;
            }
            var count = Math.min(28, parseInt(this.getAttribute('count') || '12', 10) || 12);
            var tones = ['', ' ss-petal--volt', ' ss-petal--cyan', ' ss-petal--paper'];
            var fragment = document.createDocumentFragment();
            for (var i = 0; i < count; i++) {
                var petal = document.createElement('span');
                petal.className = 'ss-petal' + tones[i % tones.length];
                petal.style.setProperty('--x', (Math.random() * 100).toFixed(2) + '%');
                petal.style.setProperty('--size', (7 + Math.random() * 9).toFixed(1) + 'px');
                petal.style.setProperty('--duration', (7 + Math.random() * 8).toFixed(2) + 's');
                petal.style.setProperty('--delay', (-Math.random() * 12).toFixed(2) + 's');
                petal.style.setProperty('--opacity', (0.25 + Math.random() * 0.5).toFixed(2));
                fragment.appendChild(petal);
            }
            this.appendChild(fragment);
            this.setAttribute('aria-hidden', 'true');
        }
    }

    class SSReveal extends HTMLElement {
        connectedCallback() {
            var api = fx();
            if (api) {
                api.reveal(this);
            } else {
                this.classList.add('ss-reveal', 'is-visible');
            }
        }
    }

    class SSSiteHeader extends HTMLElement {
        connectedCallback() {
            if (this._inited) {
                return;
            }
            this._inited = true;
            var header = this.querySelector('.ss-header') || document.querySelector('.ss-header');
            if (!header) {
                return;
            }
            this.header = header;
            var burger = document.getElementById('ssBurger');
            var nav = document.getElementById('ssMobileNav');
            var backdrop = document.createElement('button');
            backdrop.className = 'ss-nav-backdrop';
            backdrop.type = 'button';
            backdrop.setAttribute('aria-label', 'Đóng menu');
            backdrop.addEventListener('click', closeNav);
            header.appendChild(backdrop);

            function openNav() {
                header.classList.add('is-nav-open');
                document.body.classList.add('ss-nav-open');
                if (burger) {
                    burger.setAttribute('aria-expanded', 'true');
                }
            }

            function closeNav() {
                header.classList.remove('is-nav-open');
                document.body.classList.remove('ss-nav-open');
                if (burger) {
                    burger.setAttribute('aria-expanded', 'false');
                }
            }

            if (burger && nav) {
                burger.addEventListener('click', function () {
                    if (header.classList.contains('is-nav-open')) {
                        closeNav();
                    } else {
                        openNav();
                    }
                });
            }

            document.addEventListener('keydown', function (event) {
                if (event.key === 'Escape') {
                    closeNav();
                }
            });

            window.addEventListener('resize', function () {
                if (window.innerWidth >= 992) {
                    closeNav();
                }
            }, { passive: true });

            var onScroll = function () {
                header.classList.toggle('is-scrolled', window.pageYOffset > 12);
            };
            window.addEventListener('scroll', onScroll, { passive: true });
            onScroll();

            var here = window.location.pathname;
            var links = header.querySelectorAll('.ss-nav__link');
            for (var i = 0; i < links.length; i++) {
                var href = links[i].getAttribute('href') || '';
                if (href && (here === href || (href !== '/' && here.indexOf(href) === 0))) {
                    links[i].classList.add('is-active');
                    links[i].setAttribute('aria-current', 'page');
                }
            }

            var badge = document.getElementById('amountCart');
            if (badge && 'MutationObserver' in window) {
                new MutationObserver(function () {
                    badge.classList.remove('is-bump');
                    void badge.offsetWidth;
                    badge.classList.add('is-bump');
                }).observe(badge, { childList: true, characterData: true, subtree: true });
            }
        }
    }

    class SSSearchBar extends HTMLElement {
        connectedCallback() {
            if (this._inited) {
                return;
            }
            this._inited = true;
            var form = this.tagName === 'FORM' ? this : this.querySelector('form');
            var root = form || this;
            var input = root.querySelector('input[type="text"], input[type="search"]');
            if (!input) {
                return;
            }
            var clear = document.createElement('button');
            clear.type = 'button';
            clear.className = 'ss-search__clear';
            clear.setAttribute('aria-label', 'Xóa từ khóa');
            clear.innerHTML = '<i class="fa fa-times" aria-hidden="true"></i>';
            clear.hidden = true;
            root.appendChild(clear);

            function update() {
                clear.hidden = !input.value;
            }

            input.addEventListener('input', update);
            clear.addEventListener('click', function () {
                input.value = '';
                update();
                input.focus();
                input.dispatchEvent(new Event('input', { bubbles: true }));
            });
            root.addEventListener('focusin', function () {
                root.classList.add('is-focused');
            });
            root.addEventListener('focusout', function () {
                root.classList.remove('is-focused');
            });
            update();

            document.addEventListener('keydown', function (event) {
                if (event.key !== '/' || event.target.matches('input, textarea, select')) {
                    return;
                }
                event.preventDefault();
                input.focus();
            });
        }
    }

    class SSStage extends HTMLElement {
        connectedCallback() {
            if (this._inited) {
                return;
            }
            this._inited = true;
            var frame = this.querySelector('.ss-hero__media, .ss-stage__frame') || this;
            frame.setAttribute('data-ss-tilt', '');
            if (!frame.getAttribute('data-tilt-limit')) {
                frame.setAttribute('data-tilt-limit', '8');
            }
            if (!frame.querySelector('.ss-stage__shine')) {
                var shine = document.createElement('span');
                shine.className = 'ss-stage__shine';
                shine.setAttribute('aria-hidden', 'true');
                frame.appendChild(shine);
            }
            frame.addEventListener('click', function (event) {
                if (event.target.closest('a, button')) {
                    return;
                }
                var api = fx();
                if (api) {
                    api.burst(event.clientX, event.clientY, { type: 'lines' });
                }
            });
            var api = fx();
            if (api) {
                api.enhance(this);
            }
        }
    }

    class SSSizePick extends HTMLElement {
        connectedCallback() {
            if (this._inited) {
                return;
            }
            this._inited = true;
            this.addEventListener('change', function (event) {
                var label = event.target.closest('label');
                if (!label) {
                    return;
                }
                label.classList.remove('is-pop');
                void label.offsetWidth;
                label.classList.add('is-pop');
                var api = fx();
                if (api) {
                    api.burstAt(label, { type: 'spark' });
                    api.pulse(label);
                }
            });
        }
    }

    class SSCartQty extends HTMLElement {
        connectedCallback() {
            if (this._inited) {
                return;
            }
            this._inited = true;
            var host = this;
            this.addEventListener('click', function (event) {
                var button = event.target.closest('button');
                if (!button || button.disabled || !host.contains(button)) {
                    return;
                }
                var value = this.querySelector('.ss-cart-qty__value');
                if (value) {
                    value.classList.remove('is-bump');
                    void value.offsetWidth;
                    value.classList.add('is-bump');
                }
                var api = fx();
                if (api) {
                    api.burstAt(button, { type: 'spark' });
                }
            });
        }
    }

    class SSSpark extends HTMLElement {
        connectedCallback() {
            if (this._inited) {
                return;
            }
            this._inited = true;
            var self = this;
            this.addEventListener('click', function (event) {
                var target = event.target.closest('a, button, label');
                if (!target || !self.contains(target)) {
                    return;
                }
                var api = fx();
                if (api) {
                    api.burstAt(target, { type: self.getAttribute('burst') || 'spark' });
                }
            });
        }
    }

    class SSNewsletter extends HTMLElement {
        connectedCallback() {
            if (this._inited) {
                return;
            }
            this._inited = true;
            var form = this.querySelector('form');
            if (!form) {
                return;
            }
            form.addEventListener('submit', function (event) {
                event.preventDefault();
                var email = form.querySelector('input[type="email"]');
                if (email && !email.checkValidity()) {
                    email.reportValidity();
                    return;
                }
                var api = fx();
                if (api) {
                    api.toast('Cảm ơn bạn! Ưu đãi mới sẽ được gửi tới email của bạn.');
                    api.burstAt(form, { type: 'confetti' });
                }
                form.reset();
            });
        }
    }

    define('ss-product-card', SSProductCard);
    define('ss-tabs', SSTabs);
    define('ss-qty', SSQty);
    define('ss-gallery', SSGallery);
    define('ss-modal', SSModal);
    define('ss-marquee', SSMarquee);
    define('ss-count', SSCount);
    define('ss-petals', SSPetals);
    define('ss-reveal', SSReveal);
    define('ss-site-header', SSSiteHeader);
    define('ss-search-bar', SSSearchBar);
    define('ss-stage', SSStage);
    define('ss-size-pick', SSSizePick);
    define('ss-cart-qty', SSCartQty);
    define('ss-spark', SSSpark);
    define('ss-newsletter', SSNewsletter);
})();
