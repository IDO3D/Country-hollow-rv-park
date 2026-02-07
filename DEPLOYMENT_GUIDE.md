# Country Hollow RV Park - Deployment Guide

## Quick Deployment to Vercel (Recommended)

### Prerequisites
- GitHub account (free)
- Vercel account (free)
- Git installed locally

---

## Step 1: Prepare Your Repository

### 1.1 Initialize Git (if not already initialized)
```bash
cd c:\Users\Najas\Desktop\Country-Hollow
git init
git add .
git commit -m "Initial commit: Country Hollow RV Park website"
```

### 1.2 Create a GitHub Repository
1. Go to [github.com/new](https://github.com/new)
2. Name it `country-hollow-rv-park`
3. Make it **Public**
4. Click "Create repository"
5. Push your local code:
```bash
git remote add origin https://github.com/YOUR_USERNAME/country-hollow-rv-park.git
git branch -M main
git push -u origin main
```

---

## Step 2: Deploy to Vercel

### 2.1 Connect Vercel to GitHub
1. Go to [vercel.com](https://vercel.com)
2. Sign up or log in
3. Click "New Project"
4. Import your GitHub repository
5. Vercel will auto-detect Next.js

### 2.2 Configure Environment Variables
In Vercel dashboard, add these:

```
NEXT_PUBLIC_SITE_NAME=Country Hollow RV Park
NEXT_PUBLIC_SITE_URL=https://www.countryhollow.net (or your custom domain)
```

### 2.3 Deploy
Click "Deploy" — Vercel will automatically:
- Build: `npm install && next build`
- Serve your live website
- Provide a free `.vercel.app` URL

---

## Step 3: Connect a Custom Domain

### Option A: Use countryhollow.net (if you own it)
1. In Vercel project settings → "Domains"
2. Add `www.countryhollow.net`
3. Update your domain registrar's DNS pointing to Vercel
4. Vercel will auto-provision SSL/TLS certificate

### Option B: New Domain via Vercel
1. In Vercel → "Domains" → "Add Domain"
2. Purchase domain through Vercel
3. Automatically connected

---

## Step 4: Asset Setup

### Required Files in `/public` Folder
Ensure all these files exist in `public/`:
```
public/
  ├── robots.txt (already exists)
  ├── sitemap.xml (already exists)
  ├── countryhollowlogo.png
  ├── fb-white.png
  ├── ig-white.png
  ├── youtube-white.png
  ├── gmail-white.png
  └── Videos/
      ├── hero.1.mp4
      └── FinalCountryHollow.mp4
```

### Upload Assets to Public Folder
```bash
# Copy all image and video files to public/
cp CountryHollowlogo.png public/
cp fb-white.png public/
cp ig-white.png public/
cp youtube-white.png public/
cp gmail-white.png public/
cp -r Videos public/
```

---

## Step 5: Set Up Static HTML Serving

Create a Next.js route to serve `universe-scrollytelling.html`:

### Option A: Direct Public Serving (Simplest)
1. Move `universe-scrollytelling.html` to `public/index.html`
2. Update `/app/page.tsx` to redirect or use the public file
3. Vercel will serve it automatically

### Option B: Next.js API Route
Create `/app/api/route.html/route.ts`:
```typescript
import fs from 'fs';
import path from 'path';

export async function GET() {
  const htmlPath = path.join(process.cwd(), 'public', 'universe-scrollytelling.html');
  const html = fs.readFileSync(htmlPath, 'utf-8');
  return new Response(html, {
    headers: { 'Content-Type': 'text/html' },
  });
}
```

---

## Step 6: Performance & SEO

### Automatic Optimizations
- ✓ Vercel provides CDN globally
- ✓ Edge caching for static assets
- ✓ Automatic compression (Gzip/Brotli)
- ✓ HTTPS/SSL auto-provisioned

### Manual Optimizations
- Optimize images to WebP format
- Minify CSS/JavaScript
- Use `next/image` for responsive images

---

## Step 7: Deployment Checklist

Before deploying, verify:

- [ ] All image files in `public/` folder
- [ ] All video files in `public/Videos/` folder
- [ ] Phone number formatted correctly: (405) 706-8472
- [ ] Email verified: info@countryhollow.net
- [ ] Social media links are live
- [ ] Domain configured (if custom domain)
- [ ] SSL certificate active
- [ ] robots.txt configured
- [ ] sitemap.xml updated

---

## Step 8: Post-Deployment Verification

After deployment:

1. **Test on Desktop & Mobile**
   - Test on Chrome, Firefox, Safari, Edge
   - Test on iOS and Android browsers

2. **Verify Functionality**
   - Scroll animations working
   - Navigation links functional
   - Video plays on load
   - Social media links open correctly
   - Phone/email links work

3. **Performance Check**
   - Run PageSpeed Insights: [pagespeed.web.dev](https://pagespeed.web.dev)
   - Aim for 90+ Lighthouse score

4. **SEO Check**
   - Verify meta description
   - Check Open Graph tags
   - Validate with Google Search Console

---

## Step 9: Continuous Deployment

Once deployed, any changes pushed to GitHub will:
1. Trigger automatic Vercel rebuild
2. Deploy live within 1-2 minutes
3. Rollback if build fails

---

## Useful Commands

```bash
# Local testing
npm run dev          # Start dev server on http://localhost:3000

# Build locally
npm run build        # Test production build

# View build output
npm start            # Serve production build

# Deploy specific commit
git push origin main # Triggers Vercel auto-deploy
```

---

## Support & Troubleshooting

### Vercel Build Fails
- Check build logs in Vercel dashboard
- Run `npm run build` locally first
- Verify all dependencies in package.json

### Assets Not Loading
- Confirm files in `public/` folder
- Check file paths in HTML (use `/filename.png` not `filename.png`)
- Clear Vercel cache: Dashboard → Deployments → Redeploy

### Domain Not Working
- Wait 24-48 hours for DNS propagation
- Check domain registrar DNS settings
- Verify Vercel nameservers configured

### Performance Issues
- Enable Vercel Analytics
- Use Vercel's Image Optimization
- Compress video files

---

## Security Headers

Vercel automatically applies (via vercel.json):
- ✓ X-Content-Type-Options: nosniff
- ✓ X-Frame-Options: SAMEORIGIN
- ✓ X-XSS-Protection: 1; mode=block
- ✓ Cache-Control with stale-while-revalidate

---

## Cost Estimate (Monthly)

| Item | Cost |
|------|------|
| Vercel Hosting | FREE |
| Domain (.com) | ~$12-15 |
| SSL Certificate | FREE (auto) |
| CDN & Bandwidth | FREE |
| **Total** | **~$15-20/month** |

---

## Contact & Support

- **Vercel Support**: [vercel.com/support](https://vercel.com/support)
- **GitHub Issues**: Document any build errors
- **Domain Issues**: Contact your registrar

---

**Last Updated**: February 7, 2026
**Status**: Ready for Production Deployment
