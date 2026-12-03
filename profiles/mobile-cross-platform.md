# Stack Profile: Aplikasi Mobile Native / Cross-Platform (Flutter / Kotlin / Swift / React Native)

Profil ini aktif apabila `STACK_PROFILE: mobile-cross-platform` tercantum pada `PROJECT_STATUS.md`.

## 1. Standar Arsitektur Aplikasi Mobile
- **Clean Modular Architecture:** Pisahkan lapisan *Presentation/UI*, *State Management/ViewModel*, *Domain/UseCase*, dan *Data/Repository*.
- **Offline & Network Resilience:** Tangani kondisi tanpa jaringan, *timeout*, *retry* aman, serta tampilkan state UI lengkap (*Loading, Empty, Error, Offline, Success*).
- **Aksesibilitas & Ergonomi Sentuh:** Target sentuh minimal `48×48dp/px`, kontras memadai, dan hormati *safe-area* layar perangkat.

## 2. Standar Keamanan Mobile (OWASP MASVS), CSRF WebView/Session & Privasi UU PDP
- **Penyimpanan Aman:** Token/kredensial hanya disimpan di *Android Keystore* / *iOS Keychain* (`flutter_secure_storage` / `EncryptedSharedPreferences`); **dilarang keras** menyimpan token di `SharedPreferences`/`AsyncStorage` polos atau *hardcoded API key* di kode klien.
- **Keamanan Jaringan & CSRF:** Wajib HTTPS/TLS (nonaktifkan `cleartextTraffic` di produksi) dan terapkan *certificate pinning* bila relevan. Gunakan Bearer Token stateless pada header `Authorization` untuk REST API; apabila aplikasi memakai WebView atau endpoint berbasis sesi/cookie, wajib sertakan token **CSRF** (`X-CSRF-Token`) pada setiap permintaan mutasi (`POST`/`PUT`/`PATCH`/`DELETE`).
- **Izin Minimum (*Least Privilege Permissions*):** Hanya minta izin perangkat (kamera, lokasi, penyimpanan) saat dibutuhkan dengan penjelasan persetujuan privasi yang jelas.
- **Rilis Bersih:** Nonaktifkan mode debug/logging sensitif pada build rilis (`release` / `.aab` / `.ipa`), pastikan *signing keystore* tidak pernah di-commit ke Git.

## 3. Perintah Verifikasi Minimum Sesi Dev
- Analisis statis (`flutter analyze` / `./gradlew lint`), unit/widget test (`flutter test` / `./gradlew test`), dan bukti build paket rilis bersih untuk Gate 2.
