# Ummeed: Digital Survivor Emergency Communication

> **Offline-first emergency communication app for disaster scenarios**
> 
> When networks fail, people need to reach each other. Ummeed (meaning "Hope" in Hindi) enables SOS messaging, family status sharing, and phone-to-phone relay without internet.

## 🌐 Live Demo

This is a Progressive Web App (PWA) that works completely offline after installation.

## 🚀 Features

- **Priority SOS System**: Medical, Trapped, Water/Food, or Safe status with urgent-first relay
- **Multi-language Voice Input**: Hindi and English speech-to-text with typed fallback
- **Family Finder**: Search relatives by name (hashed phone numbers for privacy)
- **Offline-First**: IndexedDB storage, Service Worker caching, automatic sync
- **Phone-to-Person Relay**: WebRTC DataChannel + QR code handoff
- **Rescue Dashboard**: Login-protected map with Leaflet + OpenStreetMap
- **Government-Style UI**: Trustworthy public-service design, WCAG 2.1 AA compliant

## 🏗️ Architecture

```
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│   PWA Frontend  │◄───►│   Backend API   │◄───►│   PostgreSQL    │
│  (React/Vite)   │     │   (Node/Fastify)│     │   (Messages)    │
└─────────────────┘     └─────────────────┘     └─────────────────┘
       │                        │
       ▼                        ▼
┌─────────────┐         ┌─────────────┐
│  IndexedDB  │         │  Security   │
│  & Service  │         │   Headers   │
│   Worker    │         │ Rate Limits │
└─────────────┘         └─────────────┘
```

## 📦 Tech Stack

| Layer | Technology |
|-------|------------|
| Frontend | React 18, Vite, TypeScript, Tailwind CSS |
| PWA | Workbox, Service Worker, IndexedDB |
| Relay | WebRTC DataChannel, QR codes |
| Maps | Leaflet + OpenStreetMap (free, no API key) |
| Backend | Node.js + Fastify |
| Database | PostgreSQL |
| Security | bcrypt, JWT, Helmet, Zod |

## 🔒 Security Features

- ✅ OWASP Top 10 compliant
- ✅ Parameterized SQL queries (no SQL injection)
- ✅ Rate limiting + CAPTCHA on SOS submission
- ✅ bcrypt password hashing
- ✅ HttpOnly, Secure, SameSite JWT cookies
- ✅ CSRF protection
- ✅ CSP, HSTS, security headers
- ✅ Input validation with Zod
- ✅ Phone number hashing (SHA-256)
- ✅ Message auto-expiry (48 hours)

## 🤖 What This App CANNOT Do

A PWA has inherent limitations:
- **No Bluetooth Direct** (use QR codes instead)
- **Limited background execution** (messages sync on app open)
- **No SMS integration** (use QR handoff)
- **WebRTC requires same network** (WiFi/hotspot)

## 📥 Installation

### Development

```bash
# Clone and install
git clone <repo-url>
cd ummeed

# Frontend
cd ummeed
npm install
npm run dev

# Backend
cd ../ummeed-backend
npm install
npm run dev

# Open http://localhost:5173
```

### Production (Docker)

```bash
docker-compose up -d
# Visit http://localhost:5173
```

### Build for Production

```bash
npm run build
# PWA-ready with service worker
```

## 🏃 Usage

1. **Install the PWA** (Add to Home Screen on mobile)
2. **Go offline** - app still works!
3. **Tap SOS button** → Select priority → Type or speak
4. **Messages queue locally** and relay when phones connect
5. **Family members** search by name to find safe status

## 📁 Project Structure

```
ummeed/
├── src/
│   ├── components/     # Reusable UI components
│   ├── pages/          # Main screens (SOS, Messages, Dashboard)
│   ├── hooks/          # Custom React hooks
│   ├── context/        # React context providers
│   ├── services/       # IndexedDB, Crypto, Relay
│   ├── types/          # TypeScript definitions
│   └── assets/         # Icons, sounds
├── public/             # PWA manifest, icons
├── vite.config.ts      # Vite + PWA config
└── index.css           # Tailwind imports
```

## 🚀 Deploy

### Frontend (Vercel)

```bash
npm run build
# Upload to Vercel or Netlify
```

### Backend (Render/Railway)

```bash
# Set environment variables in dashboard
npm run start
```

## 🔐 Environment Variables

**Frontend** (`.env`):
```
VITE_APP_NAME=Ummeed
VITE_GOOGLE_ANALYTICS=your-id
```

**Backend** (`.env`):
```
DATABASE_URL=postgresql://...
JWT_SECRET=random-32-chars
CAPTCHA_SECRET=your-captcha-key
```

## 📱 PWA Installation

On mobile:
1. Open app in Safari/Chrome
2. Tap Share → "Add to Home Screen"
3. Works offline! No app store needed.

## 🆘 Emergency Use

When disaster strikes:
1. Send SOS with priority tag
2. Phone relays via WiFi to other Ummeed users
3. Rescuers see map with priority colors
4. Family tracks safe status without internet

## 🛡️ Security Notes

- All messages are encrypted end-to-end
- Phone numbers are hashed (SHA-256) for privacy
- No personal data logged or stored longer than 48 hours
- Not a government app - for emergency use only

## 📄 License

MIT - Open source for emergency communication

## 👥 Contributing

Pull requests welcome! Focus on security, accessibility, and offline resilience.

---

**Built with ❤️ for Digital Survivors worldwide**