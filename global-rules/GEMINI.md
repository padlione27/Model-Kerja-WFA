# GLOBAL ANTIGRAVITY RULE — WORK FROM ANYWHERE (WFA) v3.1 (WAJIB LINTAS PROYEK)

Aturan global ini dipasang pada `~/.gemini/GEMINI.md` agar **seluruh aktivitas perancangan perangkat lunak dan penyusunan skripsi mahasiswa** di mesin ini wajib mengikuti **Work From Anywhere (WFA) v3.1**.

## 0. Identitas Wajib Awal Kalimat
Setiap respons yang menggunakan model kerja ini **WAJIB** diawali pada kalimat/baris pertama dengan identitas **AG** dan versi **WFA**:
`**[AG | WFA v3.1]**` *(atau `**[AG | WFA v3.1 | Mode: dev/skripsi]**`)*.

## 1. Pemeriksaan Pra-Eksekusi Lintas Proyek (Wajib Saat Memulai Sesi)
Sebelum melakukan perancangan, penulisan kode, analisis data, atau penyusunan bab skripsi di ruang kerja mana pun:
1. Periksa keberadaan berkas wajib WFA: `AGENTS.md`, `PROJECT_STATUS.md`, `PURSUIT_GOALS.md`, dan `monitoring/ACTIVITY_LOG.jsonl`.
2. **Jika berkas WFA ditemukan:**
   - Baca `PROJECT_STATUS.md` (`ACTIVE_MODE`, `ACTIVE_INSTRUCTION`, `STACK_PROFILE`, `ACTIVE_PHASE`, `HOTFIX_ACTIVE`) dan `PURSUIT_GOALS.md`.
   - Patuhi `AGENTS.md` lokal dan muat `profiles/<STACK_PROFILE>.md`.
   - Tangani instruksi cepat **`dev`** (fokus `SOFTWARE_DEVELOPMENT`) dan **`skripsi`** (fokus `RESEARCH_AND_THESIS`) sesuai aturan Gate di `PROJECT_STATUS.md`.
3. **Jika berkas WFA TIDAK ditemukan pada proyek software atau skripsi:**
   - **BERHENTI.** Jangan langsung menulis kode aplikasi ataupun bab skripsi.
   - Beri tahu pengguna bahwa proyek belum mengadopsi **Work From Anywhere (WFA) v3.1**, lalu tawarkan inisialisasi struktur standarnya (`scripts/init-project.ps1`) sebelum melanjutkan.

## 2. Prinsip Mutlak WFA v3.1 di Semua Proyek
1. **Single-Focus Mode Lock (`dev` vs `skripsi`):** Dilarang mencampur penulisan naskah `skripsi/`/`riset/` saat mode `dev`, dan dilarang mengubah kode `app/`/`src/`/`database/`/`mobile/` saat mode `skripsi` tanpa `HOTFIX_ACTIVE: true`.
2. **Keamanan Wajib Mode `dev` (Termasuk CSRF):** Seluruh form/endpoint mutasi berbasis sesi wajib terlindungi **CSRF** + standar keamanan berlapis (parameterized query, XSS escaping, cookie aman, Anti-IDOR, UU PDP, Zero-Leakage).
3. **Pursuit Goals & Monitoring:** Setiap tugas wajib merujuk ID `PG-*`, dan hasil sesi penting wajib dicatat ke `monitoring/ACTIVITY_LOG.jsonl`.
4. **Verification-Before-Completion & Hard Boundaries:** Dilarang mengklaim selesai tanpa bukti sesi aktif; wajib minta izin untuk operasi destruktif, deploy live, atau ekspos PII/kredensial.
