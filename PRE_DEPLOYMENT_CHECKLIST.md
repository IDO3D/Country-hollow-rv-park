# 🚀 Pre-Deployment Checklist - Country Hollow RV Park

## File & Asset Organization

### Public Folder Assets
- [ ] `public/countryhollowlogo.png` - Logo for footer
- [ ] `public/fb-white.png` - Facebook icon
- [ ] `public/ig-white.png` - Instagram icon
- [ ] `public/youtube-white.png` - YouTube icon
- [ ] `public/gmail-white.png` - Email icon
- [ ] `public/Videos/hero.1.mp4` - Hero video background
- [ ] `public/Videos/FinalCountryHollow.mp4` - Experience section video
- [ ] `public/CountryHollowEntrance.png` - (optional) Entrance image

### HTML & Code
- [ ] `universe-scrollytelling.html` - Main website file
- [ ] `.env.example` - Environment variables template (updated for Country Hollow)
- [ ] `vercel.json` - Deployment configuration (verified)
- [ ] `package.json` - Dependencies configured
- [ ] `DEPLOYMENT_GUIDE.md` - This guide

---

## Configuration Checks

### Verify Contact Information
- [ ] Phone: (405) 706-8472 ✓
- [ ] Email: info@countryhollow.net ✓
- [ ] Address: 1703 E Farrall Street, Shawnee, OK 74801 ✓
- [ ] Hours: Monday–Friday 8:00 AM – 5:00 PM ✓

### Verify Social Media Links
- [ ] Facebook: https://www.facebook.com/profile.php?id=100086755928751 ✓
- [ ] Instagram: https://www.instagram.com/country_hollow_campground/ ✓
- [ ] YouTube: https://youtube.com/channel/UCxnWRZlCtlvtlzn5IG4cvEQ ✓

### Verify Business Info
- [ ] Location: Shawnee, Oklahoma ✓
- [ ] Tagline: "The Only RV Park With River Access" ✓
- [ ] Amenities: 10+ listed and verified ✓
- [ ] Pricing: $35 daily, $150 weekly, $525 monthly ✓
- [ ] Reviews: 3 verified guest reviews ✓

---

## Code Quality

### Accessibility
- [ ] Skip link present: `<a href="#main" class="skip-link">`
- [ ] Semantic HTML: `<header>`, `<main>`, `<footer>`
- [ ] Alt text on all images
- [ ] Color contrast WCAG AA+
- [ ] Focus states visible
- [ ] Reduced motion support configured

### Performance
- [ ] Video: `preload="metadata"` set
- [ ] Video: `playsinline` for mobile
- [ ] CSS: GPU transforms only (`will-change` set)
- [ ] Images: `object-fit: cover` prevents CLS
- [ ] Animations: RAF throttled

### SEO
- [ ] Meta description present
- [ ] Title tag: "Country Hollow RV Park | Shawnee, Oklahoma"
- [ ] `robots.txt` exists in public/
- [ ] `sitemap.xml` exists in public/
- [ ] Open Graph meta tags (optional)
- [ ] Schema.org markup (optional)

---

## Git & Version Control

### Repository Setup
- [ ] `.git` initialized locally
- [ ] GitHub repository created
- [ ] Remote origin set: `git remote add origin ...`
- [ ] Initial commit made: `Initial commit: Country Hollow RV Park website`
- [ ] Pushed to main branch: `git push -u origin main`
- [ ] `.gitignore` includes: `node_modules/`, `.next/`, `.env.local`

### Environment Variables
- [ ] `.env.local` created (for local development)
- [ ] `.env.local` added to `.gitignore` ✓
- [ ] `.env.example` committed (public template) ✓

---

## Vercel Configuration

### Account Setup
- [ ] Vercel account created
- [ ] GitHub connected to Vercel
- [ ] Project imported from GitHub repo
- [ ] Framework detected as: Next.js ✓

### Environment Variables (in Vercel Dashboard)
- [ ] `NEXT_PUBLIC_SITE_NAME` = "Country Hollow RV Park"
- [ ] `NEXT_PUBLIC_SITE_URL` = "https://www.countryhollow.net"
- [ ] `NEXT_PUBLIC_CONTACT_PHONE` = "+14057068472"
- [ ] `NEXT_PUBLIC_CONTACT_EMAIL` = "info@countryhollow.net"

### Custom Domain
- [ ] Domain configured: `www.countryhollow.net` OR `.vercel.app` (free)
- [ ] DNS updated (if using custom domain)
- [ ] SSL certificate provisioned (auto via Vercel)
- [ ] HTTPS redirects working

---

## Testing - Functionality

### Navigation
- [ ] Fixed nav visible on scroll
- [ ] Nav turns white after 50px scroll
- [ ] Logo transitions color: white → charcoal
- [ ] Nav links work: Experience, Reviews, Contact
- [ ] Phone button clickable: (405) 706-8472

### Hero Section
- [ ] Video background loads
- [ ] Video autoplay working (muted)
- [ ] Text visible over video
- [ ] H1 and subtitle animations trigger

