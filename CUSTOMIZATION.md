# Customization Guide — Universe Production

Complete guide to customizing content, design, and behavior.

## Table of Contents
- [Content Customization](#content-customization)
- [Design & Styling](#design--styling)
- [Colors & Typography](#colors--typography)
- [Animation & Motion](#animation--motion)
- [Adding New Sections](#adding-new-sections)

## Content Customization

### Hero Section

Edit in [app/page.tsx](app/page.tsx) and [components/hero.tsx](components/hero.tsx):

```typescript
// components/hero.tsx
const HERO_CONTENT = {
  label: 'Your Label',
  title: 'Your Title',
  subtitle: 'Your description',
  cta: 'Button Text',
};
```

**Key Elements**:
- Label: Small uppercase text above headline
- Title: Main headline (supports multi-line with `<br />`)
- Subtitle: Supporting text
- CTA: Call-to-action button

**Background Video**:
```typescript
<video src="your-video-url.mp4">
```

Replace video URL with your own. Recommended:
- Format: MP4 (H.264 codec)
- Duration: 8-12 seconds (loops)
- Size: < 10MB (for fast loading)
- Resolution: 1920x1080

### Product Showcase

Edit [components/product-showcase.tsx](components/product-showcase.tsx):

```typescript
const PRODUCTS = [
  {
    id: 1,
    title: 'Your Product',
    category: 'Category',
    image: 'https://your-image-url.jpg',
    materials: 'Materials description',
    process: 'Process description',
    finish: 'Finish description',
    color: '#e8e8e8', // Accent color
  },
  // Add more products...
];
```

**Image Requirements**:
- Format: JPEG or WebP
- Resolution: 800x600px minimum
- Aspect Ratio: Portrait (3:4) recommended
- Size: < 500KB optimized

### Partner Logos

Edit [components/partner-ribbon.tsx](components/partner-ribbon.tsx):

```typescript
const PARTNERS = [
  'Partner Name 1',
  'Partner Name 2',
  'Partner Name 3',
  // Add more...
];
```

For actual logos, replace with images:

```typescript
const PARTNERS = [
  { name: 'Partner 1', logo: '/logos/partner1.svg' },
  { name: 'Partner 2', logo: '/logos/partner2.svg' },
];
```

### Process Steps

Edit [components/process-section.tsx](components/process-section.tsx):

```typescript
const PROCESS_STEPS = [
  {
    id: 1,
    number: '01',
    title: 'Step Name',
    description: 'Detailed description...',
    details: ['Detail 1', 'Detail 2', 'Detail 3', 'Detail 4'],
    image: 'https://image-url.jpg',
  },
  // Customize for your 4 steps
];
```

Each step supports:
- Custom number (01, 02, etc.)
- Title and description
- 4 detail points
- Background image

## Design & Styling

### Update Tailwind Config

Edit [tailwind.config.js](tailwind.config.js):

```javascript
module.exports = {
  theme: {
    extend: {
      colors: {
        primary: '#000000',
        secondary: '#ffffff',
        accent: '#ff6b35',
      },
      fontSize: {
        'display': ['5rem', { lineHeight: '1.1' }],
      },
      spacing: {
        'section': '6rem',
      },
    },
  },
};
```

### Component Styling

All components use Tailwind classes. Edit directly in component files:

```typescript
<div className="px-6 md:px-12 py-16 md:py-24">
  {/* Content */}
</div>
```

**Common Patterns**:
- `px-6 md:px-12`: Responsive padding
- `py-16 md:py-24`: Vertical spacing
- `text-lg md:text-2xl lg:text-3xl`: Responsive text size
- `gap-8 md:gap-12`: Responsive gaps

### Spacing Scale

```
sm: 1rem (16px)
md: 1.5rem (24px)
lg: 2rem (32px)
xl: 3rem (48px)
2xl: 4rem (64px)
section: 6rem (96px)
```

## Colors & Typography

### Update Brand Colors

In [tailwind.config.js](tailwind.config.js):

```javascript
colors: {
  white: '#ffffff',
  black: '#000000',
  gray: {
    50: '#f9f9f9',
    100: '#f3f3f3',
    200: '#e8e8e8',
    300: '#d1d1d1',
    400: '#b0b0b0',
    500: '#888888',
    600: '#616161',
    700: '#414141',
    800: '#242424',
    900: '#121212',
  },
}
```

### Font Stack

In [app/globals.css](app/globals.css):

```css
@import url('https://rsms.me/inter/inter.css');

html {
  font-family: 'Inter', sans-serif;
}
```

**Use Custom Font**:

1. Download font files
2. Place in `public/fonts/`
3. Update globals.css:

```css
@font-face {
  font-family: 'YourFont';
  src: url('/fonts/yourfont.woff2') format('woff2');
  font-weight: normal;
  font-style: normal;
}

html {
  font-family: 'YourFont', sans-serif;
}
```

4. Update tailwind.config.js:

```javascript
fontFamily: {
  sans: ['YourFont', 'system-ui', 'sans-serif'],
}
```

### Typography Hierarchy

In [tailwind.config.js](tailwind.config.js):

```javascript
fontSize: {
  'display-lg': ['4rem', { lineHeight: '1.1', fontWeight: '500' }],
  'display-md': ['3rem', { lineHeight: '1.15', fontWeight: '500' }],
  'heading-lg': ['2rem', { lineHeight: '1.3', fontWeight: '500' }],
  'heading-md': ['1.5rem', { lineHeight: '1.4', fontWeight: '500' }],
  'body-lg': ['1.125rem', { lineHeight: '1.6', fontWeight: '400' }],
  'body': ['1rem', { lineHeight: '1.5', fontWeight: '400' }],
}
```

## Animation & Motion

### Motion Defaults

In [lib/animations.ts](lib/animations.ts) and [lib/config.ts](lib/config.ts):

```typescript
spring: {
  stiffness: 100,    // Higher = snappier
  damping: 30,       // Higher = less bouncy
  mass: 1,
},

duration: {
  fast: 0.3,         // Quick responses
  normal: 0.6,       // Standard transitions
  slow: 0.9,         // Dramatic entrances
  very_slow: 1.2,    // Extra emphasis
},
```

### Adjust Spring Physics

For snappier animations (less "floating"):

```typescript
spring: {
  stiffness: 150,    // Increased
  damping: 40,       // Increased
}
```

For more playful animations (more bounce):

```typescript
spring: {
  stiffness: 80,     // Decreased
  damping: 20,       // Decreased
}
```

### Add Custom Animation

In [app/globals.css](app/globals.css):

```css
@keyframes myAnimation {
  0% { opacity: 0; transform: translateY(20px); }
  100% { opacity: 1; transform: translateY(0); }
}

@layer utilities {
  .animate-my-animation {
    animation: myAnimation 0.6s ease-out forwards;
  }
}
```

Use in components:

```typescript
<motion.div className="animate-my-animation">
  Content
</motion.div>
```

### Scroll Animation Values

In components using `useTransform`:

```typescript
const y = useTransform(scrollY, [0, 600], [0, 150]);
// Format: useTransform(source, [inputRange], [outputRange])
// Scroll 0-600px → moves 0-150px
```

Adjust ranges for different scroll speeds.

## Adding New Sections

### 1. Create Component

Create [components/my-section.tsx](components/my-section.tsx):

```typescript
import React from 'react';
import { motion } from 'framer-motion';

export function MySection() {
  return (
    <section className="w-full py-24 md:py-32 bg-white px-6 md:px-12">
      <div className="max-w-7xl mx-auto">
        <motion.h2
          className="text-5xl md:text-6xl font-light"
          initial={{ opacity: 0, y: 40 }}
          whileInView={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.8 }}
          viewport={{ once: true, amount: 0.3 }}
        >
          Your Section Title
        </motion.h2>
      </div>
    </section>
  );
}
```

### 2. Add to Main Page

In [app/page.tsx](app/page.tsx):

```typescript
import { MySection } from '@/components/my-section';

export default function Home() {
  return (
    <main className="w-full bg-white">
      <Hero />
      <ProductShowcase />
      <MySection />  {/* Add here */}
      <ProcessSection />
      <Footer />
    </main>
  );
}
```

### 3. Create Navigation Link

Update [components/footer.tsx](components/footer.tsx) to add link:

```typescript
{['Work', 'Process', 'About', 'Contact'].map((link) => (
  <li key={link}>
    <a href={`#${link.toLowerCase()}`}>
      {link}
    </a>
  </li>
))}
```

Add ID to your section:

```typescript
<section id="about" className="...">
```

## Performance Tweaks

### Image Optimization

Use `next/image` with sizes:

```typescript
import Image from 'next/image';

<Image
  src="/image.jpg"
  alt="Description"
  width={1200}
  height={600}
  sizes="(max-width: 768px) 100vw, (max-width: 1200px) 50vw, 1200px"
  priority  // For above-fold images
/>
```

### Video Optimization

```typescript
<video
  autoPlay
  muted
  loop
  playsInline
  poster="/poster.jpg"
>
  <source src="/video.mp4" type="video/mp4" />
  <source src="/video.webm" type="video/webm" />
</video>
```

### Disable Animations on Mobile

```typescript
const [isMobile, setIsMobile] = useState(false);

useEffect(() => {
  setIsMobile(window.innerWidth < 768);
}, []);

{!isMobile && (
  <motion.div animate={{ y: [0, 10] }} />
)}
```

### Reduce Motion for Accessibility

Already handled in [app/globals.css](app/globals.css):

```css
@media (prefers-reduced-motion: reduce) {
  * {
    animation-duration: 0.01ms !important;
  }
}
```

## SEO Customization

Edit metadata in [app/layout.tsx](app/layout.tsx):

```typescript
export const metadata: Metadata = {
  title: 'Your Title | Universe Production',
  description: 'Your meta description',
  openGraph: {
    title: 'Your Title',
    description: 'Your description',
    images: [{ url: '/og-image.jpg' }],
  },
};
```

## Need Help?

Refer to:
- [README.md](README.md) — Project overview
- [DEPLOYMENT.md](DEPLOYMENT.md) — Deployment options
- Framer Motion Docs: https://www.framer.com/motion/
- Tailwind Docs: https://tailwindcss.com/docs
- Next.js Docs: https://nextjs.org/docs
