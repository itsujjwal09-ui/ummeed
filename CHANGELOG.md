# Changelog

All notable changes to the Ummeed Emergency Communication app will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] - 2026-12-08

### Added
- Initial release of Ummeed emergency communication app
- PWA foundation with offline-first capabilities (IndexedDB, Service Worker)
- SOS page with 4 priority levels: Medical, Trapped, Water/Food, Safe
- Hindi and English voice-to-text input with typed fallback
- "I'm Safe" family finder feature with phone number hashing
- Messages page with status tracking (Waiting, Relayed, Delivered)
- Rescue dashboard with priority-based map display (Leaflet + OpenStreetMap)
- QR code relay as fallback for WebRTC
- End-to-end encryption using Web Crypto API (AES-GCM)
- Government-style UI with WCAG 2.1 AA compliance
- Dark mode and language toggle
- Background sync for offline message handling

### Security
- Phone numbers hashed with SHA-256 for privacy
- Message encryption at rest
- Input validation with Zod
- Rate limiting on SOS submission
- Security headers (CSP, HSTS, X-Content-Type-Options)
- OWASP Top 10 compliant backend API

### Fixed
- Initial PWA implementation ready for offline use

### Tech Stack
- React 18 + Vite + TypeScript
- Dexie.js for IndexedDB management
- Fastify backend with PostgreSQL
- Leaflet for maps
- Web Crypto API for encryption

## [Unreleased]

### Planned
- Android companion app for Bluetooth relay
- Push notifications via Service Worker
- Enhanced QR code chunking for large messages
- Background sync improvements
- Multi-language UI (more languages)
- Accessibility improvements
- Load testing and performance optimization