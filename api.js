/* ============================================================
   CoffeeDoza — Shared API + Auth helper
   Include this BEFORE any page-specific script.
   ============================================================ */

const API = {

  // ── Base fetch wrapper ────────────────────────────────────
  async request(url, options = {}) {
    const res  = await fetch(url, {
      headers: { 'Content-Type': 'application/json' },
      credentials: 'same-origin',
      ...options,
    });
    return res.json();
  },

  get:    (url)          => API.request(url),
  post:   (url, body)    => API.request(url, { method: 'POST',   body: JSON.stringify(body) }),
  put:    (url, body)    => API.request(url, { method: 'PUT',    body: JSON.stringify(body) }),
  delete: (url, body)    => API.request(url, { method: 'DELETE', body: JSON.stringify(body) }),
};

// ── Session user (cached from PHP) ───────────────────────────
const Auth = {
  _user: null,

  async load() {
    if (this._user) return this._user;
    try {
      const r = await API.get('auth/me.php');
      if (r.success) {
        this._user = r.data;
        sessionStorage.setItem('doza_user', JSON.stringify(r.data));
      } else {
        sessionStorage.removeItem('doza_user');
      }
    } catch { /* offline / XAMPP not running */ }
    return this._user;
  },

  get() {
    if (this._user) return this._user;
    const s = sessionStorage.getItem('doza_user');
    return s ? JSON.parse(s) : null;
  },

  async logout() {
    await API.post('auth/logout.php', {});
    sessionStorage.removeItem('doza_user');
    this._user = null;
    location.href = 'index.html';
  },

  isLoggedIn() { return !!this.get(); },
  isAdmin()    { return this.get()?.role === 'admin'; },
};

// ── Cart (stays client-side — submitted as JSON on order) ────
const Cart = {
  get()           { return JSON.parse(localStorage.getItem('doza_cart') || '[]'); },
  save(c)         { localStorage.setItem('doza_cart', JSON.stringify(c)); },
  count()         { return this.get().reduce((s,i) => s + i.qty, 0); },
  total()         { return this.get().reduce((s,i) => s + i.price * i.qty, 0); },
  clear()         { localStorage.removeItem('doza_cart'); updateAllBadges(); },

  add(item, qty = 1) {
    const c  = this.get();
    const ex = c.find(i => i.id === item.id);
    if (ex) ex.qty += qty; else c.push({ ...item, qty });
    this.save(c); updateAllBadges();
  },
  remove(id) {
    this.save(this.get().filter(i => i.id !== id)); updateAllBadges();
  },
  changeQty(id, delta) {
    const c  = this.get();
    const ex = c.find(i => i.id === id);
    if (!ex) return;
    ex.qty += delta;
    if (ex.qty <= 0) return this.remove(id);
    this.save(c); updateAllBadges();
  },
};

// ── Badge helper used across pages ───────────────────────────
function updateAllBadges() {
  const n = Cart.count();
  document.querySelectorAll('.cart-count-badge').forEach(b => {
    b.textContent = n;
    b.classList.toggle('show', n > 0);
  });
}

// ── Toast ─────────────────────────────────────────────────────
function showToast(msg, type = '') {
  let t = document.getElementById('global-toast');
  if (!t) {
    t = document.createElement('div');
    t.id = 'global-toast';
    Object.assign(t.style, {
      position:'fixed', bottom:'2rem', right:'1.5rem',
      background:'var(--primary)', color:'var(--primary-foreground)',
      fontFamily:'var(--font-sans)', fontSize:'.875rem', fontWeight:'600',
      padding:'.875rem 1.5rem', zIndex:'9999',
      boxShadow:'0 4px 20px rgba(0,0,0,.15)',
      transition:'opacity .3s, transform .3s',
      opacity:'0', transform:'translateY(12px)',
      pointerEvents:'none',
      borderLeft: '3px solid var(--accent)',
      maxWidth: '280px',
    });
    document.body.appendChild(t);
  }
  if (type === 'error') t.style.borderLeftColor = '#E53935';
  else t.style.borderLeftColor = 'var(--accent)';
  t.textContent = msg;
  requestAnimationFrame(() => { t.style.opacity='1'; t.style.transform='translateY(0)'; });
  clearTimeout(t._timer);
  t._timer = setTimeout(() => { t.style.opacity='0'; t.style.transform='translateY(12px)'; }, 2800);
}

// ── Nav init (call on every page) ────────────────────────────
async function initNav() {
  updateAllBadges();
  const user = await Auth.load();

  // Update nav Sign In link → user name + logout
  const navRight = document.querySelector('.desktop-right');
  if (navRight && user) {
    const signInLink = navRight.querySelector('a[href="login.html"]');
    if (signInLink) {
      signInLink.textContent = '👋 ' + user.name;
      signInLink.href = 'profile.html';
    }
    // Add logout button if not already there
    if (!navRight.querySelector('.nav-logout')) {
      const logoutBtn = document.createElement('button');
      logoutBtn.className = 'nav-link nav-logout';
      logoutBtn.textContent = 'Logout';
      logoutBtn.style.cssText = 'background:none;border:none;cursor:pointer;';
      logoutBtn.onclick = () => Auth.logout();
      navRight.appendChild(logoutBtn);
    }
  }
}
