const menuItems = [
  { id:1, name:'Signature Espresso',  category:'Hot Drinks',  desc:'Double shot, rich crema, served in hand-warmed ceramic.',                            price:'$3.50', img:'https://images.unsplash.com/photo-1510591509098-f4fdc6d0ff04?w=600&q=80', tag:'Best Seller' },
  { id:2, name:'Caramel Cloud Latte', category:'Hot Drinks',  desc:'Velvety oat milk latte with house caramel drizzle and latte art.',                   price:'$5.75', img:'https://images.unsplash.com/photo-1561882468-9110e03e0f78?w=600&q=80', tag:'Fan Favorite' },
  { id:3, name:'Spiced Cappuccino',   category:'Hot Drinks',  desc:'Cinnamon-dusted foam, bold espresso, whole milk microfoam.',                         price:'$5.25', img:'https://images.unsplash.com/photo-1572442388796-11668a67e53d?w=600&q=80', tag:'' },
  { id:4, name:'Cold Brew Reserve',   category:'Cold Drinks', desc:'18-hour steep, served over clear ice. Clean, bold, never bitter.',                   price:'$6.00', img:'https://images.unsplash.com/photo-1568678095537-21edc3147363?w=600&q=80', tag:'New' },
  { id:5, name:'Iced Matcha Latte',   category:'Cold Drinks', desc:'Ceremonial grade matcha, oat milk, light honey. Earthy and bright.',                 price:'$6.50', img:'https://images.unsplash.com/photo-1683178901923-1e80af7fbc2e?w=600&q=80', tag:'' },
  { id:6, name:'Almond Croissant',    category:'Food',        desc:'Twice-baked, almond cream filling, flaked almonds, powdered sugar.',                 price:'$4.75', img:'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=600&q=80', tag:'Baked Daily' },
];

const rewards = [
  { points:'50',  reward:'Free Drip Coffee',    icon:'☕' },
  { points:'120', reward:'Free Specialty Drink', icon:'✨' },
  { points:'200', reward:'Free Pastry Box',       icon:'🥐' },
  { points:'350', reward:'Free Monthly Bundle',   icon:'🎁' },
];

const testimonials = [
  { id:1, quote:"The Caramel Cloud Latte is genuinely the best latte I've had in the city. I order it every single morning through the app — ready when I arrive.", author:'Maya Chen',      location:'Brooklyn, NY',  stay:'Regular since Jan 2025', img:'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400&q=80', rating:5 },
  { id:2, quote:"Doza Points convinced me to actually create an account — 200 points got me a free pastry box last week. The Cold Brew Reserve is incredible.",     author:'Marcus Williams', location:'Manhattan, NY', stay:'Member since Feb 2025',  img:'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&q=80', rating:5 },
  { id:3, quote:"Delivery arrived in 22 minutes and the coffee was still hot. The app remembered my usual order from last time — that's the kind of detail I love.", author:'Sofia Reyes',     location:'Hoboken, NJ',   stay:'Member since Mar 2025',  img:'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=400&q=80', rating:5 },
];

// Render menu grid
const grid = document.getElementById('menu-grid');
menuItems.forEach((item, i) => {
  const delay = Math.min(i + 1, 6);
  grid.innerHTML += `
    <div class="menu-card reveal-on-scroll stagger-${delay}">
      <div class="menu-card-img">
        <img src="${item.img}" alt="${item.name}" loading="${i < 3 ? 'eager' : 'lazy'}" />
        ${item.tag ? `<span class="menu-tag">${item.tag}</span>` : ''}
      </div>
      <div class="menu-card-body">
        <div class="menu-card-top">
          <div>
            <div class="menu-card-name">${item.name}</div>
            <div class="menu-card-category">${item.category}</div>
          </div>
          <span class="menu-card-price">${item.price}</span>
        </div>
        <p class="menu-card-desc">${item.desc}</p>
        <button class="btn-add" onclick="addToOrder('${item.name}')">
          <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 5v14M5 12h14"/></svg>
          Add to Order
        </button>
      </div>
    </div>
  `;
});

// Render reward list
const rewardList = document.getElementById('reward-list');
rewards.forEach((r, i) => {
  rewardList.innerHTML += `
    <div class="reward-item reveal-on-scroll stagger-${i + 2}">
      <div class="reward-item-left">
        <span class="reward-icon">${r.icon}</span>
        <div>
          <div class="reward-name">${r.reward}</div>
          <div class="reward-sub">Redeem at checkout</div>
        </div>
      </div>
      <div>
        <div class="reward-pts-val">${r.points}</div>
        <div class="reward-pts-lbl">pts</div>
      </div>
    </div>
  `;
});

// Testimonials slider
let activeTestimonial = 0;

