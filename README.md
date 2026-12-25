# Galeri Foto — Proyek Kelompok P13–P15 (PBO)

Aplikasi galeri foto berbasis Flutter dengan penyimpanan cloud Supabase

## Anggota Kelompok & Peran
| Daffa Alif Putra Suhodo | 25090051 | Mahasiswa A — Repo & Integrasi | `main` |
| Muhammad Izzul Muttaqin | 25090041 | Mahasiswa B — Data & Halaman Galeri | `setup/supabase` |
| Muhammad Izzul Muttaqin | 25090041 | Mahasiswa C — Form & Dokumentasi | `docs/readme` |

## Cara Setup Supabase
1. Buat proyek baru di [supabase.com](https://supabase.com).
2. Buka SQL Editor, lalu jalankan isi skrip `supabase/setup.sql`.
3. Pastikan tabel `photos`, kebijakan RLS, fitur Realtime, dan Storage bucket `photos` (public) sudah aktif.
4. Salin Project URL dan `anon` key dari Project Settings → API (jangan gunakan `service_role` key).

## Cara Menjalankan Proyek dengan `env.json`
1. Clone repositori:
   ```bash
   git clone [https://github.com/](https://github.com/)<username>/galeri-foto-kelompok<nomor>.git
   cd galeri-foto-kelompok<nomor>
   ```
2. Install dependensi Flutter:
   ```bash
   flutter pub get
   ```
3. Duplikasi file `env.example.json` menjadi `env.json`, lalu isi `SUPABASE_URL` dan `SUPABASE_ANON_KEY` dari anggota tim (jangan di-commit ke GitHub!).
4. Jalankan aplikasi:
   ```bash
   flutter run --dart-define-from-file=env.json
   ```

## Alur Kerja Branch (Git Workflow)
- `main`: branch utama yang terproteksi (hanya berubah lewat Pull Request + minimal 1 approval).
- Setiap anggota bekerja di branch fitur/tugas masing-masing (`setup/supabase`, `docs/readme`, dll.).
- Commit dibuat kecil dan deskriptif dengan awalan `feat:`, `fix:`, `docs:`, atau `chore:`.
- Setelah selesai, buka Pull Request (PR) ke `main`, minta review & komentar nyata dari anggota lain, lalu lakukan merge setelah mendapat approval.