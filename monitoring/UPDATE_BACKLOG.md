# WFA UPDATE BACKLOG — Antrean Pembaruan & Evolusi Work From Anywhere (WFA)

> Menggunakan prinsip **Ratchet Rule**: setiap friksi, celah keamanan, atau kesalahan agen/manusia yang ditemukan di lapangan wajib diubah menjadi peningkatan aturan, *checklist*, atau sensor CI pada versi WFA berikutnya.

---

## Versi Saat Ini: `WFA v3.1` (`2026-12-01`)
- Penamaan resmi sistem **Work From Anywhere (WFA)** dengan identitas wajib awal kalimat `AG` dan versi (`[AG | WFA v3.1]`).
- Instruksi cepat perpindahan & eksekusi mode: `dev` dan `skripsi`.
- Penguatan standar keamanan `dev` dengan penerapan wajib **CSRF** lintas-stack + sensor statis lokal/CI.
- Sistem monitoring aktivitas (`ACTIVITY_LOG.jsonl`, `MONITORING_DASHBOARD.md`, `log-activity.ps1`, `review-monitoring.ps1`).

---

## Antrean Peningkatan (*Next Update Candidates — v3.2+*)

| ID | Tanggal | Sumber Temuan | Kategori | Deskripsi Peningkatan yang Diusulkan | Prioritas | Status |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `UPG-001` | `2026-12-01` | Inisialisasi v3.1 | `Security / CI` | Tambahkan integrasi uji dinamis CSRF otomatis (cURL/Playwright) pada tahap D5 untuk semua profile web. | `MEDIUM` | `[ ] Backlog` |
| `UPG-002` | `2026-12-01` | Inisialisasi v3.1 | `Monitoring` | Tambahkan ekspor ringkasan log monitoring bulanan untuk lampiran evaluasi proses skripsi. | `LOW` | `[ ] Backlog` |
