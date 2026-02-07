# COUNTRY HOLLOW RV PARK - RECONSTRUCTION GUIDE
## Step-by-Step Blueprint for 1:1 Site Rebuild
### Based on Technical Extraction: February 6, 2026

---

## PHASE 1: PLANNING & SETUP

### 1.1 Choose Technology Stack

**Recommended Options:**

**Option A: Static Site (Fastest)**
- HTML5 + CSS3 + Vanilla JavaScript
- Host on: Netlify, Vercel, GitHub Pages
- Ideal for: No database, simple form (use Formspree/Netlify Forms)

**Option B: Lightweight CMS (Recommended)**
- Next.js / React + Tailwind CSS
- Host on: Vercel (serverless)
- Ideal for: Fast, scalable, future-proof

**Option C: Full CMS (Most Control)**
- WordPress / Craft CMS + Custom Theme
- Host on: Any hosting provider
- Ideal for: Complex future expansions

**Option D: Headless CMS (Flexible)**
- Contentful / Strapi + Next.js frontend
- Host on: Vercel + CMS platform
- Ideal for: Decoupled architecture

**Decision:** Use **Option B (Next.js)** for optimal balance of speed and maintainability.

### 1.2 Project Initialization

```bash
# Create new Next.js project
npx create-next-app@latest country-hollow --tailwind --typescript

# Navigate to project
cd country-hollow

# Install additional dependencies
npm install react-hook-form nodemailer axios
```

### 1.3 Directory Structure Setup

```
country-hollow/
├── public/
│   ├── images/
│   │   ├── hero/
│   │   │   └── campground-entrance-2023.jpg
│   │   ├── maps/
│   │   │   └── directions-map.jpg
│   │   └── icons/
│   ├── documents/
│   └── robots.txt
├── src/
│   ├── app/
│   │   ├── layout.tsx
│   │   ├── page.tsx
│   │   └── api/
│   │       └── contact/
│   │           └── route.ts
│   ├── components/
│   │   ├── Header.tsx
│   │   ├── Hero.tsx
│   │   ├── Amenities.tsx
│   │   ├── Rates.tsx
│   │   ├── Reviews.tsx
│   │   ├── Contact.tsx
│   │   ├── Map.tsx
│   │   ├── Footer.tsx
│   │   └── PromoBanner.tsx
│   ├── lib/
│   │   ├── data.ts
│   │   ├── constants.ts
│   │   └── utils.ts
│   └── styles/
│       └── globals.css
├── .env.local
├── tailwind.config.ts
├── tsconfig.json
└── next.config.js
```

---

## PHASE 2: DESIGN SYSTEM IMPLEMENTATION

### 2.1 Tailwind Configuration

```typescript
// tailwind.config.ts
import type { Config } from 'tailwindcss'

const config: Config = {
  content: [
    './src/pages/**/*.{js,ts,jsx,tsx,mdx}',
    './src/components/**/*.{js,ts,jsx,tsx,mdx}',
    './src/app/**/*.{js,ts,jsx,tsx,mdx}',
  ],
  theme: {
    extend: {
      colors: {
        primary: '#000000',
        secondary: '#FFFFFF',
        'gray-light': '#F5F5F5',
        'gray-med': '#666666',
        'gray-dark': '#1a1a1a',
        'footer-bg': '#1a1a1a',
      },
      fontSize: {
        'h1': 'clamp(2.5rem, 8vw, 4rem)',
        'h2': 'clamp(1.75rem, 6vw, 2.5rem)',
        'h3': 'clamp(1.25rem, 4vw, 1.75rem)',
        'h4': '1.125rem',
        'body': '1rem',
        'small': '0.875rem',
      },
      spacing: {
        'section': '6rem',
      },
      borderRadius: {
        'sm': '4px',
        'md': '6px',
        'lg': '8px',
      },
      boxShadow: {
        'sm': '0 2px 8px rgba(0, 0, 0, 0.08)',
        'md': '0 4px 16px rgba(0, 0, 0, 0.12)',
      },
    },
  },
  plugins: [],
}
export default config
```

### 2.2 Global Styles

