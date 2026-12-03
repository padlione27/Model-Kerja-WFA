# PROJECT STATUS — Work From Anywhere (WFA) v3.1 Control Board

> **Single Source of Truth:** Wajib dibaca di awal setiap sesi dan diverifikasi otomatis oleh `scripts/check-governance.ps1`, `.githooks/pre-commit`, serta `.github/workflows/ci.yml`.

---

## 1. Status Eksekusi Saat Ini

- **WFA_VERSION:** `v3.1`
- **ACTIVE_INSTRUCTION:** `skripsi` *(Instruksi cepat pengguna: `dev` | `skripsi`)*
- **ACTIVE_MODE:** `RESEARCH_AND_THESIS` *(Mapping otomatis: `dev` → `SOFTWARE_DEVELOPMENT` | `skripsi` → `RESEARCH_AND_THESIS`)*
- **STACK_PROFILE:** `web-php-mysql-pwa` *(Pilihan: `web-php-mysql-pwa` | `web-js-ts-fullstack` | `python-ai-ml-data` | `mobile-cross-platform` | `custom`)*
- **RESEARCH_METHOD:** `Design Science Research (DSR)` *(Contoh: `DSR` | `R&D` | `Eksperimental` | `Kuantitatif (SUS/TAM)` | `Kualitatif`)*
- **ACTIVE_PHASE:** `R1 — Identifikasi Masalah & Kajian Pustaka (Pra-Gate 1)`
- **ACTIVE_PURSUIT_GOALS:** `PG-RES-01`, `PG-SYNC-01`
- **HOTFIX_ACTIVE:** `false` *(Hanya `true` sementara jika ada bug kritikal saat uji lapangan)*
- **VERSI_CODE_FREEZE:** `-` *(Diisi tag/versi rilis setelah Gate 2 selesai)*
- **CI_SENSOR_STATUS:** `Belum dijalankan` *(Status `wfa-governance-gate`, `zero-leakage-check`, & `multi-stack-syntax-check`)*
- **TERAKHIR_DIPERBARUI:** `2026-12-01`

---

## 2. Memori Sesi Aktif (*Session Continuity*)

- **Tugas Aktif:** Inisialisasi Work From Anywhere (WFA) v3.1, profil stack, sistem monitoring, dan pengisian identitas proyek pada `PURSUIT_GOALS.md`.
- **Sub-langkah Berikutnya:**
  - [ ] Tetapkan `STACK_PROFILE` dan `RESEARCH_METHOD` sesuai topik proyek/skripsi.
  - [ ] Lengkapi Identitas Proyek di `PURSUIT_GOALS.md`.
  - [ ] Dokumentasikan observasi/data masalah awal di `riset/` dan draf Bab I di `skripsi/`.
  - [ ] Gunakan `scripts/switch-mode.ps1 -Instruction dev` setelah Gate 1 terpenuhi untuk memulai pengembangan.
- **Blocker / Keputusan Menunggu Owner:** `-`
- **Berkas Kritis Sesi Ini:** `AGENTS.md`, `PURSUIT_GOALS.md`, `monitoring/MONITORING_DASHBOARD.md`, `model-kerja-dual-track.md`

---

## 3. Checklist Gerbang Transisi (*Gate-Locked Checklists*)

### GATE 1: Mode `skripsi` (R1–R2) → Mode `dev` (`PG-SYNC-01`)
Syarat wajib sebelum beralih ke instruksi `dev` (`SOFTWARE_DEVELOPMENT`):
- [ ] Observasi awal / studi pendahuluan / analisis kebutuhan dataset terdokumentasi di `riset/`.
- [ ] Draf awal Bab I (Latar Belakang, Rumusan Masalah, Batasan Masalah) berstatus minimal `HUMAN_REVIEWED`.
- [ ] Spesifikasi kebutuhan fungsional, non-fungsional, aktor/arsitektur, dan batasan ruang lingkup disimpan di `gates/gate-1-srs-kebutuhan/`.
- [ ] Cakupan fitur & target `STACK_PROFILE` dikunci (*requirements freeze*).

### GATE 2: Mode `dev` (D1–D5) → Mode `skripsi` Lanjutan (`PG-SYNC-02`)
Syarat wajib sebelum beralih kembali ke instruksi `skripsi` (R3–R5):
- [ ] Arsitektur perangkat lunak, skema data/basis data/model, dan modul inti selesai sesuai `profiles/<STACK_PROFILE>.md` (`PG-DEV-01`).
- [ ] Seluruh fitur/model inti lulus uji fungsional & teknis internal (`PG-DEV-01`, `PG-DEV-04`).
- [ ] Seluruh kontrol keamanan eksisting **termasuk proteksi CSRF pada semua form/endpoint mutasi**, privasi UU PDP, Zero-Leakage, dan *Claim–Code Parity* terverifikasi (`PG-DEV-02`).
- [ ] Paket rilis/platform target (Web/PWA, API/Container, Mobile `.aab`/`.ipa`, atau Artefak Model) siap digunakan (`PG-DEV-03`).
- [ ] `scripts/check-governance.ps1` dan seluruh job `.github/workflows/ci.yml` lulus `0` error.
- [ ] Aplikasi dibekukan (*Code Freeze*) dan catatan versi disimpan di `gates/gate-2-rilis-freeze/`.

### GATE 3: Arsip Bukti Teknis → Analisis Bab IV (`PG-SYNC-02`)
Syarat pelengkap Gate 2 sebelum analisis Bab IV dimulai:
- [ ] Bukti pengujian teknis & keamanan (termasuk simulasi blokir serangan **CSRF 403**, SQLi, XSS, IDOR, atau evaluasi baseline/metrik model AI) tersimpan di `gates/gate-3-arsip-bukti-uji/`.
- [ ] Bukti performa/kualitas rilis (skor Lighthouse, latensi API, uji beban, atau responsivitas UI `48×48px`) tersimpan di `gates/gate-3-arsip-bukti-uji/`.
- [ ] Seluruh bukti verifikasi bebas rekayasa dan selaras dengan kode beku Gate 2.

---

## 4. Log *Hotfix* Terkendali *(Hanya Jika Ada Temuan Kritikal Saat Uji Lapangan)*

| ID Tiket | Tanggal | Deskripsi Bug / Celah Kritikal | Pursuit Goal Terkait | Status | Versi Freeze Baru |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `-` | `-` | *Belum ada tiket hotfix* | `-` | `-` | `-` |

---

## 5. Riwayat Perpindahan Mode (*Mode Transition Log*)

| Tanggal | Dari Mode | Ke Mode | Alasan / Gate Terpenuhi | Penanggung Jawab |
| :--- | :--- | :--- | :--- | :--- |
| `2026-12-01` | `-` | `RESEARCH_AND_THESIS` (`skripsi`) | Inisialisasi Work From Anywhere (WFA) v3.1 pada Fase R1 (Pra-Gate 1) | Mahasiswa / Peneliti Utama |
