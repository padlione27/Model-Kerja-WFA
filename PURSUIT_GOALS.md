# PURSUIT GOALS PROYEK — WORK FROM ANYWHERE (WFA) v3.1 (PERANCANGAN PERANGKAT LUNAK & SKRIPSI MAHASISWA)

Dokumen ini adalah piagam sasaran utama (*North Star Goals*) proyek di bawah **Work From Anywhere (WFA) v3.1**. **Seluruh aktivitas mode `dev` maupun mode `skripsi` wajib mengacu pada ID Goal di bawah ini.**

---

## Identitas Proyek *(Wajib Diisi Sebelum Memulai Fase R1/D1)*
- **Judul Skripsi / Proyek:** `[Isi Judul Skripsi / Proyek Perangkat Lunak]`
- **Nama Sistem / Perangkat Lunak:** `[Isi Nama Aplikasi / Model / Sistem]`
- **Stack Profile Aktif:** `[web-php-mysql-pwa | web-js-ts-fullstack | python-ai-ml-data | mobile-cross-platform | custom]`
- **Metodologi Penelitian:** `[DSR | R&D | Eksperimental | Kuantitatif | Kualitatif]`
- **Objek / Lokasi Penelitian:** `[Isi Instansi / Domain / Dataset]`
- **Mahasiswa / Peneliti Utama:** `[Isi Nama Mahasiswa / NIM]`

---

## 1. Pursuit Goals Sinkronisasi Gerbang (*Gate Goals*)

| ID Goal | Nama Goal | Kriteria Keberhasilan (Acceptance Criteria) | Bukti Verifikasi | Status |
| :--- | :--- | :--- | :--- | :--- |
| **`PG-SYNC-01`** | **Gate 1: Kebutuhan & Ruang Lingkup Terkunci** | Kebutuhan fungsional, non-fungsional, batasan masalah, & `STACK_PROFILE` disepakati sebelum *coding* dimulai. | Dokumen SRS/kebutuhan di `gates/gate-1-srs-kebutuhan/` | `[ ] Belum` |
| **`PG-SYNC-02`** | **Gate 2 & 3: Rilis Beku & Arsip Bukti Teknis** | Perangkat lunak berstatus *Code Freeze* (stabil untuk uji skripsi), CI Governance & Secret Guard hijau, serta seluruh bukti uji teknis tersimpan lengkap. | Catatan rilis di `gates/gate-2-rilis-freeze/` & log di `gates/gate-3-arsip-bukti-uji/` | `[ ] Belum` |

---

## 2. Pursuit Goals Jalur Perancangan & Pengembangan Perangkat Lunak (`ACTIVE_MODE: SOFTWARE_DEVELOPMENT`)

| ID Goal | Fase | Sasaran Utama (*Pursuit Goal*) | Kriteria Keberhasilan Terukur (KPI) | Bukti Verifikasi | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **`PG-DEV-01`** | D1–D2 | **Desain Arsitektur & Implementasi Inti Berkualitas** | Pemodelan sistem (UML/C4/Flowchart) & skema data/basis data/dataset valid sesuai `profiles/<STACK_PROFILE>.md`; kode modular, bersih, & lulus syntax/type check. | Dokumen desain, skema data di `database/`, & kode di `app/` atau `src/` | `[ ] Belum` |
| **`PG-DEV-02`** | D3 & D5 | **Keamanan Berlapis, CSRF, Privasi UU PDP & *Zero-Leakage*** | Seluruh kontrol keamanan sesuai `STACK_PROFILE` **termasuk proteksi wajib CSRF** pada semua form/endpoint mutasi (`403` untuk request tanpa token valid) terimplementasi; proteksi rahasia (Gitleaks lulus); perlindungan PII (UU No. 27/2022 PDP); serta *Claim–Code Parity*. | Laporan audit keamanan, bukti uji CSRF `403`, CI `zero-leakage-check`, & log di `gates/gate-3-arsip-bukti-uji/` | `[ ] Belum` |
| **`PG-DEV-03`** | D4–D5 | **Kesiapan Rilis, Performa & Lintas Platform** | Artefak siap pakai di target platform (Web/PWA, API/Container, Mobile `.aab`/`.ipa`, atau Pipeline/Model terpaket), memenuhi standar UI/UX atau metrik performa target. | Artefak build rilis & laporan performa di `gates/gate-3-arsip-bukti-uji/` | `[ ] Belum` |
| **`PG-DEV-04`** | D5 | **Verifikasi Fungsional & Kepatuhan *Mode Lock*** | 100% skenario uji fungsional/integrasi internal lulus tanpa *bug blocker* (*Verification-Before-Completion*) dan lulus `check-governance.ps1` / CI Gate. | Log hasil test sesi aktif, output `check-governance.ps1`, & tag *Code Freeze* | `[ ] Belum` |

---

## 3. Pursuit Goals Jalur Penelitian & Penyusunan Skripsi Mahasiswa (`ACTIVE_MODE: RESEARCH_AND_THESIS`)

| ID Goal | Fase | Sasaran Utama (*Pursuit Goal*) | Kriteria Keberhasilan Terukur (KPI) | Bukti Verifikasi | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **`PG-RES-01`** | R1–R2 | **Masalah Valid, Pustaka Terverifikasi & Metodologi Tepat** | Urgensi masalah didukung data awal; kajian pustaka 100% bebas halusinasi sitasi (terverifikasi DOI/sumber, nol tanda `[BELUM TERVERIFIKASI]` di final); Bab III merancang metode & instrumen valid/reliabel. | Draf Bab I–III di `skripsi/` & instrumen/uji kelayakan di `riset/` | `[ ] Belum` |
| **`PG-RES-02`** | R3–R4 | **Pengumpulan & Analisis Data Empiris *Reproducible*** | Pengujian lapangan/eksperimen pada artefak *Code Freeze* terlaksana sesuai prosedur; data mentah *immutable*; olahan data & metrik Gate 3 dapat dihitung ulang via skrip analisis tanpa manipulasi (*no cherry-picking*). | Data mentah, skrip olah data, & tabulasi hasil di `riset/` | `[ ] Belum` |
| **`PG-RES-03`** | R5 | **Sintesis Pembahasan & Naskah Skripsi Siap Sidang** | Bab IV menjawab seluruh rumusan masalah Bab I merujuk bukti empiris & teori Bab II (*Claim–Evidence Parity*); Bab V konsisten; bahasa baku EYD V bebas klise AI; memuat catatan transparan penggunaan AI. | Naskah lengkap Bab I–V berstatus `APPROVED_FOR_USE`/`LOCKED` di `skripsi/` | `[ ] Belum` |

---

## 4. Aturan Evaluasi Terhadap Pursuit Goals
- **Setiap aktivitas di proyek wajib mengacu minimal 1 ID `PG-*` yang sesuai dengan `ACTIVE_MODE` di `PROJECT_STATUS.md`.**
- **Penambahan fitur, perubahan variabel riset, atau penyesuaian target di luar tabel di atas hanya sah setelah dicatat di dokumen ini dan disetujui mahasiswa/pembimbing.**