```css
/* src/styles/globals.css */
@tailwind base;
@tailwind components;
@tailwind utilities;

@import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap');

/* Color variables */
:root {
  --color-primary: #000000;
  --color-secondary: #ffffff;
  --color-text-primary: #000000;
  --color-text-secondary: #666666;
  --color-bg-light: #f5f5f5;
  --color-footer-bg: #1a1a1a;
  --color-divider: #e0e0e0;
  --color-link: #0066cc;
}

* {
  font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  -webkit-font-smoothing: antialiased;
}

html {
  scroll-behavior: smooth;
}

body {
  background-color: var(--color-secondary);
  color: var(--color-text-primary);
}

/* Scrollbar */
::-webkit-scrollbar {
  width: 8px;
}

::-webkit-scrollbar-thumb {
  background: var(--color-primary);
  border-radius: 4px;
}
```

---

## PHASE 3: COMPONENT DEVELOPMENT

### 3.1 Data Structure

```typescript
// src/lib/data.ts

export const siteData = {
  business: {
    name: 'Country Hollow RV Park',
    tagline: 'The Only RV Park with River Access in Shawnee, Oklahoma',
    description: 'Our beautiful RV park sits on 40 acres in Shawnee, OK just outside of Oklahoma City limits. Our quiet country atmosphere offers several amenities and plenty to do!',
    address: '1703 E Farrall Street, Shawnee, OK 74801',
    phone: '(405) 706-8472',
    phoneRaw: '+14057068472',
    email: 'info@countryhollow.net',
    webmaster: 'webmaster@websitedesigneroklahoma.com',
    hours: 'Mon-Fri 8am-5pm',
    acres: 40,
    coordinates: {
      lat: 35.3217296,
      lng: -96.9004484,
    },
  },
  amenities: [
    'Campground pavilion',
    'Propane',
    '2 storm shelters',
    'Patios',
    'River access',
    'Fishing',
    'Kayaking',
    'Walking trails',
    'Riding trails',
  ],
  rates: [
    { duration: 'Daily', price: 35, period: 'per night' },
    { duration: 'Weekly', price: 150, period: 'per week' },
    { duration: 'Monthly', price: 525, period: 'per month' },
  ],
  ratesInclude: 'Trash, water, sewer, and electricity',
  reviews: [
    {
      name: 'David Hall',
      rating: 5,
      text: 'We spent 3 1/2 years there and just Loved it...',
    },
    {
      name: 'Oliver Jefferson',
      rating: 5,
      text: 'This place is a total hidden gem!...',
    },
  ],
  social: {
    facebook: 'https://www.facebook.com/profile.php?id=100086755928751',
    instagram: 'https://www.instagram.com/country_hollow_campground/',
    youtube: 'https://youtube.com/channel/UCxnWRZlCtlvtlzn5IG4cvEQ',
  },
  images: {
    hero: '/images/hero/campground-entrance-2023.jpg',
    map: '/images/maps/directions-map.jpg',
  },
};
```

### 3.2 Header Component

```typescript
// src/components/Header.tsx
'use client';

import { useState } from 'react';
import Link from 'next/link';
import { siteData } from '@/lib/data';

export function Header() {
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);

  const navItems = [
    { label: 'Home', href: '/' },
    { label: 'Amenities', href: '#amenities' },
    { label: 'Rates', href: '#rates' },
    { label: 'Contact', href: '#contact' },
  ];

  return (
    <header className="sticky top-0 z-50 bg-white border-b border-gray-200 shadow-sm">
      <nav className="container mx-auto px-4 py-4 flex items-center justify-between">
        <Link href="/" className="text-2xl font-bold text-black">
          {siteData.business.name}
        </Link>

        {/* Desktop Menu */}
        <ul className="hidden md:flex gap-8 list-none">
          {navItems.map(item => (
            <li key={item.href}>
              <Link href={item.href} className="text-black hover:text-blue-600 transition-colors">
                {item.label}
              </Link>
            </li>
          ))}
        </ul>

        {/* Phone Call Button */}
        <a href={`tel:${siteData.business.phoneRaw}`} className="hidden md:inline-block px-6 py-2 bg-black text-white rounded hover:bg-gray-800 transition">
          Call Now
        </a>

        {/* Mobile Menu Toggle */}
        <button
          className="md:hidden text-2xl"
          onClick={() => setMobileMenuOpen(!mobileMenuOpen)}
          aria-label="Toggle menu"
        >
          ☰
        </button>
      </nav>

      {/* Mobile Menu */}
      {mobileMenuOpen && (
        <div className="md:hidden bg-white border-t border-gray-200 p-4">
          <ul className="space-y-4 list-none">
            {navItems.map(item => (
              <li key={item.href}>
                <Link
                  href={item.href}
                  className="text-black hover:text-blue-600"
                  onClick={() => setMobileMenuOpen(false)}
                >
                  {item.label}
                </Link>
              </li>
            ))}
            <li>
              <a href={`tel:${siteData.business.phoneRaw}`} className="text-black hover:text-blue-600">
                Call {siteData.business.phone}
              </a>
            </li>
          </ul>
        </div>
      )}
    </header>
  );
}
```