### Scrollytelling Section
- [ ] Sticky video on desktop
- [ ] Text scroll parallax working
- [ ] 3 phases visible: River Access, Canopy, Safety
- [ ] Dark background (#09090b) loads
- [ ] Text animations trigger at threshold

### Rates Section
- [ ] Pricing displays correctly: $35, $150, $525
- [ ] Amenities list: all 10 items visible
- [ ] Gold checkmarks display
- [ ] Grid responsive on mobile

### Reviews Section
- [ ] 3 review cards display
- [ ] 5-star ratings visible
- [ ] Hover animation: cards lift up
- [ ] Shadow effect on hover
- [ ] Reviews text readable

### Footer
- [ ] Logo centered
- [ ] Address correct: 1703 E Farrall Street, Shawnee, OK 74801
- [ ] Hours displayed: Monday–Friday 8:00 AM – 5:00 PM
- [ ] Phone link works: tel: (405) 706-8472
- [ ] Email link works: mailto: info@countryhollow.net
- [ ] 4 Social icons visible: Facebook, Instagram, YouTube, Gmail
- [ ] Social icons change color on hover: white → gold background
- [ ] Copyright text present: "© 2026 Country Hollow RV Park"
- [ ] "Universe Productions" link styled in gold

---

## Testing - Responsive Design

### Mobile (375px)
- [ ] Nav icons responsive
- [ ] Hero text readable
- [ ] Video background visible
- [ ] Scrollytelling stacks (video on top)
- [ ] Buttons clickable (not too small)
- [ ] Footer text readable

### Tablet (768px)
- [ ] Grid transitions properly
- [ ] Text sizing appropriate
- [ ] Images responsive
- [ ] Navigation hidden/shown correctly

### Desktop (1024px+)
- [ ] Sticky video works
- [ ] 2-column grid displays
- [ ] Nav fully visible
- [ ] Animations smooth

---

## Testing - Browser Compatibility

### Desktop Browsers
- [ ] Chrome/Chromium
- [ ] Firefox
- [ ] Safari
- [ ] Edge

### Mobile Browsers
- [ ] Chrome Mobile
- [ ] Safari iOS
- [ ] Firefox Mobile
- [ ] Samsung Internet

---

## Testing - Performance

### Lighthouse Audit
- [ ] Performance: 90+
- [ ] Accessibility: 95+
- [ ] Best Practices: 90+
- [ ] SEO: 90+

### PageSpeed Insights
- [ ] Core Web Vitals: Passing (green)
- [ ] LCP (Largest Paint): < 2.5s
- [ ] FID (First Input Delay): < 100ms
- [ ] CLS (Cumulative Layout Shift): < 0.1

### Network
- [ ] Initial load time: < 3s
- [ ] Video loads: lazy initially
- [ ] Images optimized/cached

---

## Testing - Accessibility

### Keyboard Navigation
- [ ] Tab through nav links works
- [ ] Tab focuses on buttons
- [ ] Focus indicators visible
- [ ] Enter/Space activates buttons

### Screen Readers
- [ ] All images have alt text
- [ ] Headings structured: H1 → H2 → H3
- [ ] Semantic HTML: nav, main, footer recognized
- [ ] No "skip" navigation issues

### Color & Contrast
- [ ] Text contrast: WCAG AA (4.5:1+)
- [ ] Gold text (#8C7355) on white: OK
- [ ] White text on dark: OK
- [ ] Links underlined or color-distinct

---

## Analytics & Monitoring (Optional Post-Deploy)

- [ ] Google Analytics configured
- [ ] Vercel Analytics enabled
- [ ] 404 errors monitored
- [ ] Performance metrics tracked

---

## Final Deployment Steps

### 1. Pre-Flight Check
```bash
npm run build          # Test build locally
npm start              # Verify production build
```

### 2. Push to GitHub
```bash
git add .
git commit -m "Pre-deployment: final checks passed"
git push origin main
```

### 3. Trigger Vercel Deploy
- Automatic: Vercel rebuilds on push
- Manual: Click "Redeploy" in Vercel dashboard

### 4. Verify Live Site
- [ ] Navigate to live URL
- [ ] Run full functionality test above
- [ ] Check mobile responsiveness
- [ ] Verify all links work

### 5. Monitor for Errors
- [ ] Check Vercel dashboard for build status
- [ ] Monitor Analytics for traffic
- [ ] Watch error logs for 1 week

---

## Success Criteria ✅

- [ ] Website loads in < 3 seconds
- [ ] All buttons functional and clickable
- [ ] Video plays without buffering
- [ ] Animations smooth (60fps)
- [ ] Mobile fully responsive
- [ ] All links verified working
- [ ] Social media links open correctly
- [ ] Phone/email links functional
- [ ] No console errors
- [ ] No broken images/videos

---

## Post-Launch

### Monitor
- Uptime monitoring: [UptimeRobot](https://uptimerobot.com) (free)
- Performance: Vercel Analytics dashboard
- Errors: Sentry (optional)

### Marketing
- Share live link on social media
- Update Google Business Profile
- Submit to Google Search Console
- Request reviews on TripAdvisor

### Maintenance
- Keep Node/npm updated
- Monitor security updates
- Backup regularly
- Update content quarterly

---

**Last Updated**: February 7, 2026
**Status**: READY FOR DEPLOYMENT ✅
