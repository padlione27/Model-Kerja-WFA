# Stack Profile: Python – AI / Machine Learning / Data Science / Backend API

Profil ini aktif apabila `STACK_PROFILE: python-ai-ml-data` tercantum pada `PROJECT_STATUS.md`.

## 1. Standar Rekayasa Kode, Keamanan Web/API & Lingkungan
- **Struktur Proyek:** Pisahkan kode produksi/pipeline (`app/` atau `src/`), manajemen dependensi (`pyproject.toml` / `requirements.txt` berversi tetap), dan konfigurasi (`.env`, tidak pernah di-commit).
- **Kualitas & Keamanan Web/API (Termasuk CSRF):** Modular, fungsi terketik (*type hints*), dan bebas logika duplikat. Jika membangun layanan web/API (Django/Flask/FastAPI):
  - **Proteksi CSRF Wajib:** Untuk seluruh form HTML atau endpoint mutasi berbasis sesi/cookie (`POST`, `PUT`, `PATCH`, `DELETE`), wajib aktifkan middleware/token CSRF (`CsrfViewMiddleware` di Django, `Flask-WTF CSRFProtect`, atau token CSRF synchronizer/double-submit dengan verifikasi `hmac.compare_digest()`), serta cookie `HttpOnly; SameSite=Strict/Lax; Secure`.
  - Terapkan validasi skema (`Pydantic`), ORM/parameterized SQL, *rate limiting*, autentikasi aman, dan *Gated Document Streaming* untuk berkas privat.

## 2. Standar Khusus AI/ML & Reproducibility (Krusial untuk Skripsi AI/Data)
- **Anti-Data-Leakage:** Pemisahan *train / validation / test split* wajib dilakukan **sebelum** *preprocessing* statistik (scaling, imputasi, SMOTE/oversampling, feature selection).
- **Reproducibility:** Wajib mengunci *random seed* (`random`, `numpy`, `torch`/`tensorflow`, `scikit-learn`) serta mencatat versi library dan konfigurasi hyperparameter di skrip/eksperimen.
- **Baseline & Evaluasi Adil:** Wajib membandingkan model usulan dengan *baseline* sederhana; gunakan metrik yang sesuai karakteristik data (misal `Precision/Recall/F1/PR-AUC` untuk data tidak seimbang, bukan hanya `Accuracy`; `MAE/RMSE/R²` untuk regresi).
- **Integritas Dataset & UU PDP:** Data mentah bersifat *immutable* (jangan ditimpa); data pribadi/subjek penelitian wajib dianonimkan sebelum pemrosesan atau pemodelan.
- **Claim–Code Parity:** Seluruh angka akurasi, confusion matrix, dan waktu latensi yang dilaporkan di Bab IV wajib dihasilkan langsung oleh skrip evaluasi tersimpan di repositori (dilarang memoles/mengarang metrik).

## 3. Perintah Verifikasi Minimum Sesi Dev
- `python -m py_compile` / `ruff check` / `pytest` (0 gagal) + log keluaran skrip evaluasi model tersimpan ke `gates/gate-3-arsip-bukti-uji/`.