### 3.3 Hero Component

```typescript
// src/components/Hero.tsx
import Image from 'next/image';
import { siteData } from '@/lib/data';

export function Hero() {
  return (
    <section className="relative min-h-[600px] bg-black text-white flex items-center justify-center overflow-hidden">
      {/* Background Image with Overlay */}
      <div className="absolute inset-0">
        <Image
          src={siteData.images.hero}
          alt={siteData.business.name}
          fill
          className="object-cover opacity-40"
          priority
        />
        <div className="absolute inset-0 bg-gradient-to-b from-black via-gray-900 to-white opacity-30"></div>
      </div>

      {/* Content */}
      <div className="relative z-10 text-center px-4 max-w-3xl">
        <h1 className="text-h1 font-bold mb-6 text-white">{siteData.business.name}</h1>
        <h2 className="text-h2 font-semibold mb-4 text-gray-100">{siteData.business.tagline}</h2>
        <h3 className="text-lg text-gray-200 mb-8">{siteData.business.description}</h3>
        
        <a href="#contact" className="inline-block px-8 py-3 bg-white text-black font-semibold rounded hover:bg-gray-100 transition">
          Reserve Your Site
        </a>
      </div>
    </section>
  );
}
```

### 3.4 Amenities Component

```typescript
// src/components/Amenities.tsx
import { siteData } from '@/lib/data';

export function Amenities() {
  return (
    <section id="amenities" className="section bg-white">
      <div className="container mx-auto max-w-4xl">
        <h2 className="text-h2 font-bold mb-4">Amenities</h2>
        <p className="text-gray-600 mb-8">{siteData.business.description}</p>

        <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
          {siteData.amenities.map((amenity, idx) => (
            <div key={idx} className="flex items-start gap-4 p-4 rounded-lg bg-gray-50 hover:bg-gray-100 transition">
              <span className="text-2xl">✓</span>
              <p className="text-gray-700">{amenity}</p>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
}
```

### 3.5 Contact Form Component

