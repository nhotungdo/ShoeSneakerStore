(function () {
    'use strict';

    var root = document.documentElement;
    var motion = window.matchMedia ? window.matchMedia('(prefers-reduced-motion: reduce)') : null;
    var reduced = !!(motion && motion.matches);
    var finePointer = window.matchMedia ? window.matchMedia('(hover: hover) and (pointer: fine)').matches : true;

    if (motion && motion.addEventListener) {
        motion.addEventListener('change', function (event) {
            reduced = event.matches;
        });
    }

    function cssValue(name, fallback) {
        var value = '';
        try {
            value = getComputedStyle(root).getPropertyValue(name).trim();
        } catch (error) {
            value = '';
        }
        return value || fallback;
    }

    function palette() {
        return [
            cssValue('--hot-500', '#ff2e5b'),
            cssValue('--volt-500', '#c8ff2e'),
            cssValue('--cyan-500', '#3ee6ff'),
            cssValue('--violet-500', '#6f5cff')
        ];
    }

    function pickColor(seed) {
        var colors = palette();
        return colors[Math.abs(seed || 0) % colors.length];
    }

    var canvas = null;
    var context = null;
    var particles = [];
    var frameId = 0;

    function ensureCanvas() {
        if (canvas || !document.body) {
            return;
        }
        canvas = document.createElement('canvas');
        canvas.className = 'ss-fx-canvas';
        canvas.setAttribute('aria-hidden', 'true');
        document.body.appendChild(canvas);
        context = canvas.getContext('2d');
        resizeCanvas();
        window.addEventListener('resize', resizeCanvas, { passive: true });
    }

    function resizeCanvas() {
        if (!canvas) {
            return;
        }
        var ratio = Math.min(window.devicePixelRatio || 1, 2);
        canvas.width = Math.floor(window.innerWidth * ratio);
        canvas.height = Math.floor(window.innerHeight * ratio);
        canvas.style.width = window.innerWidth + 'px';
        canvas.style.height = window.innerHeight + 'px';
        if (context) {
            context.setTransform(ratio, 0, 0, ratio, 0, 0);
        }
    }

    function startLoop() {
        if (!frameId) {
            frameId = requestAnimationFrame(tick);
        }
    }

    function tick() {
        if (!context) {
            frameId = 0;
            return;
        }
        context.clearRect(0, 0, window.innerWidth, window.innerHeight);
        for (var i = particles.length - 1; i >= 0; i--) {
            var particle = particles[i];
            particle.x += particle.vx;
            particle.y += particle.vy;
            particle.vx *= 0.965;
            particle.vy = particle.vy * 0.965 + 0.13;
            particle.life -= particle.decay;
            if (particle.life <= 0) {
                particles.splice(i, 1);
                continue;
            }
            context.globalAlpha = Math.max(0, particle.life);
            context.fillStyle = particle.color;
            context.strokeStyle = particle.color;
            if (particle.kind === 'line') {
                context.lineWidth = 2.4;
                context.beginPath();
                context.moveTo(particle.x, particle.y);
                context.lineTo(particle.x - particle.vx * particle.len * 0.14, particle.y - particle.vy * particle.len * 0.14);
                context.stroke();
            } else if (particle.kind === 'ring') {
                context.lineWidth = 2;
                context.beginPath();
                context.arc(particle.x, particle.y, particle.size + (1 - particle.life) * 9, 0, Math.PI * 2);
                context.stroke();
            } else if (particle.kind === 'star') {
                context.save();
                context.translate(particle.x, particle.y);
                context.rotate(particle.life * 4);
                context.fillRect(-particle.size / 2, -particle.size / 6, particle.size, particle.size / 3);
                context.fillRect(-particle.size / 6, -particle.size / 2, particle.size / 3, particle.size);
                context.restore();
            } else {
                context.save();
                context.translate(particle.x, particle.y);
                context.rotate(particle.life * 3);
                context.fillRect(-particle.size / 2, -particle.size / 2, particle.size, particle.size);
                context.restore();
            }
        }
        context.globalAlpha = 1;
        if (particles.length) {
            frameId = requestAnimationFrame(tick);
        } else {
            context.clearRect(0, 0, window.innerWidth, window.innerHeight);
            frameId = 0;
        }
    }

    function burst(x, y, options) {
        if (reduced || !Number.isFinite(x) || !Number.isFinite(y)) {
            return;
        }
        options = options || {};
        var type = options.type || 'spark';
        var colors = options.colors || palette();
        ensureCanvas();

        if (type === 'lines') {
            for (var lineIndex = 0; lineIndex < 8; lineIndex++) {
                var lineAngle = (Math.PI * 2 * lineIndex) / 8 + Math.random() * 0.25;
                particles.push({
                    kind: 'line',
                    x: x,
                    y: y,
                    vx: Math.cos(lineAngle) * (3.8 + Math.random() * 2.2),
                    vy: Math.sin(lineAngle) * (3.8 + Math.random() * 2.2),
                    life: 1,
                    decay: 0.042,
                    color: colors[lineIndex % colors.length],
                    len: 15 + Math.random() * 12
                });
            }
        } else if (type === 'confetti') {
            for (var confettiIndex = 0; confettiIndex < 16; confettiIndex++) {
                var confettiAngle = Math.random() * Math.PI * 2;
                var confettiSpeed = 2.2 + Math.random() * 4.4;
                particles.push({
                    kind: confettiIndex % 3 === 0 ? 'star' : 'dot',
                    x: x,
                    y: y,
                    vx: Math.cos(confettiAngle) * confettiSpeed,
                    vy: Math.sin(confettiAngle) * confettiSpeed - 1.1,
                    life: 1,
                    decay: 0.028 + Math.random() * 0.018,
                    color: colors[confettiIndex % colors.length],
                    size: 3 + Math.random() * 4
                });
            }
        } else {
            for (var dotIndex = 0; dotIndex < 10; dotIndex++) {
                var dotAngle = (Math.PI * 2 * dotIndex) / 10 + Math.random() * 0.5;
                var dotSpeed = 2 + Math.random() * 3.8;
                particles.push({
                    kind: dotIndex % 2 === 0 ? 'ring' : 'dot',
                    x: x,
                    y: y,
                    vx: Math.cos(dotAngle) * dotSpeed,
                    vy: Math.sin(dotAngle) * dotSpeed - 0.85,
                    life: 1,
                    decay: 0.034 + Math.random() * 0.02,
                    color: colors[dotIndex % colors.length],
                    size: 2 + Math.random() * 3
                });
            }
        }
        startLoop();
    }

    function burstAt(element, options) {
        if (!element) {
            return;
        }
        var rect = element.getBoundingClientRect();
        burst(rect.left + rect.width / 2, rect.top + rect.height / 2, options);
    }

    function ripple(element, event) {
        if (reduced || !element || element.closest('sakuga-button')) {
            return;
        }
        var rect = element.getBoundingClientRect();
        var size = Math.max(rect.width, rect.height) * 1.5;
        var span = document.createElement('span');
        span.className = 'ss-fx-ripple';
        var x = event && typeof event.clientX === 'number' ? event.clientX - rect.left : rect.width / 2;
        var y = event && typeof event.clientY === 'number' ? event.clientY - rect.top : rect.height / 2;
        span.style.width = size + 'px';
        span.style.height = size + 'px';
        span.style.left = (x - size / 2) + 'px';
        span.style.top = (y - size / 2) + 'px';
        element.appendChild(span);
        window.setTimeout(function () {
            if (span.parentNode) {
                span.parentNode.removeChild(span);
            }
        }, 650);
    }

    function pulse(element) {
        if (!element || reduced) {
            return;
        }
        element.classList.remove('is-fx-pulse');
        void element.offsetWidth;
        element.classList.add('is-fx-pulse');
    }

    var toastHost = null;

    function ensureToastHost() {
        if (!toastHost) {
            toastHost = document.createElement('div');
            toastHost.className = 'ss-toasts';
            toastHost.setAttribute('aria-live', 'polite');
            toastHost.setAttribute('aria-atomic', 'true');
            document.body.appendChild(toastHost);
        }
        return toastHost;
    }

    function toast(message, options) {
        if (!message || !document.body) {
            return null;
        }
        options = options || {};
        var host = ensureToastHost();
        var node = document.createElement('div');
        node.className = 'ss-toast' + (options.tone === 'error' ? ' ss-toast--error' : '');
        node.textContent = message;
        host.appendChild(node);
        var life = options.duration || 3400;
        window.setTimeout(function () {
            node.classList.add('is-leaving');
            window.setTimeout(function () {
                if (node.parentNode) {
                    node.parentNode.removeChild(node);
                }
            }, 280);
        }, life);
        return node;
    }

    var revealObserver = null;
    var revealSelector = '[data-fx-reveal], .ss-reveal, ss-reveal';

    function setupReveal(element) {
        if (!element || element.nodeType !== 1 || element.getAttribute('data-fx-ready') === '1') {
            return;
        }
        element.setAttribute('data-fx-ready', '1');
        if (!element.classList.contains('ss-reveal')) {
            element.classList.add('ss-reveal');
        }
        if (reduced || !('IntersectionObserver' in window)) {
            element.classList.add('is-visible');
            return;
        }
        if (!element.style.getPropertyValue('--delay')) {
            var delay = element.getAttribute('data-fx-delay');
            if (delay !== null) {
                element.style.setProperty('--delay', delay + 'ms');
            }
        }
        if (!revealObserver) {
            revealObserver = new IntersectionObserver(function (entries) {
                entries.forEach(function (entry) {
                    if (!entry.isIntersecting) {
                        return;
                    }
                    entry.target.classList.add('is-visible');
                    revealObserver.unobserve(entry.target);
                });
            }, { rootMargin: '0px 0px -7% 0px', threshold: 0.06 });
        }
        revealObserver.observe(element);
    }

    function initReveal(node) {
        if (!node || node.nodeType !== 1) {
            return;
        }
        if (node.matches(revealSelector)) {
            setupReveal(node);
        }
        var targets = node.querySelectorAll(revealSelector);
        for (var i = 0; i < targets.length; i++) {
            setupReveal(targets[i]);
        }
    }

    function bindRipple(element) {
        if (!element || element.getAttribute('data-fx-ripple') === '1') {
            return;
        }
        element.setAttribute('data-fx-ripple', '1');
        element.addEventListener('pointerdown', function (event) {
            if (element.hasAttribute('disabled') || element.getAttribute('aria-disabled') === 'true') {
                return;
            }
            ripple(element, event);
        });
    }

    function bindBurst(element) {
        if (!element || element.getAttribute('data-fx-burst-bound') === '1') {
            return;
        }
        element.setAttribute('data-fx-burst-bound', '1');
        element.addEventListener('click', function (event) {
            var options = { type: element.getAttribute('data-fx-burst') || 'spark' };
            if (event.detail === 0) {
                burstAt(element, options);
                return;
            }
            burst(event.clientX, event.clientY, options);
        });
    }

    function bindCardLight(element) {
        if (!element || element.getAttribute('data-fx-card-light') === '1') {
            return;
        }
        element.setAttribute('data-fx-card-light', '1');
        element.addEventListener('pointermove', function (event) {
            var rect = element.getBoundingClientRect();
            element.style.setProperty('--mx', ((event.clientX - rect.left) / rect.width * 100) + '%');
            element.style.setProperty('--my', ((event.clientY - rect.top) / rect.height * 100) + '%');
        });
    }

    function bindTilt(element) {
        if (!element || element.getAttribute('data-fx-tilt') === '1') {
            return;
        }
        element.setAttribute('data-fx-tilt', '1');
        var limit = parseFloat(element.getAttribute('data-tilt-limit')) || 7;
        element.addEventListener('pointermove', function (event) {
            if (reduced) {
                return;
            }
            var rect = element.getBoundingClientRect();
            var px = (event.clientX - rect.left) / rect.width - 0.5;
            var py = (event.clientY - rect.top) / rect.height - 0.5;
            element.style.setProperty('--ry', (px * limit).toFixed(2) + 'deg');
            element.style.setProperty('--rx', (-py * limit).toFixed(2) + 'deg');
        });
        element.addEventListener('pointerleave', function () {
            element.style.setProperty('--ry', '0deg');
            element.style.setProperty('--rx', '0deg');
        });
    }

    function bindMagnetic(element) {
        if (!element || element.getAttribute('data-fx-magnet') === '1') {
            return;
        }
        element.setAttribute('data-fx-magnet', '1');
        var strength = parseFloat(element.getAttribute('data-magnet')) || 10;
        element.addEventListener('pointermove', function (event) {
            if (reduced) {
                return;
            }
            var rect = element.getBoundingClientRect();
            var dx = (event.clientX - rect.left - rect.width / 2) / rect.width;
            var dy = (event.clientY - rect.top - rect.height / 2) / rect.height;
            element.style.transform = 'translate(' + (dx * strength).toFixed(1) + 'px,' + (dy * strength).toFixed(1) + 'px)';
        });
        element.addEventListener('pointerleave', function () {
            element.style.transform = '';
        });
    }

    function initInteractions(node) {
        if (!node || node.nodeType !== 1) {
            return;
        }
        var rippleTargets = node.querySelectorAll('.ss-btn, .ss-icon-btn, .ss-tabs__item, [data-fx-ripple]');
        for (var i = 0; i < rippleTargets.length; i++) {
            bindRipple(rippleTargets[i]);
        }
        if (node.matches('.ss-btn, .ss-icon-btn, .ss-tabs__item, [data-fx-ripple]')) {
            bindRipple(node);
        }

        var burstTargets = node.querySelectorAll('[data-fx-burst], .ss-product-card__cta');
        for (var j = 0; j < burstTargets.length; j++) {
            bindBurst(burstTargets[j]);
        }
        if (node.matches('[data-fx-burst], .ss-product-card__cta')) {
            bindBurst(node);
        }

        var cards = node.querySelectorAll('.ss-product-card');
        for (var k = 0; k < cards.length; k++) {
            bindCardLight(cards[k]);
        }
        if (node.matches('.ss-product-card')) {
            bindCardLight(node);
        }

        var tiltTargets = node.querySelectorAll('[data-ss-tilt], .ss-tilt');
        for (var m = 0; m < tiltTargets.length; m++) {
            bindTilt(tiltTargets[m]);
        }
        if (node.matches('[data-ss-tilt], .ss-tilt')) {
            bindTilt(node);
        }

        var magnetTargets = node.querySelectorAll('[data-magnet]');
        for (var n = 0; n < magnetTargets.length; n++) {
            bindMagnetic(magnetTargets[n]);
        }
        if (node.matches('[data-magnet]')) {
            bindMagnetic(node);
        }
    }

    var spotlight = null;

    function initSpotlight() {
        if (!finePointer || reduced || !document.body || !document.querySelector('.ss-page, .auth-page')) {
            return;
        }
        spotlight = document.createElement('div');
        spotlight.className = 'ss-spotlight';
        spotlight.setAttribute('aria-hidden', 'true');
        document.body.appendChild(spotlight);
        var pending = false;
        var lastX = 0;
        var lastY = 0;
        document.addEventListener('pointermove', function (event) {
            lastX = event.clientX;
            lastY = event.clientY;
            if (pending) {
                return;
            }
            pending = true;
            requestAnimationFrame(function () {
                spotlight.style.setProperty('--spot-x', lastX + 'px');
                spotlight.style.setProperty('--spot-y', lastY + 'px');
                pending = false;
            });
        }, { passive: true });
        document.addEventListener('pointerleave', function () {
            spotlight.style.setProperty('--spot-x', '-999px');
            spotlight.style.setProperty('--spot-y', '-999px');
        });
    }

    var progressBar = null;

    function initProgress() {
        if (!document.querySelector('.ss-page')) {
            return;
        }
        progressBar = document.querySelector('.ss-progress');
        if (!progressBar) {
            progressBar = document.createElement('div');
            progressBar.className = 'ss-progress';
            progressBar.setAttribute('aria-hidden', 'true');
            document.body.appendChild(progressBar);
        }
        var pending = false;
        function update() {
            var max = document.documentElement.scrollHeight - window.innerHeight;
            var value = max > 0 ? Math.min(1, window.pageYOffset / max) : 0;
            progressBar.style.setProperty('--progress', value.toFixed(4));
            pending = false;
        }
        window.addEventListener('scroll', function () {
            if (!pending) {
                pending = true;
                requestAnimationFrame(update);
            }
        }, { passive: true });
        window.addEventListener('resize', update, { passive: true });
        update();
    }

    function scan(node) {
        if (!node || node.nodeType !== 1) {
            return;
        }
        initReveal(node);
        initInteractions(node);
    }

    function enhance(node) {
        scan(node || document.body);
    }

    function init() {
        scan(document.body);
        initSpotlight();
        initProgress();

        if (!('MutationObserver' in window)) {
            return;
        }
        var observer = new MutationObserver(function (records) {
            for (var i = 0; i < records.length; i++) {
                var added = records[i].addedNodes;
                for (var j = 0; j < added.length; j++) {
                    scan(added[j]);
                }
            }
        });
        observer.observe(document.body, { childList: true, subtree: true });
    }

    window.SSFX = {
        burst: burst,
        burstAt: burstAt,
        ripple: ripple,
        pulse: pulse,
        toast: toast,
        reveal: initReveal,
        enhance: enhance,
        reducedMotion: reduced
    };

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', init);
    } else {
        init();
    }
})();
