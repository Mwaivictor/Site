# Kevak Properties — Luxury Real Estate Website

A complete, production-ready luxury real estate website for **Kevak Properties**, built with pure HTML5 + CSS3. Zero frameworks. Zero dependencies. Open in any browser.

---

## Projects Featured

| Development | Location | Starting Price | Unit Types |
|---|---|---|---|
| **Golden Mansion** | 22 Muthithi Rd, Westlands | KES 7.8M | 1BR, 2BR, Duplex |
| **Marina Bay Phase 3** | Westlands, Nairobi | KES 5.9M | Studio, 1BR, 2BR, 3BR+DSQ, 4BR+DSQ |
| **Mogotio Oasis** | Mogotio Rd, Westlands | KES 6M | Studio, 1BR, 2BR, 3BR |

---

## File Structure

```
kevak-platform/
├── index.html                          ← Homepage (project hub)
├── styles.css                          ← Global luxury design system
├── projects/
│   ├── golden-mansion.html             ← Golden Mansion project page
│   ├── marina-bay-phase-3.html         ← Marina Bay Phase 3 project page
│   └── mogotio-oasis.html             ← Mogotio Oasis project page
├── units/
│   ├── golden-mansion-units.html       ← Golden Mansion all unit specs
│   ├── marina-units.html               ← Marina Bay all unit specs
│   └── mogotio-units.html             ← Mogotio Oasis all unit specs
├── pricing/
│   ├── golden-mansion-pricing.html     ← Golden Mansion floor-by-floor pricing
│   ├── marina-pricing.html             ← Marina Bay floor-by-floor pricing
│   └── mogotio-pricing.html           ← Mogotio Oasis pricing table
└── assets/
    ├── images/
    │   ├── golden-mansion/             ← Golden Mansion property images
    │   ├── marina-bay-phase-3/         ← Marina Bay property images
    │   └── mogotio-oasis/             ← Mogotio Oasis property images
    ├── videos/                         ← Property video assets (optional)
    └── icons/                          ← Icon assets (optional)
```

---

## Design System

### Colours
| Token | Hex | Usage |
|---|---|---|
| `--navy` | `#293448` | Primary brand colour, nav, dark sections |
| `--navy-deep` | `#0B1B2B` | Deep backgrounds, hero overlays |
| `--gold` | `#C8A24A` | Luxury accents, highlights, duplex tags |
| `--green` | `#89C443` | WhatsApp CTAs, primary buttons |
| `--white` | `#FFFFFF` | Card backgrounds, text on dark |
| `--off-white` | `#F7F8FA` | Section backgrounds, spec tiles |

### Typography
- **Headings:** Cormorant Garamond (300, 400, 500, 600, 700) — Google Fonts
- **Body:** Inter (300, 400, 500, 600, 700) — Google Fonts

---

## Features

### Conversion Funnel
- Sticky WhatsApp FAB on every page (bottom-right, animated pulse)
- WhatsApp CTA in navigation (desktop)
- WhatsApp buttons in every unit card, pricing row, and section CTA
- Pre-filled WhatsApp messages include **project name** and **unit type** for qualified lead context
- Scarcity banners on every project page

### UX & Design
- Transparent-to-solid navigation on scroll
- Full-screen mobile hamburger menu
- Cinematic hero sections with Ken Burns zoom effect
- Scroll-reveal animations (IntersectionObserver)
- FAQ accordion with smooth expand/collapse
- Bilingual FAQ on Golden Mansion page (English + Chinese)

### Responsive
- 3-column grid → 2-col → 1-col (mobile)
- Pricing tables hidden on mobile, replaced with FAQ accordion
- Touch-optimised buttons and spacing
- Hero sections use `min-height: 100svh` on mobile

### Performance
- Zero JS frameworks (vanilla only)
- CSS custom properties for design tokens
- `loading="lazy"` on all images
- `onerror` fallbacks on all image tags (no broken images)
- Google Fonts with `preconnect` hints

---

## Customisation

### Update WhatsApp Number
Replace all instances of `254700000000` with your actual WhatsApp number (country code + number, no + or spaces):
```
Find: 254700000000
Replace: 254XXXXXXXXX
```

### Add Property Images
Place images in the corresponding `assets/images/[project]/` folder using the naming convention:
- `golden_a1_livingroom_01.jpg`
- `golden_exterior_night_01.jpg`
- `marina_exterior_skyline_01.jpg`
- `mogotio_pool_day_01.jpg`

Images referenced in code will display automatically. Fallback placeholders show if images are missing.

### Update Pricing
Edit pricing values directly in the relevant `pricing/` HTML files. Tables use `class="price-col"` for green price highlighting.

### Update Contact Details
Search and replace:
- `info@kevakproperties.com` → your email
- `+254 700 000 000` → your phone number
- `Westlands, Nairobi, Kenya` → specific office address

---

## Browser Support
- Chrome 90+ ✓
- Firefox 90+ ✓
- Safari 14+ ✓
- Edge 90+ ✓
- Mobile Safari iOS 14+ ✓
- Chrome Android 90+ ✓

---

## Deployment

This is a pure static website. Deploy to any static host:
- **Netlify** — drag and drop the `kevak-platform/` folder
- **Vercel** — `vercel --prod` in the `kevak-platform/` directory
- **GitHub Pages** — push to a repo and enable Pages
- **Cpanel/shared hosting** — upload via FTP to `public_html/`
- **AWS S3** — upload as static website

No build step required. Open `index.html` directly in a browser for local preview.

---