```typescript
// src/components/Contact.tsx
'use client';

import { FormEvent, useState } from 'react';
import { siteData } from '@/lib/data';

export function Contact() {
  const [status, setStatus] = useState<'idle' | 'loading' | 'success' | 'error'>('idle');
  const [message, setMessage] = useState('');

  async function handleSubmit(e: FormEvent<HTMLFormElement>) {
    e.preventDefault();
    setStatus('loading');

    try {
      const formData = new FormData(e.currentTarget);
      
      const response = await fetch('/api/contact', {
        method: 'POST',
        body: JSON.stringify({
          name: formData.get('name'),
          email: formData.get('email'),
          phone: formData.get('phone'),
          message: formData.get('message'),
        }),
      });

      if (response.ok) {
        setStatus('success');
        setMessage('Thank you! We\'ll get back to you soon.');
        e.currentTarget.reset();
        setTimeout(() => setStatus('idle'), 3000);
      } else {
        throw new Error('Form submission failed');
      }
    } catch (error) {
      setStatus('error');
      setMessage('Something went wrong. Please try again.');
      console.error(error);
    }
  }

  return (
    <section id="contact" className="section bg-gray-50">
      <div className="container mx-auto max-w-2xl">
        <h2 className="text-h2 font-bold mb-8 text-center">Contact Us</h2>

        <form onSubmit={handleSubmit} className="space-y-6 bg-white p-8 rounded-lg shadow-sm">
          <div>
            <label htmlFor="name" className="block text-sm font-medium mb-2">
              Your Name *
            </label>
            <input
              id="name"
              name="name"
              type="text"
              required
              className="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-600"
              placeholder="John Doe"
            />
          </div>

          <div>
            <label htmlFor="email" className="block text-sm font-medium mb-2">
              Email Address *
            </label>
            <input
              id="email"
              name="email"
              type="email"
              required
              className="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-600"
              placeholder="you@example.com"
            />
          </div>

          <div>
            <label htmlFor="phone" className="block text-sm font-medium mb-2">
              Phone (Optional)
            </label>
            <input
              id="phone"
              name="phone"
              type="tel"
              className="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-600"
              placeholder="(405) 123-4567"
            />
          </div>

          <div>
            <label htmlFor="message" className="block text-sm font-medium mb-2">
              Message *
            </label>
            <textarea
              id="message"
              name="message"
              required
              rows={5}
              className="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-600"
              placeholder="Tell us about your inquiry..."
            ></textarea>
          </div>

          {status === 'success' && (
            <div className="p-4 bg-green-50 border border-green-200 rounded text-green-800">{message}</div>
          )}

          {status === 'error' && (
            <div className="p-4 bg-red-50 border border-red-200 rounded text-red-800">{message}</div>
          )}

          <button
            type="submit"
            disabled={status === 'loading'}
            className="w-full px-6 py-3 bg-black text-white font-semibold rounded hover:bg-gray-800 disabled:opacity-50 transition"
          >
            {status === 'loading' ? 'Sending...' : 'Send Message'}
          </button>
        </form>

        {/* Contact Info */}
        <div className="mt-12 grid grid-cols-1 md:grid-cols-2 gap-8">
          <div>
            <h3 className="font-semibold mb-2">Phone</h3>
            <a href={`tel:${siteData.business.phoneRaw}`} className="text-blue-600 hover:underline">
              {siteData.business.phone}
            </a>
          </div>
          <div>
            <h3 className="font-semibold mb-2">Email</h3>
            <a href={`mailto:${siteData.business.email}`} className="text-blue-600 hover:underline">
              {siteData.business.email}
            </a>
          </div>
          <div>
            <h3 className="font-semibold mb-2">Address</h3>
            <p className="text-gray-700">{siteData.business.address}</p>
          </div>
          <div>
            <h3 className="font-semibold mb-2">Hours</h3>
            <p className="text-gray-700">{siteData.business.hours}</p>
          </div>
        </div>
      </div>
    </section>
  );
}
```

### 3.6 Footer Component

```typescript
// src/components/Footer.tsx
import Link from 'next/link';
import { siteData } from '@/lib/data';

export function Footer() {
  return (
    <footer className="bg-footer-bg text-white py-16">
      <div className="container mx-auto max-w-6xl px-4">
        <div className="grid grid-cols-1 md:grid-cols-4 gap-12 mb-12">
          {/* About */}
          <div>
            <h4 className="font-semibold mb-4 text-white">{siteData.business.name}</h4>
            <p className="text-gray-300 text-sm">{siteData.business.tagline}</p>
          </div>

          {/* Quick Links */}
          <div>
            <h4 className="font-semibold mb-4 text-uppercase">Quick Links</h4>
            <ul className="space-y-2 text-gray-300">
              <li><Link href="/" className="hover:text-white">Home</Link></li>
              <li><Link href="#amenities" className="hover:text-white">Amenities</Link></li>
              <li><Link href="#rates" className="hover:text-white">Rates</Link></li>
              <li><Link href="#contact" className="hover:text-white">Contact</Link></li>
            </ul>
          </div>

          {/* Contact */}
          <div>
            <h4 className="font-semibold mb-4 text-uppercase">Contact</h4>
            <p className="text-gray-300 text-sm mb-2">{siteData.business.address}</p>
            <a href={`tel:${siteData.business.phoneRaw}`} className="text-gray-300 hover:text-white block mb-2">
              {siteData.business.phone}
            </a>
            <a href={`mailto:${siteData.business.email}`} className="text-gray-300 hover:text-white">
              {siteData.business.email}
            </a>
          </div>

          {/* Social */}
          <div>
            <h4 className="font-semibold mb-4 text-uppercase">Follow Us</h4>
            <div className="flex gap-4">
              <a href={siteData.social.facebook} target="_blank" rel="noopener noreferrer" className="hover:text-gray-300">
                f
              </a>
              <a href={siteData.social.instagram} target="_blank" rel="noopener noreferrer" className="hover:text-gray-300">
                📷
              </a>
              <a href={siteData.social.youtube} target="_blank" rel="noopener noreferrer" className="hover:text-gray-300">
                ▶
              </a>
            </div>
          </div>
        </div>

        <div className="border-t border-gray-700 pt-8 text-center text-gray-400 text-sm">
          <p>© 2026 {siteData.business.name}. All Rights Reserved. <Link href="/privacy-policy" className="hover:text-white">Privacy Policy</Link></p>
        </div>
      </div>
    </footer>
  );
}
```

