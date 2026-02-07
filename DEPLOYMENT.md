# Deployment Guide — Universe Production

Complete instructions for deploying to various platforms.

## Option 1: Vercel (Recommended)

Vercel is optimized for Next.js and requires minimal configuration.

### Prerequisites
- Vercel account (free tier available)
- GitHub/GitLab/Bitbucket account

### Steps

1. **Push to Git**
   ```bash
   git init
   git add .
   git commit -m "Initial commit: Universe Production site"
   git remote add origin [your-repo-url]
   git push -u origin main
   ```

2. **Import to Vercel**
   - Go to [vercel.com](https://vercel.com)
   - Click "New Project"
   - Import your repository
   - Framework: `Next.js` (auto-detected)
   - Click "Deploy"

3. **Configure Domain**
   - Settings → Domains
   - Add your domain (e.g., `universeproduction.com`)
   - Configure DNS records as shown

4. **Environment Variables**
   - Settings → Environment Variables
   - Add from `.env.example`:
   ```
   NEXT_PUBLIC_SITE_NAME=Universe Production
   NEXT_PUBLIC_SITE_URL=https://universeproduction.com
   ```

5. **Automatic Deployments**
   - Each push to `main` triggers automatic deployment
   - Preview deployments for pull requests

## Option 2: Self-Hosted (Node.js)

### Prerequisites
- Node.js 18+ installed
- Server or VPS (AWS, DigitalOcean, Linode, etc.)
- Domain name configured

### Steps

1. **Build Application**
   ```bash
   npm install
   npm run build
   ```

2. **Create Start Script**
   Create `ecosystem.config.js`:
   ```javascript
   module.exports = {
     apps: [
       {
         name: 'universe-production',
         script: './node_modules/.bin/next',
         args: 'start',
         instances: 'max',
         exec_mode: 'cluster',
         env: {
           NODE_ENV: 'production',
           PORT: 3000,
         },
       },
     ],
   };
   ```

3. **Use PM2 (Process Manager)**
   ```bash
   npm install -g pm2
   pm2 start ecosystem.config.js
   pm2 save
   pm2 startup
   ```

4. **Setup Nginx Reverse Proxy**
   Create `/etc/nginx/sites-available/universeproduction.com`:
   ```nginx
   upstream nextjs_backend {
     server localhost:3000;
     keepalive 64;
   }

   server {
     listen 80;
     server_name universeproduction.com www.universeproduction.com;
     
     location / {
       proxy_pass http://nextjs_backend;
       proxy_http_version 1.1;
       proxy_set_header Upgrade $http_upgrade;
       proxy_set_header Connection 'upgrade';
       proxy_set_header Host $host;
       proxy_cache_bypass $http_upgrade;
       proxy_set_header X-Real-IP $remote_addr;
       proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
       proxy_set_header X-Forwarded-Proto $scheme;
     }
   }
   ```

5. **Enable Site**
   ```bash
   sudo ln -s /etc/nginx/sites-available/universeproduction.com /etc/nginx/sites-enabled/
   sudo nginx -t
   sudo systemctl reload nginx
   ```

6. **SSL Certificate (Let's Encrypt)**
   ```bash
   sudo apt-get install certbot python3-certbot-nginx
   sudo certbot --nginx -d universeproduction.com -d www.universeproduction.com
   ```

## Option 3: AWS (ECS / Elastic Beanstalk)

### Elastic Beanstalk (Easiest AWS Option)

1. **Create Dockerfile**
   ```dockerfile
   FROM node:18-alpine
   WORKDIR /app
   COPY package*.json ./
   RUN npm ci --only=production
   COPY .next ./
   COPY public ./public
   EXPOSE 3000
   CMD ["npm", "start"]
   ```

2. **Deploy**
   ```bash
   eb init -p "Node.js 18 running on 64bit Amazon Linux 2"
   eb create universe-production
   eb deploy
   ```

3. **Configure Domain**
   - Route 53 → Create Record
   - Point to Elastic Beanstalk endpoint

## Option 4: Docker Compose (Local/Testing)

Create `docker-compose.yml`:

```yaml
version: '3.8'
services:
  web:
    build: .
    ports:
      - "3000:3000"
    environment:
      NODE_ENV: production
      NEXT_PUBLIC_SITE_URL: http://localhost:3000
  
  nginx:
    image: nginx:alpine
    ports:
      - "80:80"
    volumes:
      - ./nginx.conf:/etc/nginx/nginx.conf
    depends_on:
      - web
```

Run:
```bash
docker-compose up
```

## Performance Optimization

### Image Optimization
```typescript
// Use next/image for automatic optimization
import Image from 'next/image';

<Image
  src="/image.jpg"
  alt="Description"
  width={1200}
  height={600}
  priority
/>
```

### Cache Headers (vercel.json)
Already configured in `vercel.json`:
- Static assets: 1 year
- HTML: 1 hour
- API routes: 60 seconds

### CDN Configuration
- **Vercel**: Automatic global CDN
- **Self-hosted**: Use Cloudflare (free tier available)
  - Add DNS records pointing to your server
  - Enable caching and performance rules

## Monitoring & Analytics

### Vercel Analytics
- Real-time metrics in dashboard
- Core Web Vitals monitoring
- Error tracking

### Sentry (Error Tracking)
```bash
npm install @sentry/nextjs
```

Configure in `next.config.js`:
```javascript
const withSentryConfig = require('@sentry/nextjs/withSentryConfig');

module.exports = withSentryConfig(nextConfig, { org: 'YourOrg', project: 'YourProject' });
```

### Uptime Monitoring
- UptimeRobot (free)
- Better Stack
- Pingdom

Set up to monitor: `https://universeproduction.com`

## Backup & Version Control

```bash
# Tag releases
git tag -a v1.0.0 -m "Release v1.0.0"
git push origin v1.0.0

# Rollback if needed
git revert <commit-sha>
git push
```

## Security Checklist

- [ ] SSL/TLS certificate installed
- [ ] Environment variables secured
- [ ] Headers configured (vercel.json)
- [ ] Rate limiting enabled
- [ ] DDoS protection active
- [ ] Database backups scheduled
- [ ] Regular security updates

## Troubleshooting

**Build fails**
```bash
npm run build
# Check for TypeScript errors
npm run lint
```

**High latency**
- Check server resources (CPU, memory)
- Enable gzip compression
- Implement image optimization
- Review Core Web Vitals

**Out of memory**
- Increase Node.js heap size: `NODE_OPTIONS="--max-old-space-size=4096"`
- Optimize dependencies
- Review large assets

## Support

- Vercel Docs: https://vercel.com/docs
- Next.js Docs: https://nextjs.org/docs
- Framer Motion: https://www.framer.com/motion/