function renderStars(n) {
  return Array.from({length: n}).map(() =>
    `<svg width="16" height="16" viewBox="0 0 24 24" fill="currentColor" style="color:var(--accent)"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/></svg>`
  ).join('');
}

const slider    = document.getElementById('testimonials-slider');
const dotsEl    = document.getElementById('t-dots');
const counterEl = document.getElementById('t-counter');

testimonials.forEach((t, i) => {
  const parts = t.quote.split('.');
  const first = parts[0] + '.';
  const rest  = parts.slice(1).join('.').trim();

  slider.innerHTML += `
    <div class="testimonial-slide ${i === 0 ? 'active' : 'inactive'}" id="t-slide-${i}">
      <div class="t-photo-wrap">
        <img src="${t.img}" alt="${t.author}" loading="lazy" />
        <div class="t-stay">${t.stay}</div>
      </div>
      <div class="t-content">
        <p class="t-location">${t.location}</p>
        <div class="t-stars">${renderStars(t.rating)}</div>
        <svg class="t-big-quote" width="28" height="28" viewBox="0 0 24 24" fill="currentColor"><path d="M14 21v-3c0-1.105.895-2 2-2h3c.552 0 1-.448 1-1V9c0-.552-.448-1-1-1h-4c-.553 0-1 .448-1 1v2c0 .552-.447 1-1 1h-1V5h10v10c0 3.314-2.686 6-6 6h-2Zm-11 0v-3c0-1.105.895-2 2-2h3c.552 0 1-.448 1-1V9c0-.552-.448-1-1-1H4c-.553 0-1 .448-1 1v2c0 .552-.447 1-1 1H1V5h10v10c0 3.314-2.686 6-6 6H3Z"/></svg>
        <blockquote>
          <span class="t-quote-italic">"${first}"</span>
          <span class="t-quote-rest">${rest}</span>
        </blockquote>
        <p class="t-author">${t.author}</p>
      </div>
    </div>
  `;

  dotsEl.innerHTML += `
    <button class="t-dot ${i === 0 ? 'active' : ''}" id="t-dot-${i}" onclick="goToTestimonial(${i})" aria-label="Testimonial ${i+1}"></button>
  `;
});

function goToTestimonial(idx) {
  document.getElementById(`t-slide-${activeTestimonial}`).classList.replace('active', 'inactive');
  document.getElementById(`t-dot-${activeTestimonial}`).classList.remove('active');
  activeTestimonial = idx;
  document.getElementById(`t-slide-${activeTestimonial}`).classList.replace('inactive', 'active');
  document.getElementById(`t-dot-${activeTestimonial}`).classList.add('active');
  counterEl.textContent = `${activeTestimonial + 1} / ${testimonials.length}`;
}
function prevTestimonial() { goToTestimonial((activeTestimonial - 1 + testimonials.length) % testimonials.length); }
function nextTestimonial() { goToTestimonial((activeTestimonial + 1) % testimonials.length); }

// Mobile menu
function openMobileMenu()  { document.getElementById('mobile-menu').classList.add('open');    document.body.style.overflow = 'hidden'; }
function closeMobileMenu() { document.getElementById('mobile-menu').classList.remove('open'); document.body.style.overflow = ''; }

// Header scroll
const header    = document.getElementById('site-header');
const brandText = document.getElementById('brand-text');
window.addEventListener('scroll', () => {
  if (window.scrollY > 20) { header.classList.add('scrolled');    brandText.style.display = 'block'; }
  else                      { header.classList.remove('scrolled'); }
}, { passive: true });

// Scroll reveal
const revealObserver = new IntersectionObserver((entries) => {
  entries.forEach(e => { if (e.isIntersecting) e.target.classList.add('revealed'); });
}, { threshold: 0.08 });
document.querySelectorAll('.reveal-on-scroll').forEach(el => revealObserver.observe(el));

// Add to order toast
function addToOrder(name) {
  const toast = document.createElement('div');
  toast.textContent = `"${name}" added to order!`;
  Object.assign(toast.style, {
    position:'fixed', bottom:'2rem', right:'1.5rem',
    background:'var(--primary)', color:'var(--primary-foreground)',
    fontFamily:'var(--font-sans)', fontSize:'.875rem', fontWeight:'600',
    padding:'.875rem 1.5rem', zIndex:9999,
    boxShadow:'0 4px 20px rgba(0,0,0,.15)',
    transition:'opacity .3s, transform .3s',
    opacity:'0', transform:'translateY(12px)'
  });
  document.body.appendChild(toast);
  requestAnimationFrame(() => { toast.style.opacity = '1'; toast.style.transform = 'translateY(0)'; });
  setTimeout(() => {
    toast.style.opacity = '0'; toast.style.transform = 'translateY(12px)';
    setTimeout(() => toast.remove(), 350);
  }, 2500);
}