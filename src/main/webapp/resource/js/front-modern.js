(function () {
    var toggle = document.getElementById('navToggle');
    var nav = document.getElementById('siteNav');
    if (toggle && nav) {
        toggle.addEventListener('click', function () {
            nav.classList.toggle('open');
        });
        nav.querySelectorAll('a').forEach(function (link) {
            link.addEventListener('click', function () {
                nav.classList.remove('open');
            });
        });
    }

    var current = window.location.pathname;
    document.querySelectorAll('.site-nav a').forEach(function (a) {
        var href = a.getAttribute('href');
        if (!href) return;
        if (current.indexOf(href.replace(/^\//, '')) >= 0 && href.length > 1) {
            a.classList.add('active');
        } else if ((current === '' || current.endsWith('/') || current.endsWith('/index')) && (href.indexOf('index') >= 0 || href === '/')) {
            a.classList.add('active');
        }
    });
})();
