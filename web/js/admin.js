(function () {
    'use strict';
    if (!document.body.classList.contains('ss-admin')) return;
    var toggle = document.getElementById('adminMenuToggle');
    var sidebar = document.getElementById('sidebarMenu');
    var backdrop = document.querySelector('.admin-nav-backdrop');
    function drawer(open) {
        document.body.classList.toggle('admin-nav-open', open);
        toggle.setAttribute('aria-expanded', String(open));
        toggle.setAttribute('aria-label', open ? 'Đóng menu quản trị' : 'Mở menu quản trị');
        backdrop.hidden = !open;
        if (open) sidebar.querySelector('a').focus();
    }
    if (toggle) {
        toggle.addEventListener('click', function () { drawer(!document.body.classList.contains('admin-nav-open')); });
        backdrop.addEventListener('click', function () { drawer(false); toggle.focus(); });
        window.addEventListener('resize', function () { if (window.innerWidth >= 992) drawer(false); });
    }
    var path = decodeURIComponent(location.pathname.split('/').pop());
    document.querySelectorAll('.admin-nav a[data-pages]').forEach(function (link) {
        if (link.getAttribute('data-pages').split(' ').indexOf(path) !== -1) {
            link.classList.add('is-active');
            link.setAttribute('aria-current', 'page');
        }
    });
    var pageHeading = document.querySelector('.admin-topbar__heading > div > strong');
    if (pageHeading) document.title = pageHeading.textContent.trim() + ' | Shoes Sneaker';
    document.querySelectorAll('form .form-group').forEach(function (group, index) {
        var label = group.querySelector('label');
        var input = group.querySelector('input:not([type="hidden"]), select, textarea');
        if (label && input && !label.htmlFor) {
            if (!input.id) input.id = 'admin-field-' + index;
            label.htmlFor = input.id;
        }
    });
    document.querySelectorAll('.modal button[data-dismiss="modal"]').forEach(function (button) {
        button.removeAttribute('aria-hidden');
        if (!button.getAttribute('aria-label')) button.setAttribute('aria-label', 'Đóng biểu mẫu');
    });

    // Modal behavior is independent of the legacy Bootstrap/MDB versions on these pages.
    var activeModal = null;
    var previousFocus = null;
    function closeModal() {
        if (!activeModal) return;
        activeModal.classList.remove('show');
        activeModal.style.display = 'none';
        activeModal.setAttribute('aria-hidden', 'true');
        activeModal.removeAttribute('aria-modal');
        var shade = document.querySelector('.admin-modal-backdrop');
        if (shade) shade.remove();
        document.body.classList.remove('modal-open');
        activeModal = null;
        if (previousFocus) previousFocus.focus();
    }
    function openModal(id) {
        var modal = document.getElementById(id.replace(/^#/, ''));
        if (!modal) return;
        if (activeModal) closeModal();
        previousFocus = document.activeElement;
        activeModal = modal;
        var shade = document.createElement('div');
        shade.className = 'admin-modal-backdrop';
        document.body.appendChild(shade);
        modal.style.display = 'block';
        modal.classList.add('show');
        modal.setAttribute('role', 'dialog');
        modal.setAttribute('aria-hidden', 'false');
        modal.setAttribute('aria-modal', 'true');
        var heading = modal.querySelector('.modal-title');
        if (heading) {
            if (!heading.id) heading.id = id.replace(/^#/, '') + '-title';
            modal.setAttribute('aria-labelledby', heading.id);
        }
        document.body.classList.add('modal-open');
        var input = modal.querySelector('input:not([type="hidden"]), select, textarea, button');
        if (input) input.focus();
    }
    window.AdminUI = {openModal: openModal, closeModal: closeModal};
    document.addEventListener('click', function (event) {
        var trigger = event.target.closest('[data-toggle="modal"]');
        var dismiss = event.target.closest('[data-dismiss="modal"]');
        var shade = event.target.closest('.admin-modal-backdrop');
        if (trigger) {
            event.preventDefault();
            event.stopImmediatePropagation();
            openModal(trigger.getAttribute('data-target') || trigger.getAttribute('href'));
        } else if (activeModal && (dismiss || shade || event.target === activeModal)) {
            event.preventDefault();
            event.stopImmediatePropagation();
            closeModal();
        }
        var menu = document.querySelector('.admin-user-menu[open]');
        if (menu && !menu.contains(event.target)) menu.open = false;
    }, true);
    document.addEventListener('keydown', function (event) {
        if (event.key === 'Escape') {
            if (activeModal) closeModal();
            else if (toggle && document.body.classList.contains('admin-nav-open')) { drawer(false); toggle.focus(); }
        }
        var focusRoot = activeModal || (document.body.classList.contains('admin-nav-open') ? sidebar : null);
        if (event.key === 'Tab' && focusRoot) {
            var focusable = Array.from(focusRoot.querySelectorAll('a[href],button,input,select,textarea,[tabindex="0"]')).filter(function (el) { return !el.disabled && el.offsetParent !== null; });
            var first = focusable[0], last = focusable[focusable.length - 1];
            if (event.shiftKey && document.activeElement === first) { event.preventDefault(); last.focus(); }
            else if (!event.shiftKey && document.activeElement === last) { event.preventDefault(); first.focus(); }
        }
    });

    function normalize(value) { return value.normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/đ/g, 'd').replace(/Đ/g, 'D').toLowerCase(); }
    document.querySelectorAll('main .table-responsive').forEach(function (wrapper, index) {
        var table = wrapper.querySelector('table');
        if (!table || !table.tBodies.length) return;
        var toolbar = document.createElement('div');
        toolbar.className = 'admin-table-toolbar';
        toolbar.innerHTML = '<label class="admin-table-search"><i class="fas fa-search" aria-hidden="true"></i><input type="search" placeholder="Tìm trong trang này..." aria-label="Tìm trong bảng dữ liệu ' + (index + 1) + '"></label><span class="admin-table-count" aria-live="polite"></span>';
        wrapper.parentNode.insertBefore(toolbar, wrapper);
        var input = toolbar.querySelector('input');
        var count = toolbar.querySelector('.admin-table-count');
        var tbody = table.tBodies[0];
        var empty = document.createElement('tr');
        empty.className = 'admin-empty';
        var cell = document.createElement('td');
        cell.colSpan = table.tHead ? table.tHead.rows[0].cells.length : 10;
        cell.textContent = 'Chưa có dữ liệu để hiển thị.';
        empty.appendChild(cell);
        tbody.appendChild(empty);
        function filter() {
            var query = normalize(input.value.trim());
            var rows = Array.from(tbody.rows).filter(function (row) { return row !== empty; });
            var visible = 0;
            rows.forEach(function (row) {
                var match = !query || normalize(row.textContent).indexOf(query) !== -1;
                row.hidden = !match;
                if (match) visible++;
            });
            var message = query ? 'Không tìm thấy kết quả phù hợp.' : 'Chưa có dữ liệu để hiển thị.';
            if (cell.textContent !== message) cell.textContent = message;
            empty.hidden = visible > 0;
            count.textContent = visible + ' / ' + rows.length + ' dòng trên trang này';
            if (!tbody.contains(empty)) tbody.appendChild(empty);
        }
        input.addEventListener('input', filter);
        filter();
        new MutationObserver(filter).observe(tbody, {childList: true});
    });
    document.querySelectorAll('.ss-admin .table img').forEach(function (img) {
        img.addEventListener('error', function () {
            if (img.dataset.fallback) return;
            img.dataset.fallback = 'true';
            var stylesheet = document.querySelector('link[href$="/css/admin.css"]');
            img.src = stylesheet.href.replace(/css\/admin\.css$/, 'images/placeholder.svg');
        });
        if (img.complete && img.naturalWidth === 0) img.dispatchEvent(new Event('error'));
    });
})();
