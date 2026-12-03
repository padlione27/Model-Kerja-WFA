## Ringkasan Perubahan & Kepatuhan Model Kerja

- **Mode Aktif (`PROJECT_STATUS.md`):** `SOFTWARE_DEVELOPMENT` / `RESEARCH_AND_THESIS` *(hapus salah satu)*
- **Fase Aktif:** `[D1–D5 atau R1–R5]`
- **ID Pursuit Goal (`PURSUIT_GOALS.md`):** `[Contoh: PG-DEV-02 / PG-RES-02]`
- **Stack Profile:** `[web-php-mysql-pwa / web-js-ts-fullstack / python-ai-ml-data / mobile-cross-platform / custom]`

## Checklist Kepatuhan Wajib
- [ ] Perubahan hanya menyentuh direktori yang diizinkan oleh `ACTIVE_MODE` saat ini (tidak ada pelanggaran lintas-mode).
- [ ] Jika terdapat modifikasi kode saat `RESEARCH_AND_THESIS`, tiket di *Hotfix Log* `PROJECT_STATUS.md` sudah tercatat dan `HOTFIX_ACTIVE: true`.
- [ ] Tidak ada kredensial, file `.env`, kunci privat, atau data PII responden mentah yang ikut ter-commit.
- [ ] **Verification-Before-Completion:** Bukti uji sesi aktif (lint/test/build/log Gate 3 atau verifikasi DOI/skrip olah data) tercantum di bawah ini.

## Bukti Verifikasi Sesi Aktif
```text
[Tempel hasil perintah verifikasi: php -l / tsc / pytest / flutter test / check-governance.ps1 / tautan arsip bukti]
```