---

## PHASE 4: API & BACKEND

### 4.1 Contact Form API Route

```typescript
// src/app/api/contact/route.ts
import nodemailer from 'nodemailer';

export async function POST(request: Request) {
  try {
    const body = await request.json();
    const { name, email, phone, message } = body;

    // Validate required fields
    if (!name || !email || !message) {
      return Response.json(
        { error: 'Missing required fields' },
        { status: 400 }
      );
    }

    // Create transporter
    const transporter = nodemailer.createTransport({
      host: process.env.EMAIL_HOST,
      port: parseInt(process.env.EMAIL_PORT || '587'),
      auth: {
        user: process.env.EMAIL_USER,
        pass: process.env.EMAIL_PASS,
      },
    });

    // Send email to admin
    await transporter.sendMail({
      from: process.env.EMAIL_FROM,
      to: 'info@countryhollow.net',
      subject: `New Contact Form Submission from ${name}`,
      html: `
        <h2>New Contact Form Submission</h2>
        <p><strong>Name:</strong> ${name}</p>
        <p><strong>Email:</strong> ${email}</p>
        <p><strong>Phone:</strong> ${phone || 'Not provided'}</p>
        <p><strong>Message:</strong></p>
        <p>${message}</p>
      `,
    });

    // Send confirmation to user
    await transporter.sendMail({
      from: process.env.EMAIL_FROM,
      to: email,
      subject: 'We received your message',
      html: `
        <p>Hi ${name},</p>
        <p>Thank you for reaching out to Country Hollow RV Park. We'll get back to you soon!</p>
        <p>Best regards,<br>Country Hollow RV Park Team</p>
      `,
    });

    return Response.json({ success: true });
  } catch (error) {
    console.error('Contact form error:', error);
    return Response.json(
      { error: 'Failed to send message' },
      { status: 500 }
    );
  }
}
```

### 4.2 Environment Variables

```bash
# .env.local
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USER=your-email@gmail.com
EMAIL_PASS=your-app-password
EMAIL_FROM=noreply@countryhollow.net
```

---

## PHASE 5: DEPLOYMENT

### 5.1 Deploy to Vercel

```bash
# Install Vercel CLI
npm i -g vercel

# Deploy
vercel

# Set environment variables in dashboard
# Push main branch for auto-deploys
```

### 5.2 Domain Setup
1. Point domain DNS to Vercel nameservers
2. Add domain in Vercel settings
3. Enable auto-generated SSL certificate
4. Wait for DNS propagation (5-48 hours)

### 5.3 SEO & Analytics
```typescript
// Add to layout.tsx
export const metadata: Metadata = {
  title: 'Country Hollow RV Park | Shawnee OK',
  description: 'The Only RV Park with River Access in Shawnee, Oklahoma. Full hookup sites starting at $35/night.',
  keywords: 'RV park, camping, Shawnee Oklahoma, river access',
};
```

---

## PHASE 6: POST-LAUNCH CHECKLIST

- [ ] Test all pages on desktop & mobile
- [ ] Verify form submissions
- [ ] Check all links work
- [ ] Set up Google Analytics
- [ ] Submit sitemap to Google Search Console
- [ ] Verify Google My Business listing
- [ ] Test social media share previews
- [ ] Monitor page speed (Core Web Vitals)
- [ ] Set up monitoring for downtime/errors
- [ ] Create backup strategy

---

**RECONSTRUCTION COMPLETE**

Estimated Time: 20-30 hours for development + testing
Cost: $0-50 (domain + hosting)
Maintenance: 1-2 hours/month

For questions, refer to:
- `COUNTRY_HOLLOW_TECHNICAL_EXTRACTION.md` (Full specs)
- `COUNTRY_HOLLOW_ASSET_INVENTORY.md` (All assets & content)
- `COUNTRY_HOLLOW_RECONSTRUCTED.css` (Design system)
