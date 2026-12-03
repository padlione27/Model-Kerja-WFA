# Stack Profile: Web PHP 8.2+ – MySQL – PWA (Keamanan Berlapis & Mobile Wrapper)

Profil ini aktif apabila `STACK_PROFILE: web-php-mysql-pwa` tercantum pada `PROJECT_STATUS.md`.

## 1. Standar Arsitektur & Basis Data
- **Backend:** PHP 8.2+ berarsitektur OOP/MVC modular (pemisahan *View*, *Controller/Service*, dan *Model/Repository*).
- **Basis Data:** MySQL 8.0 / MariaDB (engine InnoDB), ternormalisasi minimal **3NF**, relasi *Primary Key* & *Foreign Key* (`ON DELETE RESTRICT`/`CASCADE`), indeks pada kolom pencarian, serta tabel *audit trail*.
- **Akses Data:** Wajib PDO Prepared Statements (`PDO::ATTR_EMULATE_PREPARES => false`), validasi tipe ketat (`filter_var`), dan akun user MySQL berhak akses minimal (*Least Privilege*, tanpa hak `DROP`/`FILE` untuk aplikasi).

## 2. Matriks Mitigasi Keamanan Siber (10 Kontrol Wajib — Mode Dev D3 & D5)

| Ancaman / Kebutuhan | Mekanisme Mitigasi Teknis | Bukti Verifikasi (Arsip Gate 3) |
| :--- | :--- | :--- |
| **SQL Injection (SQLi)** | PDO Prepared Statements tanpa emulasi + `filter_var` + *Least Privilege* DB user. | Uji payload `' OR '1'='1` pada login/parameter URL; ditolak tanpa ekspos error SQL. |
| **Cross-Site Scripting (XSS)** | `htmlspecialchars($val, ENT_QUOTES \| ENT_SUBSTITUTE, 'UTF-8')`, sanitasi HTML Purifier, header CSP. | Uji `<script>alert(1)</script>`; dirender sebagai teks biasa. |
| **CSRF** | Token `bin2hex(random_bytes(32))` per sesi + `hash_equals()` pada semua `POST`/`PUT`/`DELETE`. | Kirim form dari domain eksternal tanpa token valid; ditolak `403 Forbidden`. |
| **SameSite Cookie** | `samesite => 'Strict'` (atau `'Lax'`), `secure => true`, `httponly => true`, prefix `__Host-`. | Screenshot DevTools *Application > Cookies* menunjukkan flag aktif. |
| **Origin / Referer** | Verifikasi `$_SERVER['HTTP_ORIGIN']` / `HTTP_REFERER` (`parse_url()`) terhadap whitelist domain resmi. | Request `POST` cURL/Postman dengan `Origin` palsu diblokir *middleware*. |
| **Re-autentikasi** | Konfirmasi ulang password (`password_verify()`) + `$_SESSION['reauth_at']` (5–10 menit) untuk aksi kritikal. | Akses langsung endpoint sensitif tanpa re-auth dialihkan ke layar konfirmasi. |
| **Malware Upload** | Whitelist ekstensi + *magic bytes* (`finfo_file()`), re-encode gambar GD/Imagick, rename hash acak, blokir eksekusi PHP di `/uploads`. | Uji unggah `.php` disamarkan `.jpg` (*double extension/MIME spoofing*); ditolak. |
| **DDoS & Brute Force** | WAF/CDN, *Rate Limiting* berbasis IP & akun (Redis/APCu), serta CAPTCHA/Turnstile di titik login. | Uji *burst request* (JMeter/k6) mengembalikan `429 Too Many Requests`. |
| **Phishing & Spoofing** | DNS SPF/DKIM/DMARC, whitelist URL pada fitur *redirect* (anti-*Open Redirect*), header HSTS. | Cek MXToolbox (*Pass*) & uji `?redirect=https://situs-palsu.com` ditolak. |
| **OWASP Lainnya & UU PDP** | Anti-IDOR berbasis `user_id` + UUID publik; `session_regenerate_id(true)`; `PASSWORD_ARGON2ID`; `display_errors = Off`; *Gated Document Streaming* (`berkas.php`) & proteksi ganda Apache (`.htaccess`) + Nginx (`nginx.conf.example`). | Uji akses data user lain mengembalikan `403`; akses langsung `.env`/`/uploads` mengembalikan `403/404`. |

## 3. Standar PWA & Publikasi Mobile (Fase D4)
- **Web App Manifest (`manifest.json`):** `name`, `short_name`, `start_url`, `display: "standalone"`, ikon `192x192` & `512x512` (termasuk varian `maskable`).
- **Service Worker (`sw.js`):** *Cache-First* untuk aset statis, *Network-First* + `offline.html` untuk halaman dinamis, **dilarang keras** meng-cache halaman/API yang memerlukan sesi login.
- **HTTPS Wajib & Wrapper Mobile:** TLS aktif; publikasi Play Store via **TWA (Bubblewrap CLI + `/.well-known/assetlinks.json`)** atau **Capacitor** jika butuh API perangkat keras *native*.
- **UI Mobile:** Target sentuh minimal `48×48px` dan lengkapi state *Loading, Empty, Error, Success*.

## 4. Perintah Verifikasi Minimum Sesi Dev
- `php -l` pada seluruh berkas PHP yang diubah (`0` error).
- Uji UI & responsivitas mobile + cek `403/404` pada `.env` dan `/uploads`.
