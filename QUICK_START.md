# Quick Start Guide — Universe Production

Get the site running in 5 minutes.

## 1. Install Dependencies

```bash
npm install
```

Or with pnpm:

```bash
pnpm install
```

## 2. Start Development Server

```bash
npm run dev
```

Open <http://localhost:3000> in your browser.

## 3. See It Running

You should see:
- ✅ Full-page scrollytelling hero
- ✅ Product showcase with cards
- ✅ Partner logos ribbon
- ✅ Process steps with scroll tracking
- ✅ Premium footer

## 4. Quick Customizations

### Change Brand Name

Open [components/hero.tsx](components/hero.tsx):

```typescript
// Line ~45
<h1>
  Universe
  <br />
  Production
</h1>
```

Change to your brand name.

### Update Products

Open [components/product-showcase.tsx](components/product-showcase.tsx):

```typescript
const PRODUCTS = [
  {
    title: 'Your Product 1',
    image: 'https://your-image.jpg',
    // ... update other fields
  },
];
```

### Change Colors

Open [tailwind.config.js](tailwind.config.js):

```javascript
colors: {
  primary: '#000000',  // Change black
  secondary: '#ffffff', // Change white
}
```

Or edit component classes directly:

```typescript
className="bg-black text-white"  // Change these
```

### Update Process Steps

Open [components/process-section.tsx](components/process-section.tsx):

```typescript
const PROCESS_STEPS = [
  {
    title: 'Your Step 1',
    description: 'Your description',
    // ... update other fields
  },
];
```

## 5. Deploy (Choose One)

### Vercel (30 seconds)

```bash
npm i -g vercel
vercel
```

Follow prompts. Done! 🎉

### GitHub Pages + Vercel UI

Push to GitHub → Connect to Vercel → Auto-deployed

### Your Own Server

```bash
npm run build
npm start
```

Visit [DEPLOYMENT.md](DEPLOYMENT.md) for full options.

## 6. File Structure

```
universe-production/
├── components/          # All page sections
│   ├── hero.tsx         # Edit headline, video, CTA
│   ├── product-showcase.tsx  # Edit products
│   ├── partner-ribbon.tsx    # Edit partners
│   ├── process-section.tsx   # Edit process steps
│   └── footer.tsx       # Edit footer links
├── app/
│   ├── page.tsx        # Main layout (assembles sections)
│   ├── layout.tsx      # HTML head, global setup
│   └── globals.css     # Global styles
├── lib/
│   ├── config.ts       # Content & animation config
│   └── animations.ts   # Animation utilities
├── public/
│   ├── robots.txt      # SEO
│   └── sitemap.xml     # SEO
├── tailwind.config.js  # Design tokens
├── package.json        # Dependencies
└── README.md           # Full documentation
```

## 7. Common Tasks

### Change Background Video

In [components/hero.tsx](components/hero.tsx):

```typescript
<video src="YOUR_VIDEO_URL">
```

Recommended sources:
- Pexels: https://www.pexels.com/videos/
- Pixabay: https://pixabay.com/videos/
- Your own: Upload to Cloudinary, get URL

### Add New Product

In [components/product-showcase.tsx](components/product-showcase.tsx):

```typescript
{
  id: 5,
  title: 'New Product',
  category: 'Category',
  image: 'https://image-url.jpg',
  materials: 'Materials',
  process: 'Process',
  finish: 'Finish',
  color: '#e0e0e0',
}
```

### Change Font

In [app/globals.css](app/globals.css):

```css
@import url('https://fonts.googleapis.com/css2?family=YOUR+FONT&display=swap');
```

Then in [tailwind.config.js](tailwind.config.js):

```javascript
fontFamily: {
  inter: ['YOUR FONT', 'sans-serif'],
}
```

### Modify Section Spacing

Use Tailwind classes:

```typescript
<section className="py-32 md:py-48">  {/* Adjust these */}
```

- `py-16`: 4rem padding
- `py-24`: 6rem padding  
- `py-32`: 8rem padding

## 8. Performance Check

Run:

```bash
npm run build
```

Should complete in < 30 seconds. ✅

## 9. Troubleshooting

**"Module not found"**
```bash
rm -rf node_modules package-lock.json
npm install
npm run dev
```

**"Port 3000 already in use"**
```bash
npm run dev -- -p 3001
```

**"Animation looks janky"**
- Check `tailwind.config.js` for correct animation config
- Ensure `@tailwind` directives are in `globals.css`

**Mobile looks wrong**
- Use browser DevTools (F12) → Mobile view
- Scroll down to test animations

## 10. Next Steps

1. **Customize Content** → [CUSTOMIZATION.md](CUSTOMIZATION.md)
2. **Deploy to Live** → [DEPLOYMENT.md](DEPLOYMENT.md)
3. **Deep Dive** → [README.md](README.md)

## 📚 Resources

- **Next.js**: https://nextjs.org/docs
- **Framer Motion**: https://www.framer.com/motion/
- **Tailwind CSS**: https://tailwindcss.com/docs
- **TypeScript**: https://www.typescriptlang.org/docs/

## Questions?

Check the docs or contact: hello@universeproduction.com

---

**You're all set! Happy building.** 🚀
