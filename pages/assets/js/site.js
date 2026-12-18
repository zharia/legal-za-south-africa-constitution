(() => {
  document.documentElement.classList.add('js-enabled');
  document.documentElement.dataset.siteJsReady = 'true';

  const trigger = document.querySelector('.menu-trigger');
  const menu = document.getElementById('site-menu');
  const backdrop = document.getElementById('menu-backdrop');
  const closeButton = menu?.querySelector('.menu-close');
  const menuSearch = document.getElementById('menu-search');
  const chapterRoot = document.getElementById('menu-chapters');
  const menuCount = document.getElementById('menu-count');
  let menuItems = [];
  let menuOpen = false;

  const escapeHtml = value => String(value).replace(/[&<>"']/g, char => ({
    '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;'
  }[char]));
  const normalise = value => String(value).toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '');

  function closeMenu(restoreFocus = false) {
    if (!menu || !trigger || !menuOpen) return;
    menuOpen = false;
    menu.hidden = true;
    backdrop.hidden = true;
    trigger.setAttribute('aria-expanded', 'false');
    trigger.setAttribute('aria-label', 'Open the main menu');
    document.body.classList.remove('menu-open');
    if (restoreFocus) trigger.focus();
  }

  function openMenu() {
    if (!menu || !trigger || menuOpen) return;
    menuOpen = true;
    menu.hidden = false;
    backdrop.hidden = false;
    trigger.setAttribute('aria-expanded', 'true');
    trigger.setAttribute('aria-label', 'Close the main menu');
    document.body.classList.add('menu-open');
    window.requestAnimationFrame(() => menuSearch?.focus());
  }

  trigger?.addEventListener('click', () => menuOpen ? closeMenu() : openMenu());
  closeButton?.addEventListener('click', () => closeMenu(true));
  backdrop?.addEventListener('click', () => closeMenu(true));
  menu?.querySelectorAll('a').forEach(link => link.addEventListener('click', () => closeMenu()));
  document.addEventListener('keydown', event => {
    if (!menuOpen) return;
    if (event.key === 'Escape') {
      event.preventDefault();
      closeMenu(true);
    }
    if ((event.metaKey || event.ctrlKey) && event.key.toLowerCase() === 'k') {
      event.preventDefault();
      menuSearch?.focus();
    }
    if (event.key === 'Tab') {
      const focusable = [...menu.querySelectorAll('a[href],button:not([disabled]),input:not([disabled]),summary')].filter(el => el.getClientRects().length);
      if (!focusable.length) return;
      const first = focusable[0], last = focusable[focusable.length - 1];
      if (event.shiftKey && document.activeElement === first) { event.preventDefault(); last.focus(); }
      else if (!event.shiftKey && document.activeElement === last) { event.preventDefault(); first.focus(); }
    }
  });

  function renderMenu(filter = '') {
    if (!chapterRoot) return;
    const term = normalise(filter.trim());
    let visibleCount = 0;
    chapterRoot.innerHTML = '';
    menuItems.forEach(chapter => {
      const sections = chapter.sections.filter(section => !term ||
        normalise([section.number, section.title, chapter.number, chapter.title].join(' ')).includes(term));
      const chapterMatches = !term || normalise(chapter.title).includes(term) || String(chapter.number) === term;
      if (!chapterMatches && !sections.length) return;
      visibleCount += sections.length;
      const group = document.createElement('details');
      group.className = 'menu-chapter';
      group.open = Boolean(term);
      const summary = document.createElement('summary');
      summary.innerHTML = '<span class="menu-chapter-number">' + String(chapter.number).padStart(2, '0') +
        '</span><span class="menu-chapter-name"><strong>' + escapeHtml(chapter.title.replace(/^Chapter \d+: /, '')) +
        '</strong><small>' + escapeHtml(chapter.range ? 'Sections ' + chapter.range : 'General provisions') +
        '</small></span><span class="menu-chapter-count">' + sections.length + '</span>';
      const list = document.createElement('div');
      list.className = 'menu-provisions';
      sections.forEach(section => {
        const link = document.createElement('a');
        link.href = (menu.dataset.explorerUrl || '/explore/') + '?chapter=' + encodeURIComponent(chapter.number) +
          '&section=' + encodeURIComponent(section.number);
        link.innerHTML = '<span class="menu-provision-number">§ ' + escapeHtml(section.number) +
          '</span><span>' + escapeHtml(section.title) + '</span><span aria-hidden="true">↗</span>';
        list.appendChild(link);
      });
      if (chapterMatches && !term) group.open = false;
      group.append(summary, list);
      chapterRoot.appendChild(group);
    });
    if (!chapterRoot.children.length) chapterRoot.innerHTML = '<p class="menu-loading">No matching provisions. Try a section number, chapter or broader subject.</p>';
    if (menuCount) menuCount.textContent = term ? visibleCount + ' matching provisions' :
      menuItems.length + ' chapters · ' + visibleCount + ' provisions';
  }

  if (chapterRoot && menu) {
    fetch(menu.dataset.indexUrl).then(response => {
      if (!response.ok) throw new Error('Constitution index unavailable');
      return response.json();
    }).then(data => {
      menuItems = (data.chapters || []).map(chapter => ({
        ...chapter,
        sections: chapter.sections || []
      }));
      renderMenu();
    }).catch(error => {
      console.error('Main menu index failed:', error);
      chapterRoot.innerHTML = '<p class="menu-loading">The chapter index could not be loaded. <a href="' + (menu.dataset.explorerUrl || '/explore/') + '">Open the Constitution explorer</a>.</p>';
      if (menuCount) menuCount.textContent = 'Index unavailable';
    });
  }
  menuSearch?.addEventListener('input', () => renderMenu(menuSearch.value));
  menuSearch?.addEventListener('keydown', event => {
    if (event.key === 'Escape') { menuSearch.value = ''; renderMenu(); }
  });

  const items = document.querySelectorAll('[data-reveal]');
  if ('IntersectionObserver' in window && !window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
    const observer = new IntersectionObserver(entries => entries.forEach(entry => {
      if (entry.isIntersecting) {
        entry.target.classList.add('is-visible');
        observer.unobserve(entry.target);
      }
    }), {threshold: 0.12});
    items.forEach(item => observer.observe(item));
  } else items.forEach(item => item.classList.add('is-visible'));

  const year = document.querySelector('[data-year]');
  if (year) year.textContent = new Date().getFullYear();
})();