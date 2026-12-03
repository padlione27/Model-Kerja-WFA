# Stack Profile: Web Modern JS/TS Full-Stack (Node.js / Next.js / React / Vue / REST-GraphQL)

Profil ini aktif apabila `STACK_PROFILE: web-js-ts-fullstack` tercantum pada `PROJECT_STATUS.md`.

## 1. Standar Arsitektur & Basis Data
- **Type Safety:** Wajib TypeScript *strict mode* (`"strict": true`) atau validasi skema runtime (`Zod`/`Valibot`) di seluruh batas API.
- **Pemisahan Lapisan:** Pisahkan *UI Components*, *Route/Controller*, *Service/Business Logic*, dan *Repository/ORM* (Prisma/Drizzle/TypeORM/Knex).
- **Basis Data:** Skema relasional ternormalisasi (3NF) atau dokumen terstruktur dengan indeks jelas, migrasi berversi, dan *parameterized queries* (dilarang string concatenation SQL/NoSQL).

## 2. Standar Keamanan & Privasi Wajib (Mode Dev D3 & D5)
- **Injection & XSS:** Gunakan *parameterized ORM/query*, hindari `dangerouslySetInnerHTML` tanpa sanitasi (`DOMPurify`), dan terapkan header *Content Security Policy* (CSP).
- **Auth, Session & Cookie:** Cookie sesi wajib `HttpOnly; Secure; SameSite=Lax/Strict`; hashing password via `Argon2id` atau `bcrypt` (cost memadai); rotasi token & *rate limiting* di endpoint autentikasi.
- **CSRF, CORS & Anti-IDOR:** Whitelist `CORS` eksplisit (dilarang wildcard `*` bersama `credentials: true`); verifikasi kepemilikan `user_id` di setiap query mutasi/baca (*server-side authorization*).
- **Zero-Leakage & UU PDP:** Rahasia hanya di `.env` (server-side, jangan pernah diekspos ke prefix publik seperti `NEXT_PUBLIC_*`/`VITE_*`); berkas privat disajikan lewat *signed URL* atau *gated stream endpoint*.

## 3. Standar UI/UX, PWA & Kualitas Kode
- Responsif *mobile-first* dengan target sentuh minimal `48×48px` dan state lengkap (*Loading, Empty, Error, Success*).
- Jika mengadopsi PWA/Service Worker: dilarang meng-cache respons API privat/terautentikasi.

## 4. Perintah Verifikasi Minimum Sesi Dev
- Typecheck (`tsc --noEmit`), Linter (`eslint`/`biome`), Unit/E2E Test (`vitest`/`jest`/`playwright`), dan `npm audit` / cek secret.
