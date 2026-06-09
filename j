<!DOCTYPE html>
<html lang="th">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>NovelVerse — ร้านอีบุ๊กสำหรับนักอ่านตัวจริง</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Noto+Serif+Thai:wght@300;400;600;700;900&family=Noto+Sans+Thai:wght@300;400;500;600&family=Playfair+Display:ital,wght@0,700;0,900;1,700&display=swap" rel="stylesheet">
<style>
  *, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }

  :root {
    --ink: #1a1208;
    --ink-muted: #4a3f2e;
    --ink-faint: #8a7a65;
    --parchment: #faf6ef;
    --parchment-dark: #f0e9db;
    --parchment-deeper: #e4d9c8;
    --gold: #c8952a;
    --gold-light: #e8b84b;
    --gold-pale: #f7e9c5;
    --crimson: #9b2335;
    --crimson-light: #c43a4e;
    --teal: #1a5c6e;
    --teal-light: #2a7d93;
    --white: #ffffff;
    --shadow-sm: 0 2px 8px rgba(26,18,8,0.08);
    --shadow-md: 0 6px 24px rgba(26,18,8,0.12);
    --shadow-lg: 0 16px 48px rgba(26,18,8,0.16);
    --shadow-book: 4px 6px 20px rgba(26,18,8,0.25);
  }

  html { scroll-behavior: smooth; }

  body {
    font-family: 'Noto Sans Thai', sans-serif;
    background: var(--parchment);
    color: var(--ink);
    line-height: 1.6;
    overflow-x: hidden;
  }

  /* ─── NOISE TEXTURE OVERLAY ─── */
  body::before {
    content: '';
    position: fixed;
    inset: 0;
    background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 200 200' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='4' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='0.03'/%3E%3C/svg%3E");
    pointer-events: none;
    z-index: 9999;
  }

  /* ─── NAVBAR ─── */
  nav {
    position: sticky;
    top: 0;
    z-index: 100;
    background: rgba(26,18,8,0.97);
    backdrop-filter: blur(12px);
    border-bottom: 1px solid rgba(200,149,42,0.25);
    padding: 0 40px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    height: 68px;
  }

  .nav-logo {
    display: flex;
    align-items: center;
    gap: 10px;
    text-decoration: none;
  }

  .nav-logo .logo-mark {
    width: 36px;
    height: 36px;
    background: var(--gold);
    border-radius: 6px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-family: 'Playfair Display', serif;
    font-size: 20px;
    font-weight: 900;
    color: var(--ink);
    letter-spacing: -1px;
    flex-shrink: 0;
  }

  .nav-logo .logo-text {
    font-family: 'Playfair Display', serif;
    font-size: 22px;
    font-weight: 700;
    color: var(--white);
    letter-spacing: 0.5px;
  }

  .nav-logo .logo-text span {
    color: var(--gold-light);
  }

  .nav-links {
    display: flex;
    align-items: center;
    gap: 8px;
    list-style: none;
  }

  .nav-links a {
    text-decoration: none;
    color: rgba(255,255,255,0.7);
    font-size: 14px;
    font-weight: 400;
    padding: 6px 14px;
    border-radius: 6px;
    transition: all 0.2s;
  }

  .nav-links a:hover {
    color: var(--white);
    background: rgba(255,255,255,0.08);
  }

  .nav-links a.active {
    color: var(--gold-light);
  }

  .nav-actions {
    display: flex;
    align-items: center;
    gap: 12px;
  }

  .btn-ghost {
    background: transparent;
    border: 1px solid rgba(200,149,42,0.4);
    color: var(--gold-light);
    padding: 8px 18px;
    border-radius: 6px;
    font-size: 13px;
    font-family: 'Noto Sans Thai', sans-serif;
    cursor: pointer;
    transition: all 0.2s;
  }

  .btn-ghost:hover {
    background: rgba(200,149,42,0.12);
    border-color: var(--gold-light);
  }

  .btn-primary {
    background: var(--gold);
    border: none;
    color: var(--ink);
    padding: 8px 20px;
    border-radius: 6px;
    font-size: 13px;
    font-weight: 600;
    font-family: 'Noto Sans Thai', sans-serif;
    cursor: pointer;
    transition: all 0.2s;
  }

  .btn-primary:hover {
    background: var(--gold-light);
    transform: translateY(-1px);
    box-shadow: 0 4px 12px rgba(200,149,42,0.35);
  }

  .search-bar {
    display: flex;
    align-items: center;
    background: rgba(255,255,255,0.08);
    border: 1px solid rgba(255,255,255,0.12);
    border-radius: 8px;
    padding: 0 12px;
    gap: 8px;
    height: 36px;
    width: 220px;
    transition: all 0.2s;
  }

  .search-bar:focus-within {
    background: rgba(255,255,255,0.12);
    border-color: rgba(200,149,42,0.5);
    width: 260px;
  }

  .search-bar svg {
    color: rgba(255,255,255,0.4);
    flex-shrink: 0;
  }

  .search-bar input {
    background: transparent;
    border: none;
    outline: none;
    color: white;
    font-size: 13px;
    font-family: 'Noto Sans Thai', sans-serif;
    width: 100%;
  }

  .search-bar input::placeholder {
    color: rgba(255,255,255,0.35);
  }

  /* ─── HERO ─── */
  .hero {
    min-height: 88vh;
    background: var(--ink);
    position: relative;
    display: flex;
    align-items: center;
    overflow: hidden;
  }

  .hero-bg-pattern {
    position: absolute;
    inset: 0;
    background-image:
      repeating-linear-gradient(
        45deg,
        transparent,
        transparent 60px,
        rgba(200,149,42,0.03) 60px,
        rgba(200,149,42,0.03) 61px
      ),
      repeating-linear-gradient(
        -45deg,
        transparent,
        transparent 60px,
        rgba(200,149,42,0.03) 60px,
        rgba(200,149,42,0.03) 61px
      );
  }

  .hero-glow {
    position: absolute;
    top: -200px;
    right: -100px;
    width: 600px;
    height: 600px;
    background: radial-gradient(circle, rgba(155,35,53,0.18) 0%, transparent 65%);
    pointer-events: none;
  }

  .hero-glow-2 {
    position: absolute;
    bottom: -150px;
    left: 200px;
    width: 500px;
    height: 500px;
    background: radial-gradient(circle, rgba(26,92,110,0.2) 0%, transparent 65%);
    pointer-events: none;
  }

  .hero-content {
    position: relative;
    z-index: 2;
    max-width: 1300px;
    margin: 0 auto;
    padding: 0 60px;
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 80px;
    align-items: center;
    width: 100%;
  }

  .hero-left {}

  .hero-tag {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    background: rgba(200,149,42,0.12);
    border: 1px solid rgba(200,149,42,0.3);
    border-radius: 100px;
    padding: 6px 16px;
    font-size: 12px;
    color: var(--gold-light);
    letter-spacing: 1.5px;
    text-transform: uppercase;
    margin-bottom: 28px;
  }

  .hero-tag::before {
    content: '';
    width: 6px;
    height: 6px;
    background: var(--gold);
    border-radius: 50%;
    animation: pulse 2s infinite;
  }

  @keyframes pulse {
    0%, 100% { opacity: 1; transform: scale(1); }
    50% { opacity: 0.5; transform: scale(1.3); }
  }

  .hero-title {
    font-family: 'Noto Serif Thai', serif;
    font-size: clamp(44px, 5vw, 68px);
    font-weight: 900;
    line-height: 1.1;
    color: var(--white);
    margin-bottom: 24px;
    letter-spacing: -1px;
  }

  .hero-title .highlight {
    color: var(--gold-light);
    display: block;
  }

  .hero-title .stroke-text {
    -webkit-text-stroke: 2px var(--gold);
    color: transparent;
  }

  .hero-desc {
    font-size: 16px;
    color: rgba(255,255,255,0.55);
    max-width: 440px;
    line-height: 1.85;
    margin-bottom: 40px;
  }

  .hero-cta {
    display: flex;
    gap: 16px;
    align-items: center;
    margin-bottom: 52px;
  }

  .btn-hero {
    background: var(--gold);
    color: var(--ink);
    padding: 15px 32px;
    border-radius: 8px;
    font-size: 15px;
    font-weight: 700;
    font-family: 'Noto Sans Thai', sans-serif;
    border: none;
    cursor: pointer;
    transition: all 0.25s;
    letter-spacing: 0.3px;
    display: flex;
    align-items: center;
    gap: 8px;
  }

  .btn-hero:hover {
    background: var(--gold-light);
    transform: translateY(-2px);
    box-shadow: 0 8px 28px rgba(200,149,42,0.4);
  }

  .btn-hero-outline {
    background: transparent;
    color: rgba(255,255,255,0.8);
    padding: 15px 28px;
    border-radius: 8px;
    font-size: 15px;
    font-family: 'Noto Sans Thai', sans-serif;
    border: 1px solid rgba(255,255,255,0.2);
    cursor: pointer;
    transition: all 0.2s;
    display: flex;
    align-items: center;
    gap: 8px;
  }

  .btn-hero-outline:hover {
    border-color: rgba(255,255,255,0.4);
    background: rgba(255,255,255,0.06);
    color: white;
  }

  .hero-stats {
    display: flex;
    gap: 36px;
  }

  .stat-item {
    border-left: 2px solid rgba(200,149,42,0.3);
    padding-left: 16px;
  }

  .stat-num {
    font-family: 'Playfair Display', serif;
    font-size: 28px;
    font-weight: 700;
    color: var(--gold-light);
    line-height: 1;
  }

  .stat-label {
    font-size: 12px;
    color: rgba(255,255,255,0.4);
    margin-top: 4px;
  }

  /* ─── BOOK STACK (HERO RIGHT) ─── */
  .hero-right {
    position: relative;
    height: 480px;
    display: flex;
    align-items: center;
    justify-content: center;
  }

  .book-display {
    position: relative;
    width: 100%;
    height: 100%;
  }

  .book-card {
    position: absolute;
    border-radius: 8px;
    overflow: hidden;
    box-shadow: var(--shadow-book);
    transition: transform 0.4s ease;
    cursor: pointer;
  }

  .book-card:hover {
    transform: translateY(-8px) !important;
    z-index: 10 !important;
  }

  .book-card img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    display: block;
  }

  .book-main {
    width: 180px;
    height: 260px;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%) rotate(-2deg);
    z-index: 4;
  }

  .book-left {
    width: 155px;
    height: 225px;
    top: 55%;
    left: 18%;
    transform: translateY(-50%) rotate(-12deg);
    z-index: 2;
  }

  .book-right {
    width: 155px;
    height: 225px;
    top: 45%;
    right: 15%;
    transform: translateY(-50%) rotate(8deg);
    z-index: 3;
  }

  .book-top {
    width: 135px;
    height: 195px;
    top: 8%;
    left: 55%;
    transform: rotate(15deg);
    z-index: 1;
  }

  .book-bot {
    width: 130px;
    height: 188px;
    bottom: 5%;
    right: 30%;
    transform: rotate(-6deg);
    z-index: 1;
  }

  /* Book covers using CSS art */
  .cover {
    width: 100%;
    height: 100%;
    position: relative;
    overflow: hidden;
  }

  .cover-1 {
    background: linear-gradient(135deg, #1a0a1e 0%, #3d1453 50%, #6b1a7a 100%);
  }

  .cover-1::before {
    content: '';
    position: absolute;
    inset: 0;
    background: radial-gradient(ellipse at 30% 70%, rgba(232,184,75,0.3) 0%, transparent 60%);
  }

  .cover-2 { background: linear-gradient(145deg, #0a1628 0%, #152744 45%, #1e3a5f 100%); }
  .cover-2::before {
    content: '';
    position: absolute;
    inset: 0;
    background: radial-gradient(ellipse at 60% 40%, rgba(26,92,110,0.5) 0%, transparent 55%);
  }

  .cover-3 { background: linear-gradient(150deg, #1c0a08 0%, #3d1510 50%, #6b2218 100%); }
  .cover-4 { background: linear-gradient(135deg, #0a1a0f 0%, #0f3020 50%, #1a5035 100%); }
  .cover-5 { background: linear-gradient(145deg, #1a1208 0%, #3d2d1a 50%, #5c4228 100%); }

  .cover-title {
    position: absolute;
    bottom: 0;
    left: 0;
    right: 0;
    padding: 24px 14px 16px;
    background: linear-gradient(to top, rgba(0,0,0,0.85) 0%, transparent 100%);
    font-family: 'Noto Serif Thai', serif;
    font-size: 14px;
    font-weight: 700;
    color: white;
    line-height: 1.35;
  }

  .cover-author {
    font-size: 10px;
    color: rgba(255,255,255,0.55);
    font-family: 'Noto Sans Thai', sans-serif;
    font-weight: 300;
    margin-top: 3px;
  }

  .cover-deco {
    position: absolute;
    top: 16px;
    left: 0;
    right: 0;
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 4px;
  }

  .cover-deco-line {
    height: 1px;
    width: 60%;
    background: rgba(200,149,42,0.4);
  }

  .cover-deco-dot {
    width: 5px;
    height: 5px;
    border-radius: 50%;
    background: rgba(200,149,42,0.5);
  }

  .floating-badge {
    position: absolute;
    top: 30px;
    right: 30px;
    background: rgba(155,35,53,0.95);
    color: white;
    padding: 8px 14px;
    border-radius: 100px;
    font-size: 12px;
    font-weight: 600;
    display: flex;
    align-items: center;
    gap: 6px;
    box-shadow: var(--shadow-md);
    z-index: 10;
    animation: float 3s ease-in-out infinite;
  }

  .floating-badge-2 {
    position: absolute;
    bottom: 60px;
    left: 20px;
    background: rgba(26,18,8,0.92);
    border: 1px solid rgba(200,149,42,0.35);
    color: var(--gold-light);
    padding: 10px 16px;
    border-radius: 10px;
    font-size: 13px;
    font-weight: 500;
    box-shadow: var(--shadow-md);
    z-index: 10;
    animation: float 3s ease-in-out infinite 1s;
  }

  @keyframes float {
    0%, 100% { transform: translateY(0); }
    50% { transform: translateY(-8px); }
  }

  /* ─── GENRE STRIP ─── */
  .genre-strip {
    background: var(--ink);
    border-top: 1px solid rgba(200,149,42,0.15);
    border-bottom: 1px solid rgba(200,149,42,0.15);
    padding: 0 60px;
    overflow: hidden;
  }

  .genre-scroll {
    display: flex;
    gap: 0;
    overflow-x: auto;
    scrollbar-width: none;
  }

  .genre-scroll::-webkit-scrollbar { display: none; }

  .genre-item {
    flex-shrink: 0;
    padding: 20px 28px;
    display: flex;
    align-items: center;
    gap: 10px;
    color: rgba(255,255,255,0.45);
    font-size: 14px;
    cursor: pointer;
    transition: all 0.2s;
    border-bottom: 2px solid transparent;
    white-space: nowrap;
  }

  .genre-item:hover {
    color: var(--gold-light);
    border-bottom-color: var(--gold);
  }

  .genre-item.active {
    color: var(--gold-light);
    border-bottom-color: var(--gold);
  }

  .genre-icon {
    font-size: 18px;
  }

  /* ─── SECTION BASE ─── */
  .section {
    max-width: 1300px;
    margin: 0 auto;
    padding: 80px 60px;
  }

  .section-header {
    display: flex;
    align-items: flex-end;
    justify-content: space-between;
    margin-bottom: 40px;
  }

  .section-label {
    font-size: 11px;
    letter-spacing: 3px;
    text-transform: uppercase;
    color: var(--gold);
    font-weight: 600;
    margin-bottom: 10px;
  }

  .section-title {
    font-family: 'Noto Serif Thai', serif;
    font-size: 32px;
    font-weight: 700;
    color: var(--ink);
    line-height: 1.2;
  }

  .section-link {
    color: var(--gold);
    text-decoration: none;
    font-size: 14px;
    font-weight: 500;
    display: flex;
    align-items: center;
    gap: 6px;
    transition: gap 0.2s;
    padding-bottom: 4px;
    border-bottom: 1px solid rgba(200,149,42,0.3);
  }

  .section-link:hover {
    gap: 10px;
    border-bottom-color: var(--gold);
  }

  /* ─── BOOK GRID ─── */
  .book-grid {
    display: grid;
    grid-template-columns: repeat(5, 1fr);
    gap: 24px;
  }

  .book-item {
    cursor: pointer;
    transition: transform 0.25s;
  }

  .book-item:hover {
    transform: translateY(-4px);
  }

  .book-item:hover .book-cover-wrap {
    box-shadow: var(--shadow-lg);
  }

  .book-cover-wrap {
    border-radius: 6px;
    overflow: hidden;
    aspect-ratio: 2/3;
    position: relative;
    box-shadow: var(--shadow-book);
    transition: box-shadow 0.25s;
    margin-bottom: 14px;
    background: var(--parchment-dark);
  }

  .book-cover-inner {
    width: 100%;
    height: 100%;
    position: relative;
  }

  /* Generate book covers with CSS */
  .bc-1 { background: linear-gradient(165deg, #1e0a3c 0%, #4a1870 60%, #7b2d98 100%); }
  .bc-2 { background: linear-gradient(155deg, #0a1e2e 0%, #0f3852 60%, #155275 100%); }
  .bc-3 { background: linear-gradient(145deg, #1e0a0a 0%, #4a1010 60%, #7a1818 100%); }
  .bc-4 { background: linear-gradient(160deg, #0a1e12 0%, #0d3520 60%, #145a30 100%); }
  .bc-5 { background: linear-gradient(150deg, #1e1208 0%, #3d2410 60%, #6b3d18 100%); }
  .bc-6 { background: linear-gradient(165deg, #08181e 0%, #0f2e3c 60%, #185260 100%); }
  .bc-7 { background: linear-gradient(145deg, #1a0e1e 0%, #38165e 60%, #5a228a 100%); }
  .bc-8 { background: linear-gradient(155deg, #1e120a 0%, #3c2010 60%, #622e14 100%); }
  .bc-9 { background: linear-gradient(160deg, #0e1a0a 0%, #1a3012 60%, #28501a 100%); }
  .bc-10 { background: linear-gradient(150deg, #1a0e16 0%, #361a30 60%, #54264a 100%); }

  .book-cover-inner::before {
    content: '';
    position: absolute;
    inset: 0;
    background: radial-gradient(ellipse at 40% 30%, rgba(255,255,255,0.08) 0%, transparent 60%);
  }

  .cover-meta {
    position: absolute;
    bottom: 0;
    left: 0;
    right: 0;
    padding: 32px 12px 12px;
    background: linear-gradient(to top, rgba(0,0,0,0.9) 0%, transparent 100%);
  }

  .cover-meta .title {
    font-family: 'Noto Serif Thai', serif;
    font-size: 13px;
    font-weight: 700;
    color: white;
    line-height: 1.35;
    margin-bottom: 3px;
  }

  .cover-meta .author {
    font-size: 10px;
    color: rgba(255,255,255,0.5);
  }

  .book-badge {
    position: absolute;
    top: 8px;
    left: 8px;
    padding: 3px 8px;
    border-radius: 4px;
    font-size: 10px;
    font-weight: 700;
    letter-spacing: 0.5px;
  }

  .badge-new { background: var(--crimson); color: white; }
  .badge-hot { background: var(--gold); color: var(--ink); }
  .badge-free { background: var(--teal); color: white; }
  .badge-sale { background: #e85d26; color: white; }

  .book-info {}

  .book-title {
    font-size: 13px;
    font-weight: 600;
    color: var(--ink);
    line-height: 1.4;
    margin-bottom: 4px;
    display: -webkit-box;
    -webkit-line-clamp: 2;
    -webkit-box-orient: vertical;
    overflow: hidden;
  }

  .book-author {
    font-size: 11px;
    color: var(--ink-faint);
    margin-bottom: 8px;
  }

  .book-footer {
    display: flex;
    align-items: center;
    justify-content: space-between;
  }

  .book-price {
    font-size: 15px;
    font-weight: 700;
    color: var(--crimson);
  }

  .book-price.free {
    color: var(--teal);
  }

  .book-price-old {
    font-size: 11px;
    color: var(--ink-faint);
    text-decoration: line-through;
    margin-left: 4px;
  }

  .book-rating {
    display: flex;
    align-items: center;
    gap: 3px;
    font-size: 11px;
    color: var(--ink-faint);
  }

  .star { color: var(--gold); }

  /* ─── FEATURED BANNER ─── */
  .featured-bg {
    background: var(--ink);
  }

  .featured-inner {
    max-width: 1300px;
    margin: 0 auto;
    padding: 72px 60px;
    display: grid;
    grid-template-columns: 1fr 1.4fr;
    gap: 80px;
    align-items: center;
  }

  .featured-book {
    position: relative;
    display: flex;
    justify-content: center;
  }

  .featured-book-cover {
    width: 220px;
    height: 320px;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: 8px 12px 40px rgba(0,0,0,0.5);
    position: relative;
    transform: rotate(-3deg);
    transition: transform 0.3s;
  }

  .featured-book-cover:hover {
    transform: rotate(0deg);
  }

  .fc-main {
    background: linear-gradient(145deg, #1e0a30 0%, #4a1268 50%, #7c1e9c 100%);
    width: 100%;
    height: 100%;
    position: relative;
    overflow: hidden;
  }

  .fc-main::before {
    content: '';
    position: absolute;
    inset: 0;
    background:
      radial-gradient(ellipse at 30% 40%, rgba(232,184,75,0.25) 0%, transparent 50%),
      radial-gradient(ellipse at 80% 80%, rgba(155,35,53,0.2) 0%, transparent 45%);
  }

  .fc-ornament {
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    height: 80px;
    display: flex;
    flex-direction: column;
    align-items: center;
    padding-top: 16px;
    gap: 5px;
  }

  .fc-line { height: 1px; width: 70%; background: rgba(200,149,42,0.5); }
  .fc-dot { width: 6px; height: 6px; background: rgba(200,149,42,0.6); border-radius: 50%; }

  .fc-content {
    position: absolute;
    bottom: 0;
    left: 0;
    right: 0;
    padding: 40px 18px 20px;
    background: linear-gradient(to top, rgba(0,0,0,0.92) 0%, transparent 100%);
  }

  .fc-title {
    font-family: 'Noto Serif Thai', serif;
    font-size: 18px;
    font-weight: 900;
    color: white;
    line-height: 1.3;
    margin-bottom: 6px;
  }

  .fc-author {
    font-size: 12px;
    color: var(--gold-light);
  }

  .shadow-book-wrap {
    position: absolute;
    bottom: -20px;
    left: 50%;
    transform: translateX(-50%);
    width: 180px;
    height: 20px;
    background: radial-gradient(ellipse, rgba(0,0,0,0.4) 0%, transparent 70%);
  }

  .featured-content {}

  .featured-genre-tag {
    display: inline-block;
    background: rgba(200,149,42,0.12);
    border: 1px solid rgba(200,149,42,0.3);
    color: var(--gold-light);
    padding: 4px 14px;
    border-radius: 100px;
    font-size: 12px;
    letter-spacing: 1.5px;
    text-transform: uppercase;
    margin-bottom: 20px;
  }

  .featured-title {
    font-family: 'Noto Serif Thai', serif;
    font-size: 38px;
    font-weight: 900;
    color: white;
    line-height: 1.2;
    margin-bottom: 20px;
  }

  .featured-desc {
    font-size: 15px;
    color: rgba(255,255,255,0.5);
    line-height: 1.85;
    margin-bottom: 28px;
    max-width: 420px;
  }

  .featured-meta {
    display: flex;
    gap: 28px;
    margin-bottom: 36px;
  }

  .meta-item {
    display: flex;
    flex-direction: column;
    gap: 4px;
  }

  .meta-label {
    font-size: 11px;
    color: rgba(255,255,255,0.35);
    letter-spacing: 1px;
    text-transform: uppercase;
  }

  .meta-value {
    font-size: 14px;
    color: rgba(255,255,255,0.8);
    font-weight: 500;
  }

  .featured-actions {
    display: flex;
    gap: 14px;
    align-items: center;
  }

  .btn-read {
    background: var(--gold);
    color: var(--ink);
    padding: 13px 28px;
    border-radius: 8px;
    font-size: 14px;
    font-weight: 700;
    font-family: 'Noto Sans Thai', sans-serif;
    border: none;
    cursor: pointer;
    transition: all 0.2s;
  }

  .btn-read:hover {
    background: var(--gold-light);
    transform: translateY(-1px);
  }

  .btn-wishlist {
    background: transparent;
    border: 1px solid rgba(255,255,255,0.2);
    color: rgba(255,255,255,0.7);
    padding: 13px 20px;
    border-radius: 8px;
    font-size: 14px;
    font-family: 'Noto Sans Thai', sans-serif;
    cursor: pointer;
    transition: all 0.2s;
    display: flex;
    align-items: center;
    gap: 8px;
  }

  .btn-wishlist:hover {
    border-color: rgba(255,255,255,0.4);
    color: white;
  }

  /* ─── CATEGORY CARDS ─── */
  .cat-grid {
    display: grid;
    grid-template-columns: repeat(6, 1fr);
    gap: 16px;
  }

  .cat-card {
    border-radius: 12px;
    padding: 24px 16px;
    text-align: center;
    cursor: pointer;
    transition: transform 0.25s, box-shadow 0.25s;
    position: relative;
    overflow: hidden;
    border: 1px solid transparent;
  }

  .cat-card:hover {
    transform: translateY(-4px);
    box-shadow: var(--shadow-md);
    border-color: rgba(200,149,42,0.2);
  }

  .cat-bg-1 { background: linear-gradient(145deg, #f7e9c5 0%, #f0d9a0 100%); }
  .cat-bg-2 { background: linear-gradient(145deg, #fce8ea 0%, #f8cfd2 100%); }
  .cat-bg-3 { background: linear-gradient(145deg, #e5f0fc 0%, #c9dff8 100%); }
  .cat-bg-4 { background: linear-gradient(145deg, #e5f7ed 0%, #c8eddb 100%); }
  .cat-bg-5 { background: linear-gradient(145deg, #f0e8fa 0%, #e0ccf5 100%); }
  .cat-bg-6 { background: linear-gradient(145deg, #fff1e6 0%, #ffe0c5 100%); }

  .cat-icon {
    font-size: 32px;
    margin-bottom: 12px;
    display: block;
  }

  .cat-name {
    font-size: 13px;
    font-weight: 600;
    color: var(--ink);
    margin-bottom: 4px;
  }

  .cat-count {
    font-size: 11px;
    color: var(--ink-faint);
  }

  /* ─── BUFFET SECTION ─── */
  .buffet-section {
    background: linear-gradient(135deg, #1a0a1e 0%, #2d1245 100%);
    padding: 72px 0;
  }

  .buffet-inner {
    max-width: 1300px;
    margin: 0 auto;
    padding: 0 60px;
    display: grid;
    grid-template-columns: 1.2fr 1fr;
    gap: 60px;
    align-items: center;
  }

  .buffet-title {
    font-family: 'Noto Serif Thai', serif;
    font-size: 40px;
    font-weight: 900;
    color: white;
    line-height: 1.2;
    margin-bottom: 20px;
  }

  .buffet-title span {
    color: var(--gold-light);
  }

  .buffet-desc {
    font-size: 15px;
    color: rgba(255,255,255,0.5);
    line-height: 1.8;
    margin-bottom: 36px;
    max-width: 400px;
  }

  .buffet-features {
    display: flex;
    flex-direction: column;
    gap: 14px;
    margin-bottom: 36px;
  }

  .buffet-feature {
    display: flex;
    align-items: center;
    gap: 14px;
    font-size: 14px;
    color: rgba(255,255,255,0.7);
  }

  .feature-check {
    width: 22px;
    height: 22px;
    background: rgba(200,149,42,0.15);
    border: 1px solid rgba(200,149,42,0.4);
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    flex-shrink: 0;
    font-size: 12px;
    color: var(--gold);
  }

  .buffet-price-card {
    background: rgba(255,255,255,0.04);
    border: 1px solid rgba(200,149,42,0.25);
    border-radius: 16px;
    padding: 36px;
    text-align: center;
  }

  .price-period {
    font-size: 12px;
    letter-spacing: 2px;
    text-transform: uppercase;
    color: rgba(255,255,255,0.4);
    margin-bottom: 12px;
  }

  .price-num {
    font-family: 'Playfair Display', serif;
    font-size: 56px;
    font-weight: 700;
    color: var(--gold-light);
    line-height: 1;
    margin-bottom: 4px;
  }

  .price-unit {
    font-size: 18px;
    vertical-align: super;
    font-family: 'Noto Sans Thai', sans-serif;
  }

  .price-currency {
    font-size: 20px;
    font-family: 'Noto Sans Thai', sans-serif;
    color: rgba(255,255,255,0.5);
    margin-bottom: 24px;
  }

  .price-divider {
    height: 1px;
    background: rgba(255,255,255,0.08);
    margin: 20px 0;
  }

  .price-perks {
    list-style: none;
    margin-bottom: 28px;
    text-align: left;
  }

  .price-perks li {
    font-size: 13px;
    color: rgba(255,255,255,0.6);
    padding: 7px 0;
    display: flex;
    align-items: center;
    gap: 10px;
    border-bottom: 1px solid rgba(255,255,255,0.05);
  }

  .price-perks li:last-child { border-bottom: none; }

  .perk-dot {
    width: 5px;
    height: 5px;
    background: var(--gold);
    border-radius: 50%;
    flex-shrink: 0;
  }

  .btn-buffet {
    width: 100%;
    background: var(--gold);
    color: var(--ink);
    padding: 14px;
    border-radius: 8px;
    font-size: 15px;
    font-weight: 700;
    font-family: 'Noto Sans Thai', sans-serif;
    border: none;
    cursor: pointer;
    transition: all 0.2s;
  }

  .btn-buffet:hover {
    background: var(--gold-light);
    transform: translateY(-1px);
    box-shadow: 0 6px 20px rgba(200,149,42,0.35);
  }

  /* ─── PUBLISHER ROW ─── */
  .publisher-row {
    display: flex;
    gap: 16px;
    overflow-x: auto;
    scrollbar-width: none;
    padding: 4px 2px;
  }

  .publisher-row::-webkit-scrollbar { display: none; }

  .pub-card {
    flex-shrink: 0;
    background: var(--white);
    border: 1px solid var(--parchment-deeper);
    border-radius: 12px;
    padding: 20px 24px;
    display: flex;
    align-items: center;
    gap: 14px;
    cursor: pointer;
    transition: all 0.2s;
    min-width: 180px;
  }

  .pub-card:hover {
    border-color: var(--gold);
    box-shadow: var(--shadow-sm);
    transform: translateY(-2px);
  }

  .pub-avatar {
    width: 44px;
    height: 44px;
    border-radius: 10px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-family: 'Playfair Display', serif;
    font-size: 18px;
    font-weight: 700;
    flex-shrink: 0;
  }

  .pa-1 { background: #f7e9c5; color: #8a5c0a; }
  .pa-2 { background: #fce8ea; color: #7a1a28; }
  .pa-3 { background: #e5f0fc; color: #0c4480; }
  .pa-4 { background: #e5f7ed; color: #0a5030; }
  .pa-5 { background: #f0e8fa; color: #4a1878; }
  .pa-6 { background: #fff1e6; color: #8a3c08; }

  .pub-info {}

  .pub-name {
    font-size: 13px;
    font-weight: 600;
    color: var(--ink);
    margin-bottom: 3px;
  }

  .pub-books {
    font-size: 11px;
    color: var(--ink-faint);
  }

  /* ─── READING MODES ─── */
  .modes-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 24px;
  }

  .mode-card {
    background: var(--white);
    border: 1px solid var(--parchment-deeper);
    border-radius: 16px;
    padding: 32px 28px;
    cursor: pointer;
    transition: all 0.25s;
    position: relative;
    overflow: hidden;
  }

  .mode-card::before {
    content: '';
    position: absolute;
    bottom: -20px;
    right: -20px;
    width: 100px;
    height: 100px;
    border-radius: 50%;
    transition: all 0.3s;
    opacity: 0.06;
  }

  .mode-card.mc-1::before { background: var(--gold); }
  .mode-card.mc-2::before { background: var(--crimson); }
  .mode-card.mc-3::before { background: var(--teal); }

  .mode-card:hover {
    transform: translateY(-4px);
    box-shadow: var(--shadow-md);
    border-color: transparent;
  }

  .mode-card:hover::before {
    opacity: 0.15;
    bottom: -10px;
    right: -10px;
    width: 140px;
    height: 140px;
  }

  .mode-icon-wrap {
    width: 52px;
    height: 52px;
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 24px;
    margin-bottom: 20px;
  }

  .mi-1 { background: var(--gold-pale); }
  .mi-2 { background: #fce8ea; }
  .mi-3 { background: #e5f7ed; }

  .mode-title {
    font-size: 18px;
    font-weight: 700;
    color: var(--ink);
    margin-bottom: 10px;
  }

  .mode-desc {
    font-size: 13px;
    color: var(--ink-faint);
    line-height: 1.7;
  }

  /* ─── FOOTER ─── */
  footer {
    background: var(--ink);
    padding: 72px 60px 40px;
  }

  .footer-grid {
    max-width: 1300px;
    margin: 0 auto;
    display: grid;
    grid-template-columns: 2fr 1fr 1fr 1fr;
    gap: 60px;
    margin-bottom: 56px;
  }

  .footer-brand {}

  .footer-logo {
    display: flex;
    align-items: center;
    gap: 10px;
    margin-bottom: 20px;
  }

  .footer-logo .logo-mark {
    width: 36px;
    height: 36px;
    background: var(--gold);
    border-radius: 6px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-family: 'Playfair Display', serif;
    font-size: 20px;
    font-weight: 900;
    color: var(--ink);
  }

  .footer-logo .logo-text {
    font-family: 'Playfair Display', serif;
    font-size: 20px;
    font-weight: 700;
    color: var(--white);
  }

  .footer-logo .logo-text span { color: var(--gold-light); }

  .footer-tagline {
    font-size: 14px;
    color: rgba(255,255,255,0.35);
    line-height: 1.8;
    max-width: 280px;
    margin-bottom: 28px;
  }

  .footer-apps {
    display: flex;
    gap: 10px;
  }

  .app-btn {
    background: rgba(255,255,255,0.07);
    border: 1px solid rgba(255,255,255,0.1);
    border-radius: 8px;
    padding: 8px 14px;
    display: flex;
    align-items: center;
    gap: 8px;
    cursor: pointer;
    transition: all 0.2s;
  }

  .app-btn:hover {
    background: rgba(255,255,255,0.1);
    border-color: rgba(255,255,255,0.2);
  }

  .app-btn-icon { font-size: 18px; }

  .app-btn-text {
    display: flex;
    flex-direction: column;
  }

  .app-btn-text span:first-child {
    font-size: 9px;
    color: rgba(255,255,255,0.4);
    letter-spacing: 0.5px;
  }

  .app-btn-text span:last-child {
    font-size: 12px;
    font-weight: 500;
    color: rgba(255,255,255,0.85);
  }

  .footer-col-title {
    font-size: 13px;
    font-weight: 600;
    color: var(--gold-light);
    letter-spacing: 1px;
    text-transform: uppercase;
    margin-bottom: 20px;
  }

  .footer-links {
    list-style: none;
    display: flex;
    flex-direction: column;
    gap: 11px;
  }

  .footer-links a {
    text-decoration: none;
    font-size: 13px;
    color: rgba(255,255,255,0.38);
    transition: color 0.2s;
    display: block;
  }

  .footer-links a:hover {
    color: rgba(255,255,255,0.7);
  }

  .footer-bottom {
    max-width: 1300px;
    margin: 0 auto;
    padding-top: 28px;
    border-top: 1px solid rgba(255,255,255,0.07);
    display: flex;
    justify-content: space-between;
    align-items: center;
  }

  .footer-copy {
    font-size: 12px;
    color: rgba(255,255,255,0.25);
  }

  .footer-socials {
    display: flex;
    gap: 12px;
  }

  .social-btn {
    width: 34px;
    height: 34px;
    border-radius: 8px;
    background: rgba(255,255,255,0.06);
    border: 1px solid rgba(255,255,255,0.1);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 15px;
    cursor: pointer;
    transition: all 0.2s;
    text-decoration: none;
    color: rgba(255,255,255,0.5);
  }

  .social-btn:hover {
    background: rgba(255,255,255,0.12);
    color: var(--gold-light);
  }

  /* ─── PROMO BAND ─── */
  .promo-band {
    background: var(--gold);
    padding: 18px 60px;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 20px;
  }

  .promo-text {
    font-size: 14px;
    font-weight: 600;
    color: var(--ink);
  }

  .promo-link {
    font-size: 13px;
    font-weight: 700;
    color: var(--ink);
    text-decoration: underline;
    cursor: pointer;
    opacity: 0.7;
    transition: opacity 0.2s;
  }

  .promo-link:hover { opacity: 1; }

  /* ─── ANIMATIONS ─── */
  @keyframes fadeInUp {
    from { opacity: 0; transform: translateY(24px); }
    to { opacity: 1; transform: translateY(0); }
  }

  .fade-up {
    animation: fadeInUp 0.7s ease both;
  }

  .delay-1 { animation-delay: 0.15s; }
  .delay-2 { animation-delay: 0.3s; }
  .delay-3 { animation-delay: 0.45s; }
  .delay-4 { animation-delay: 0.6s; }

  /* ─── DIVIDER ORNAMENT ─── */
  .divider {
    display: flex;
    align-items: center;
    gap: 16px;
    margin: 8px 0;
  }

  .divider-line {
    flex: 1;
    height: 1px;
    background: var(--parchment-deeper);
  }

  .divider-ornament {
    color: var(--gold);
    font-size: 14px;
    letter-spacing: 4px;
  }
</style>
</head>
<body>

<!-- PROMO BAND -->
<div class="promo-band">
  <span class="promo-text">✦ สมัครบุฟเฟต์วันนี้ รับฟรีอีบุ๊ก 3 เล่มทันที ✦</span>
  <span class="promo-link">ดูรายละเอียด →</span>
</div>

<!-- NAVBAR -->
<nav>
  <a href="#" class="nav-logo">
    <div class="logo-mark">N</div>
    <span class="logo-text">Novel<span>Verse</span></span>
  </a>

  <ul class="nav-links">
    <li><a href="#" class="active">หน้าแรก</a></li>
    <li><a href="#">นิยาย</a></li>
    <li><a href="#">การ์ตูน</a></li>
    <li><a href="#">หนังสือเสียง</a></li>
    <li><a href="#">บุฟเฟต์</a></li>
    <li><a href="#">โปรโมชัน</a></li>
  </ul>

  <div class="nav-actions">
    <div class="search-bar">
      <svg width="14" height="14" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/></svg>
      <input type="text" placeholder="ค้นหาชื่อหนังสือ, ผู้แต่ง...">
    </div>
    <button class="btn-ghost">เข้าสู่ระบบ</button>
    <button class="btn-primary">สมัครสมาชิก</button>
  </div>
</nav>

<!-- HERO -->
<section class="hero">
  <div class="hero-bg-pattern"></div>
  <div class="hero-glow"></div>
  <div class="hero-glow-2"></div>

  <div class="hero-content">
    <div class="hero-left">
      <div class="hero-tag fade-up">ร้านอีบุ๊กยกระดับวงการนิยายไทย</div>

      <h1 class="hero-title fade-up delay-1">
        อ่านทุกเรื่องราว
        <span class="highlight">ที่ใจคุณต้องการ</span>
      </h1>

      <p class="hero-desc fade-up delay-2">
        นิยายไทย นิยายแปล การ์ตูน และหนังสือเสียงกว่า 500,000 เล่ม
        รออยู่ที่ปลายนิ้วของคุณ พร้อมระบบบุฟเฟต์อ่านไม่อั้น
      </p>

      <div class="hero-cta fade-up delay-3">
        <button class="btn-hero">
          <svg width="16" height="16" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2.5"><path d="M12 2L2 7l10 5 10-5-10-5zM2 17l10 5 10-5M2 12l10 5 10-5"/></svg>
          เริ่มอ่านฟรี
        </button>
        <button class="btn-hero-outline">
          <svg width="16" height="16" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><polygon points="5,3 19,12 5,21"/></svg>
          ดูบุฟเฟต์
        </button>
      </div>

      <div class="hero-stats fade-up delay-4">
        <div class="stat-item">
          <div class="stat-num">500K+</div>
          <div class="stat-label">อีบุ๊กทั้งหมด</div>
        </div>
        <div class="stat-item">
          <div class="stat-num">2M+</div>
          <div class="stat-label">นักอ่านที่ใช้งาน</div>
        </div>
        <div class="stat-item">
          <div class="stat-num">1,200+</div>
          <div class="stat-label">สำนักพิมพ์</div>
        </div>
      </div>
    </div>

    <div class="hero-right">
      <div class="book-display">
        <!-- Book covers -->
        <div class="book-card book-left">
          <div class="cover cover-2">
            <div class="cover-deco">
              <div class="cover-deco-line"></div>
              <div class="cover-deco-dot"></div>
              <div class="cover-deco-line"></div>
            </div>
            <div class="cover-title">ปมแห่งเสน่หา<div class="cover-author">นิยายแปลจีน</div></div>
          </div>
        </div>

        <div class="book-card book-right">
          <div class="cover cover-4">
            <div class="cover-deco">
              <div class="cover-deco-line"></div>
              <div class="cover-deco-dot"></div>
              <div class="cover-deco-line"></div>
            </div>
            <div class="cover-title">พรหมลิขิตรัก<div class="cover-author">นิยายไทย</div></div>
          </div>
        </div>

        <div class="book-card book-top">
          <div class="cover cover-5">
            <div class="cover-deco">
              <div class="cover-deco-line"></div>
              <div class="cover-deco-dot"></div>
            </div>
            <div class="cover-title">นักสืบเงา<div class="cover-author">สยองขวัญ</div></div>
          </div>
        </div>

        <div class="book-card book-bot">
          <div class="cover cover-3">
            <div class="cover-deco">
              <div class="cover-deco-line"></div>
              <div class="cover-deco-dot"></div>
            </div>
            <div class="cover-title">เปลวไฟฤดูใบไม้ร่วง</div>
          </div>
        </div>

        <div class="book-card book-main">
          <div class="cover cover-1">
            <div class="cover-deco">
              <div class="cover-deco-line"></div>
              <div class="cover-deco-dot"></div>
              <div class="cover-deco-line"></div>
            </div>
            <div class="cover-title">
              จันทร์เจ้าขา อย่าไปไหน
              <div class="cover-author">วรินทร์ สมบูรณ์ชัย</div>
            </div>
          </div>
        </div>

        <div class="floating-badge">🔥 ขายดีอันดับ 1</div>
        <div class="floating-badge-2">📚 อัปเดตใหม่ทุกวัน</div>
      </div>
    </div>
  </div>
</section>

<!-- GENRE STRIP -->
<div class="genre-strip">
  <div class="genre-scroll">
    <div class="genre-item active"><span class="genre-icon">📖</span>ทั้งหมด</div>
    <div class="genre-item"><span class="genre-icon">💕</span>โรแมนซ์</div>
    <div class="genre-item"><span class="genre-icon">🗡️</span>แฟนตาซี</div>
    <div class="genre-item"><span class="genre-icon">🔍</span>สืบสวน</div>
    <div class="genre-item"><span class="genre-icon">👻</span>สยองขวัญ</div>
    <div class="genre-item"><span class="genre-icon">🌸</span>ชีวิต</div>
    <div class="genre-item"><span class="genre-icon">⚔️</span>แอคชัน</div>
    <div class="genre-item"><span class="genre-icon">🎭</span>ดราม่า</div>
    <div class="genre-item"><span class="genre-icon">🌌</span>ไซไฟ</div>
    <div class="genre-item"><span class="genre-icon">🐉</span>จีน</div>
    <div class="genre-item"><span class="genre-icon">🗾</span>ญี่ปุ่น</div>
    <div class="genre-item"><span class="genre-icon">🌏</span>เกาหลี</div>
  </div>
</div>

<!-- BESTSELLERS -->
<div class="section">
  <div class="section-header">
    <div>
      <div class="section-label">✦ ยอดนิยม</div>
      <h2 class="section-title">ขายดีประจำสัปดาห์</h2>
    </div>
    <a href="#" class="section-link">ดูทั้งหมด →</a>
  </div>

  <div class="book-grid">
    <!-- Book 1 -->
    <div class="book-item">
      <div class="book-cover-wrap">
        <div class="book-cover-inner bc-1">
          <div class="cover-meta">
            <div class="title">รักในม่านหมอก</div>
            <div class="author">กัลยา รัตนกุล</div>
          </div>
        </div>
        <span class="book-badge badge-hot">HOT</span>
      </div>
      <div class="book-info">
        <div class="book-title">รักในม่านหมอก</div>
        <div class="book-author">กัลยา รัตนกุล</div>
        <div class="book-footer">
          <div><span class="book-price">฿89</span><span class="book-price-old">฿120</span></div>
          <div class="book-rating"><span class="star">★</span> 4.8</div>
        </div>
      </div>
    </div>

    <!-- Book 2 -->
    <div class="book-item">
      <div class="book-cover-wrap">
        <div class="book-cover-inner bc-2">
          <div class="cover-meta">
            <div class="title">เจ้าชายมังกรฟ้า</div>
            <div class="author">นิยายจีนแปล</div>
          </div>
        </div>
        <span class="book-badge badge-new">NEW</span>
      </div>
      <div class="book-info">
        <div class="book-title">เจ้าชายมังกรฟ้า</div>
        <div class="book-author">แปลโดย ดวงใจ ศรีสมบูรณ์</div>
        <div class="book-footer">
          <span class="book-price">฿129</span>
          <div class="book-rating"><span class="star">★</span> 4.9</div>
        </div>
      </div>
    </div>

    <!-- Book 3 -->
    <div class="book-item">
      <div class="book-cover-wrap">
        <div class="book-cover-inner bc-3">
          <div class="cover-meta">
            <div class="title">บ้านแห่งความลับ</div>
            <div class="author">ชัชฎา วิวัฒน์</div>
          </div>
        </div>
        <span class="book-badge badge-hot">HOT</span>
      </div>
      <div class="book-info">
        <div class="book-title">บ้านแห่งความลับ</div>
        <div class="book-author">ชัชฎา วิวัฒน์</div>
        <div class="book-footer">
          <span class="book-price">฿99</span>
          <div class="book-rating"><span class="star">★</span> 4.7</div>
        </div>
      </div>
    </div>

    <!-- Book 4 -->
    <div class="book-item">
      <div class="book-cover-wrap">
        <div class="book-cover-inner bc-4">
          <div class="cover-meta">
            <div class="title">สวรรค์ชั้นเจ็ด</div>
            <div class="author">ปิยวัฒน์ มั่นคง</div>
          </div>
        </div>
        <span class="book-badge badge-free">ฟรี</span>
      </div>
      <div class="book-info">
        <div class="book-title">สวรรค์ชั้นเจ็ด</div>
        <div class="book-author">ปิยวัฒน์ มั่นคง</div>
        <div class="book-footer">
          <span class="book-price free">ฟรี</span>
          <div class="book-rating"><span class="star">★</span> 4.6</div>
        </div>
      </div>
    </div>

    <!-- Book 5 -->
    <div class="book-item">
      <div class="book-cover-wrap">
        <div class="book-cover-inner bc-5">
          <div class="cover-meta">
            <div class="title">พิษรักราตรี</div>
            <div class="author">อรพิณ ทองสุข</div>
          </div>
        </div>
        <span class="book-badge badge-sale">-30%</span>
      </div>
      <div class="book-info">
        <div class="book-title">พิษรักราตรี</div>
        <div class="book-author">อรพิณ ทองสุข</div>
        <div class="book-footer">
          <div><span class="book-price">฿70</span><span class="book-price-old">฿99</span></div>
          <div class="book-rating"><span class="star">★</span> 4.9</div>
        </div>
      </div>
    </div>
  </div>
</div>

<!-- DIVIDER -->
<div class="section" style="padding-top:0; padding-bottom:0;">
  <div class="divider">
    <div class="divider-line"></div>
    <div class="divider-ornament">✦ ✦ ✦</div>
    <div class="divider-line"></div>
  </div>
</div>

<!-- FEATURED BOOK OF THE MONTH -->
<div class="featured-bg">
  <div class="featured-inner">
    <div class="featured-book">
      <div class="featured-book-cover">
        <div class="fc-main">
          <div class="fc-ornament">
            <div class="fc-line"></div>
            <div class="fc-dot"></div>
            <div class="fc-line"></div>
          </div>
          <div class="fc-content">
            <div class="fc-title">คืนดาวฤกษ์ แห่งสองฤดูกาล</div>
            <div class="fc-author">✦ สุภาพร วิชัยดิษฐ์ ✦</div>
          </div>
        </div>
      </div>
      <div class="shadow-book-wrap"></div>
    </div>

    <div class="featured-content">
      <div class="featured-genre-tag">หนังสือประจำเดือน</div>
      <h2 class="featured-title">คืนดาวฤกษ์<br>แห่งสองฤดูกาล</h2>
      <p class="featured-desc">
        เรื่องราวของหญิงสาวที่ต้องเลือกระหว่างความรักและชะตากรรม
        ในยามที่ฤดูกาลสองขั้วปะทะกัน และดาวฤกษ์กำลังจะสูญพันธุ์
        นิยายรางวัล SEA Write Award ประจำปี 2568
      </p>

      <div class="featured-meta">
        <div class="meta-item">
          <span class="meta-label">ผู้แต่ง</span>
          <span class="meta-value">สุภาพร วิชัยดิษฐ์</span>
        </div>
        <div class="meta-item">
          <span class="meta-label">หมวดหมู่</span>
          <span class="meta-value">โรแมนซ์ • แฟนตาซี</span>
        </div>
        <div class="meta-item">
          <span class="meta-label">คะแนน</span>
          <span class="meta-value" style="color: var(--gold-light);">★ 4.97 / 5.0</span>
        </div>
      </div>

      <div class="featured-actions">
        <button class="btn-read">ซื้อ ฿149 →</button>
        <button class="btn-wishlist">
          <svg width="14" height="14" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"/></svg>
          เพิ่ม Wishlist
        </button>
      </div>
    </div>
  </div>
</div>

<!-- CATEGORIES -->
<div class="section">
  <div class="section-header">
    <div>
      <div class="section-label">✦ หมวดหมู่</div>
      <h2 class="section-title">เลือกตามแนวที่ชอบ</h2>
    </div>
  </div>

  <div class="cat-grid">
    <div class="cat-card cat-bg-1">
      <span class="cat-icon">💕</span>
      <div class="cat-name">โรแมนซ์</div>
      <div class="cat-count">82,450 เล่ม</div>
    </div>
    <div class="cat-card cat-bg-2">
      <span class="cat-icon">👻</span>
      <div class="cat-name">สยองขวัญ</div>
      <div class="cat-count">31,220 เล่ม</div>
    </div>
    <div class="cat-card cat-bg-3">
      <span class="cat-icon">🗡️</span>
      <div class="cat-name">แฟนตาซี</div>
      <div class="cat-count">55,840 เล่ม</div>
    </div>
    <div class="cat-card cat-bg-4">
      <span class="cat-icon">🔍</span>
      <div class="cat-name">สืบสวน</div>
      <div class="cat-count">24,670 เล่ม</div>
    </div>
    <div class="cat-card cat-bg-5">
      <span class="cat-icon">🌸</span>
      <div class="cat-name">ชีวิตและครอบครัว</div>
      <div class="cat-count">43,100 เล่ม</div>
    </div>
    <div class="cat-card cat-bg-6">
      <span class="cat-icon">🐉</span>
      <div class="cat-name">นิยายจีน</div>
      <div class="cat-count">98,330 เล่ม</div>
    </div>
  </div>
</div>

<!-- NEW RELEASES -->
<div class="section" style="padding-top: 0;">
  <div class="section-header">
    <div>
      <div class="section-label">✦ ล่าสุด</div>
      <h2 class="section-title">มาใหม่สัปดาห์นี้</h2>
    </div>
    <a href="#" class="section-link">ดูทั้งหมด →</a>
  </div>

  <div class="book-grid">
    <div class="book-item">
      <div class="book-cover-wrap">
        <div class="book-cover-inner bc-6">
          <div class="cover-meta"><div class="title">แสงดาวในใจฉัน</div><div class="author">มณีรัตน์</div></div>
        </div>
        <span class="book-badge badge-new">NEW</span>
      </div>
      <div class="book-info">
        <div class="book-title">แสงดาวในใจฉัน</div>
        <div class="book-author">มณีรัตน์ พงษ์ไพบูลย์</div>
        <div class="book-footer">
          <span class="book-price">฿99</span>
          <div class="book-rating"><span class="star">★</span> 4.8</div>
        </div>
      </div>
    </div>

    <div class="book-item">
      <div class="book-cover-wrap">
        <div class="book-cover-inner bc-7">
          <div class="cover-meta"><div class="title">จักรวาลนักเดินทาง</div><div class="author">ไซไฟ</div></div>
        </div>
        <span class="book-badge badge-new">NEW</span>
      </div>
      <div class="book-info">
        <div class="book-title">จักรวาลนักเดินทาง</div>
        <div class="book-author">วิชัย ทรงศิริ</div>
        <div class="book-footer">
          <span class="book-price">฿119</span>
          <div class="book-rating"><span class="star">★</span> 4.7</div>
        </div>
      </div>
    </div>

    <div class="book-item">
      <div class="book-cover-wrap">
        <div class="book-cover-inner bc-8">
          <div class="cover-meta"><div class="title">ดอกทองลมหนาว</div><div class="author">นิยายไทย</div></div>
        </div>
        <span class="book-badge badge-new">NEW</span>
      </div>
      <div class="book-info">
        <div class="book-title">ดอกทองลมหนาว</div>
        <div class="book-author">ศิริพร วงษ์ประเสริฐ</div>
        <div class="book-footer">
          <div><span class="book-price">฿85</span><span class="book-price-old">฿120</span></div>
          <div class="book-rating"><span class="star">★</span> 4.5</div>
        </div>
      </div>
    </div>

    <div class="book-item">
      <div class="book-cover-wrap">
        <div class="book-cover-inner bc-9">
          <div class="cover-meta"><div class="title">ราชันย์ป่าลึก</div><div class="author">แอคชัน</div></div>
        </div>
        <span class="book-badge badge-new">NEW</span>
      </div>
      <div class="book-info">
        <div class="book-title">ราชันย์ป่าลึก</div>
        <div class="book-author">ธนพงษ์ สมพงษ์</div>
        <div class="book-footer">
          <span class="book-price">฿109</span>
          <div class="book-rating"><span class="star">★</span> 4.6</div>
        </div>
      </div>
    </div>

    <div class="book-item">
      <div class="book-cover-wrap">
        <div class="book-cover-inner bc-10">
          <div class="cover-meta"><div class="title">หัวใจในกำมือหิน</div><div class="author">โรแมนซ์</div></div>
        </div>
        <span class="book-badge badge-new">NEW</span>
      </div>
      <div class="book-info">
        <div class="book-title">หัวใจในกำมือหิน</div>
        <div class="book-author">ลลิตา ขาวสุด</div>
        <div class="book-footer">
          <span class="book-price free">ฟรี</span>
          <div class="book-rating"><span class="star">★</span> 4.9</div>
        </div>
      </div>
    </div>
  </div>
</div>

<!-- BUFFET CTA -->
<div class="buffet-section">
  <div class="buffet-inner">
    <div>
      <h2 class="buffet-title">อ่านไม่อั้น<br><span>ด้วยระบบบุฟเฟต์</span></h2>
      <p class="buffet-desc">
        เข้าถึงนิยายและอีบุ๊กกว่า 200,000 เล่มในราคาเดียว
        ไม่จำกัดจำนวน ไม่มีค่าใช้จ่ายเพิ่มเติม
      </p>
      <div class="buffet-features">
        <div class="buffet-feature">
          <div class="feature-check">✓</div>
          อ่านนิยายบุฟเฟต์ได้ไม่จำกัด
        </div>
        <div class="buffet-feature">
          <div class="feature-check">✓</div>
          ดาวน์โหลดเพื่ออ่านออฟไลน์
        </div>
        <div class="buffet-feature">
          <div class="feature-check">✓</div>
          รองรับทุกอุปกรณ์ iOS, Android, Web
        </div>
        <div class="buffet-feature">
          <div class="feature-check">✓</div>
          อัปเดตนิยายใหม่ทุกวัน
        </div>
      </div>
    </div>

    <div class="buffet-price-card">
      <div class="price-period">รายเดือน</div>
      <div class="price-num"><span class="price-unit">฿</span>99</div>
      <div class="price-currency">ต่อเดือน</div>
      <div class="price-divider"></div>
      <ul class="price-perks">
        <li><div class="perk-dot"></div>นิยายบุฟเฟต์ 200,000+ เล่ม</li>
        <li><div class="perk-dot"></div>อ่านได้ 3 อุปกรณ์พร้อมกัน</li>
        <li><div class="perk-dot"></div>ดาวน์โหลดออฟไลน์ไม่จำกัด</li>
        <li><div class="perk-dot"></div>ยกเลิกได้ทุกเมื่อ</li>
      </ul>
      <button class="btn-buffet">สมัครบุฟเฟต์ทันที →</button>
    </div>
  </div>
</div>

<!-- PUBLISHERS -->
<div class="section">
  <div class="section-header">
    <div>
      <div class="section-label">✦ สำนักพิมพ์</div>
      <h2 class="section-title">พันธมิตรชั้นนำ</h2>
    </div>
    <a href="#" class="section-link">ดูสำนักพิมพ์ทั้งหมด →</a>
  </div>

  <div class="publisher-row">
    <div class="pub-card">
      <div class="pub-avatar pa-1">N</div>
      <div class="pub-info">
        <div class="pub-name">นานมีบุ๊คส์</div>
        <div class="pub-books">12,450 เล่ม</div>
      </div>
    </div>
    <div class="pub-card">
      <div class="pub-avatar pa-2">S</div>
      <div class="pub-info">
        <div class="pub-name">สยามอินเตอร์</div>
        <div class="pub-books">8,320 เล่ม</div>
      </div>
    </div>
    <div class="pub-card">
      <div class="pub-avatar pa-3">A</div>
      <div class="pub-info">
        <div class="pub-name">แสงดาว</div>
        <div class="pub-books">5,670 เล่ม</div>
      </div>
    </div>
    <div class="pub-card">
      <div class="pub-avatar pa-4">B</div>
      <div class="pub-info">
        <div class="pub-name">บลูมัน</div>
        <div class="pub-books">7,100 เล่ม</div>
      </div>
    </div>
    <div class="pub-card">
      <div class="pub-avatar pa-5">P</div>
      <div class="pub-info">
        <div class="pub-name">ประพันธ์สาส์น</div>
        <div class="pub-books">9,880 เล่ม</div>
      </div>
    </div>
    <div class="pub-card">
      <div class="pub-avatar pa-6">D</div>
      <div class="pub-info">
        <div class="pub-name">ดีเอ็มจี</div>
        <div class="pub-books">4,230 เล่ม</div>
      </div>
    </div>
    <div class="pub-card">
      <div class="pub-avatar pa-1">R</div>
      <div class="pub-info">
        <div class="pub-name">เรดเวฟ</div>
        <div class="pub-books">3,540 เล่ม</div>
      </div>
    </div>
    <div class="pub-card">
      <div class="pub-avatar pa-3">M</div>
      <div class="pub-info">
        <div class="pub-name">มีเดียพับ</div>
        <div class="pub-books">6,770 เล่ม</div>
      </div>
    </div>
  </div>
</div>

<!-- READING MODES -->
<div class="section" style="padding-top: 0;">
  <div class="section-header">
    <div>
      <div class="section-label">✦ วิธีอ่าน</div>
      <h2 class="section-title">อ่านได้ทุกที่ ทุกเวลา</h2>
    </div>
  </div>

  <div class="modes-grid">
    <div class="mode-card mc-1">
      <div class="mode-icon-wrap mi-1">📱</div>
      <div class="mode-title">แอปมือถือ</div>
      <div class="mode-desc">ดาวน์โหลดแอป NovelVerse บน iOS และ Android อ่านออฟไลน์ได้ ปรับขนาดตัวอักษรและโหมดกลางคืน</div>
    </div>
    <div class="mode-card mc-2">
      <div class="mode-icon-wrap mi-2">💻</div>
      <div class="mode-title">เว็บเบราว์เซอร์</div>
      <div class="mode-desc">อ่านผ่านเว็บไซต์ได้โดยตรง ไม่ต้องติดตั้งแอป รองรับทุกอุปกรณ์ ซิงค์ตำแหน่งอ่านอัตโนมัติ</div>
    </div>
    <div class="mode-card mc-3">
      <div class="mode-icon-wrap mi-3">🎧</div>
      <div class="mode-title">หนังสือเสียง</div>
      <div class="mode-desc">ฟังนิยายเสียงระหว่างเดินทาง อ่านโดยนักพากย์มืออาชีพ รองรับความเร็วการเล่น 0.5x ถึง 2.0x</div>
    </div>
  </div>
</div>

<!-- FOOTER -->
<footer>
  <div class="footer-grid">
    <div class="footer-brand">
      <div class="footer-logo">
        <div class="logo-mark">N</div>
        <div class="logo-text">Novel<span>Verse</span></div>
      </div>
      <p class="footer-tagline">
        ร้านอีบุ๊กที่ยกระดับวงการนิยายไทย<br>
        ด้วยอีบุ๊กกว่า 500,000 เล่มและนักอ่านกว่า 2 ล้านคน
      </p>
      <div class="footer-apps">
        <div class="app-btn">
          <span class="app-btn-icon">🍎</span>
          <div class="app-btn-text">
            <span>Download on the</span>
            <span>App Store</span>
          </div>
        </div>
        <div class="app-btn">
          <span class="app-btn-icon">▶</span>
          <div class="app-btn-text">
            <span>Get it on</span>
            <span>Google Play</span>
          </div>
        </div>
      </div>
    </div>

    <div>
      <div class="footer-col-title">ร้านหนังสือ</div>
      <ul class="footer-links">
        <li><a href="#">นิยายทั้งหมด</a></li>
        <li><a href="#">การ์ตูน</a></li>
        <li><a href="#">หนังสือเสียง</a></li>
        <li><a href="#">หนังสือเด็ก</a></li>
        <li><a href="#">หนังสือเรียน</a></li>
        <li><a href="#">โปรโมชัน</a></li>
      </ul>
    </div>

    <div>
      <div class="footer-col-title">บริการ</div>
      <ul class="footer-links">
        <li><a href="#">สมัครบุฟเฟต์</a></li>
        <li><a href="#">สมัครขายอีบุ๊ก</a></li>
        <li><a href="#">วิธีการใช้งาน</a></li>
        <li><a href="#">เติมเครดิต</a></li>
        <li><a href="#">Gift Code</a></li>
        <li><a href="#">ส่วนลดพิเศษ</a></li>
      </ul>
    </div>

    <div>
      <div class="footer-col-title">เกี่ยวกับเรา</div>
      <ul class="footer-links">
        <li><a href="#">เกี่ยวกับ NovelVerse</a></li>
        <li><a href="#">ร่วมงานกับเรา</a></li>
        <li><a href="#">ข่าวสารและกิจกรรม</a></li>
        <li><a href="#">ติดต่อเรา</a></li>
        <li><a href="#">นโยบายความเป็นส่วนตัว</a></li>
        <li><a href="#">เงื่อนไขการใช้งาน</a></li>
      </ul>
    </div>
  </div>

  <div class="footer-bottom">
    <div class="footer-copy">© 2568 NovelVerse Co., Ltd. สงวนลิขสิทธิ์ทุกประการ</div>
    <div class="footer-socials">
      <a href="#" class="social-btn">f</a>
      <a href="#" class="social-btn">in</a>
      <a href="#" class="social-btn">tw</a>
      <a href="#" class="social-btn">yt</a>
    </div>
  </div>
</footer>

<script>
  // Genre filter interaction
  document.querySelectorAll('.genre-item').forEach(item => {
    item.addEventListener('click', () => {
      document.querySelectorAll('.genre-item').forEach(i => i.classList.remove('active'));
      item.classList.add('active');
    });
  });

  // Book hover shimmer effect
  document.querySelectorAll('.book-item').forEach(book => {
    book.addEventListener('mouseenter', function() {
      this.style.transition = 'transform 0.2s cubic-bezier(0.34, 1.56, 0.64, 1)';
    });
  });

  // Intersection observer for fade-in
  const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        entry.target.style.opacity = '1';
        entry.target.style.transform = 'translateY(0)';
      }
    });
  }, { threshold: 0.1 });

  document.querySelectorAll('.book-item, .cat-card, .mode-card, .pub-card').forEach(el => {
    el.style.opacity = '0';
    el.style.transform = 'translateY(20px)';
    el.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
    observer.observe(el);
  });
</script>

</body>
</html>
