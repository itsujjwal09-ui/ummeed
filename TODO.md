# Ummeed TODO

## Production Checklist

### ✅ Completed
- [x] PWA foundation with service worker
- [x] IndexedDB storage with Dexie.js
- [x] SOS page with priority tagging
- [x] Hindi/English voice input
- [x] Offline message storage
- [x] Encryption service (Web Crypto API)
- [x] Messages page with status tracking
- [x] Find Someone page (family finder)
- [x] Rescue Dashboard (Leaflet map)
- [x] Settings page
- [x] App shell layout
- [x] Dark mode toggle
- [x] Language toggle
- [x] PWA manifest and icons
- [x] Docker configuration
- [x] Backend API with security
- [x] PostgreSQL schema
- [x] Rate limiting
- [x] JWT authentication
- [x] Input validation
- [x] Security headers
- [x] Voice recording indicator
- [x] QR code relay stub
- [x] Context providers

## Next Steps

### Critical for Presentation
- [ ] Generate actual PWA icons (192px, 512px PNGs)
- [ ] Create alert sound file (SOS.mp3)
- [ ] Add OpenStreetMap tiles URL
- [ ] Create screenshot assets
- [ ] Test PWA installation
- [ ] Test offline functionality
- [ ] Verify service worker caching
- [ ] Run typecheck (`npm run typecheck`)

### Backend Completion
- [ ] Add real PostgreSQL connection
- [ ] Implement user registration/login
- [ ] Add message encryption at API level
- [ ] Add rate limiting middleware
- [ ] Add CSRF protection
- [ ] Add CAPTCHA integration
- [ ] Set up environment variables
- [ ] Add API documentation (OpenAPI)

### Testing
- [ ] Unit tests for crypto service
- [ ] Unit tests for storage service
- [ ] E2E tests for SOS flow
- [ ] Offline scenario tests
- [ ] PWA installability test
- [ ] Accessibility audit

### Polish
- [ ] Add loading states
- [ ] Add error boundaries
- [ ] Add retry logic
- [ ] Add message TTL cleanup
- [ ] Add battery status indicator
- [ ] Add connection status indicator
- [ ] Optimize bundle size

## Deployment Readiness

### Frontend
- [ ] Build (`npm run build`)
- [ ] PWA installable
- [ ] Service worker registered
- [ ] Offline working
- [ ] Lighthouse audit (score > 90)

### Backend
- [ ] Environment variables set
- [ ] Database migrations
- [ ] Health check endpoint
- [ ] Docker image built
- [ ] Deployed to Render/Railway

## Notes

1. **Backend**: Currently uses in-memory storage. Need PostgreSQL for production.
2. **QR Relay**: Stubbed - need actual QR code generation library.
3. **WebRTC**: Requires signaling server or same network.
4. **Geolocation**: Uses browser API directly.