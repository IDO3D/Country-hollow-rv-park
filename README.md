# Universe Production — Premium Apparel Manufacturing

A production-grade scrollytelling website for high-end apparel production and printing excellence. Built with Next.js, React 19, Framer Motion, and Tailwind CSS.

## Design Philosophy

**Apple × Airbnb**
- **Apple**: Precision, restraint, typography, motion polish
- **Airbnb**: Warmth, storytelling, product-as-hero, human craft

The site feels quietly powerful, tactile, premium, and engineered.

## Features

### 🎬 Core Components

1. **Apple-Grade Hero** — Fullscreen scrollytelling intro with physics-based motion
2. **Product Showcase** — Editorial grid with glassmorphism detail panels
3. **Infinite Partner Ribbon** — Seamless marquee of partner logos
4. **The Process** — Vertical scrollytelling journey through production steps
5. **Premium Footer** — Complete footer with links and social integration

### 🎨 Design System

- **Typography**: Inter/SF-style hierarchy with precise sizing
- **Motion**: Physics-based animations (Framer Motion springs)
- **Color**: Minimal palette (white, black, subtle grays)
- **Spacing**: Generous whitespace, clamp-based responsive sizing
- **Effects**: Glassmorphism used sparingly for metadata

### ⚡ Performance

- Target 60fps animations
- GPU-accelerated transforms
- Scroll-linked animations with `useScroll` and `useTransform`
- Lazy-loaded images and videos
- Mobile-optimized (respects prefers-reduced-motion)

### 📱 Responsive & Accessible

- Mobile: Disabled parallax, static imagery fallback
- Tablet & Desktop: Full visual experience
- TV: Max-width container at 1920px
- Accessibility: WCAG compliant, motion preferences respected

## Technology Stack

- **Framework**: Next.js 15 (App Router)
- **React**: React 19
- **Styling**: Tailwind CSS v3
- **Animation**: Framer Motion 11
- **Language**: TypeScript

## Getting Started

### Prerequisites

- Node.js 18+ 
- npm or pnpm

### Installation

```bash
# Install dependencies
npm install
# or
pnpm install
```

### Development

```bash
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) in your browser.

The app supports hot-reload — changes will reflect immediately.

### Production Build

```bash
npm run build
npm start
```

## Project Structure

```
universe-production/
├── app/
│   ├── layout.tsx           # Root layout with metadata
│   ├── page.tsx             # Main page (all sections)
│   └── globals.css          # Global styles & animations
├── components/
│   ├── hero.tsx             # Hero section with video & scroll effects
│   ├── product-showcase.tsx # Product grid with cards
│   ├── partner-ribbon.tsx   # Infinite marquee of partners
│   ├── process-section.tsx  # Process steps with scroll progress
│   └── footer.tsx           # Footer with navigation
├── package.json
├── tailwind.config.js
├── next.config.js
├── postcss.config.js
└── README.md
```

## Motion & Animation

### Scroll-Linked Animations

```typescript
const { scrollY } = useScroll();
const opacity = useTransform(scrollY, [0, 400], [1, 0]);
```

### Spring Physics (Default)

```typescript
stiffness: 100
damping: 30
```

All transitions feel natural and damped, never snappy.

### Key Animation Patterns

- **Fade + Scale**: Hero headline shrinks as you scroll
- **Parallax**: Background moves slower than foreground
- **Stagger**: Components enter in sequence
- **Hover States**: Subtle 3D transforms on product cards
- **Progress Indicators**: Visual feedback during process steps

## Customization

### Content

All content is stored in component files for easy editing:
- Hero headline in `components/hero.tsx`
- Products in `components/product-showcase.tsx`
- Process steps in `components/process-section.tsx`
- Partners in `components/partner-ribbon.tsx`

### Colors

Update Tailwind config in `tailwind.config.js`:

```javascript
theme: {
  extend: {
    colors: {
      primary: '#000000',
      secondary: '#ffffff',
      // ... add your colors
    },
  },
}
```

### Typography

Install custom fonts in `app/globals.css`:

```css
@import url('https://rsms.me/inter/inter.css');
```

Then update in `tailwind.config.js`:

```javascript
fontFamily: {
  inter: ['Inter', 'system-ui', 'sans-serif'],
}
```

### Videos

Replace video sources in components:

```typescript
<video src="your-video-url.mp4" autoPlay muted loop />
```

## Browser Support

- Chrome/Edge: Latest 2 versions
- Firefox: Latest 2 versions
- Safari: 15+
- Mobile: iOS 15+, Android 12+

## Performance Tips

1. **Images**: Use optimized WebP format
2. **Videos**: Keep under 10MB, use H.264 codec
3. **Fonts**: Limit to 1-2 weights (Light 300, Regular 400)
4. **Animations**: Monitor with Chrome DevTools Performance panel
5. **Mobile**: Test on real devices, not just browser emulation

## Deployment

### Vercel (Recommended)

```bash
vercel deploy
```

### Self-Hosted

```bash
npm run build
npm start
```

Serve the `.next` directory on a Node.js server.

## License

Proprietary. All rights reserved.

## Support

For questions or customizations, contact: hello@universeproduction.com
