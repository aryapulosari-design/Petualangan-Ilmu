# Petualangan Ilmu

Aplikasi belajar interaktif lintas mata pelajaran untuk kelas 1–6 SD, dengan jalur pemrograman Python dan pengayaan literasi digital untuk SMP. Siswa dapat membaca materi, mengerjakan kuis, mengumpulkan XP, dan mengikuti kelas bersama tutor.

[Buka Petualangan Ilmu di Vercel](https://petualangan-ilmu.vercel.app) · [Belajar Python](https://petualangan-ilmu.vercel.app/pemrograman-smp) · [Masuk](https://petualangan-ilmu.vercel.app/login)

Bagikan **https://petualangan-ilmu.vercel.app** kepada siswa. Situs tetap bisa dibuka saat komputer pengelola mati. Untuk mencoba aplikasi tanpa akun sungguhan, gunakan [demo lokal](#jalankan-di-komputer).

## Daftar isi

- [Alur penggunaan](#alur-penggunaan)
- [Fitur](#fitur)
- [Jalankan di komputer](#jalankan-di-komputer)
- [Mode demo dan Supabase](#mode-demo-dan-supabase)
- [Pasang database ringan](#pasang-database-ringan)
- [Perintah pengembangan](#perintah-pengembangan)
- [Build dan deployment](#build-dan-deployment)
  - [Menerbitkan pembaruan](#menerbitkan-pembaruan)
- [Struktur proyek](#struktur-proyek)
- [Status dan dokumentasi](#status-dan-dokumentasi)
- [Mengatasi masalah umum](#mengatasi-masalah-umum)

## Alur penggunaan

**Belajar mandiri.** Buka [Belajar Python](https://petualangan-ilmu.vercel.app/pemrograman-smp) tanpa login. Pilih modul, tekan **Jalankan** di tab **Contoh**, lalu coba **Tantangan** dan pilih **Uji contoh**. Draf tantangan tersimpan di tab browser yang sama. Untuk mengumpulkannya ke tutor, buka tugas dari **Kelas saya**.

**Belajar bersama tutor**

1. Admin memeriksa dan menerbitkan materi, lalu memberi akses tutor kepada pengajar yang sudah diverifikasi.
2. Tutor membuat kelas sesuai tingkat siswa, membagikan kode kelas, dan memberikan tugas.
3. Siswa [mendaftar](https://petualangan-ilmu.vercel.app/register), mengonfirmasi email, lalu [masuk](https://petualangan-ilmu.vercel.app/login). Di **Kelas saya**, masukkan kode dari tutor.
4. Siswa membuka tugas dan mengirim jawaban. Untuk tugas Python, pilih **Buka latihan Python**, lalu kirim kode dan refleksi dari editor. Tutor meninjau kiriman dan memberikan nilai serta komentar.

**Mengelola situs**

| Layanan | Kapan digunakan |
| --- | --- |
| [GitHub](https://github.com/aryapulosari-design/Petualangan-Ilmu) | Menyimpan kode dan riwayat perubahan melalui commit dan push. |
| [Vercel](https://vercel.com/aryas-projects-e3577003/petualangan-ilmu) | Menerbitkan versi website yang dibuka siswa. |
| [Supabase](https://supabase.com/dashboard) | Mengelola akun, materi, progres, nilai, dan berkas tugas. |

Saat ini, setelah push ke GitHub, pengelola masih perlu [menerbitkan pembaruan di Vercel](#menerbitkan-pembaruan). Materi yang diterbitkan melalui studio admin dapat dimuat ulang dari Supabase tanpa rilis kode baru. Perubahan struktur database memerlukan migrasi terpisah.

## Fitur

| Pengguna | Fitur utama                                                               |
| -------- | ------------------------------------------------------------------------- |
| Siswa    | Pilih kelas, baca materi, kerjakan kuis, lihat pembahasan, XP dan progres |
| Tutor    | Buat kelas, bagikan kode bergabung, beri tugas, nilai dan komentar        |
| Admin    | Kelola materi dan soal, impor JSON/CSV, tinjau publikasi dan akses tutor  |

Materi mendukung teks, dialog komik, caption ilustrasi, mini-check, dan video opsional. Pada mode Supabase, penilaian kuis dan pemberian XP dilakukan oleh server.

**Komputer & Literasi Digital SMP** tersedia di `/komputer-smp`. Tiga modul kelas VII memakai studi kasus spesifikasi, pengelolaan berkas proyek, dan keamanan akun. Di Supabase, kelola materi dan soal dari [seed draf Komputer SMP](database/seed-komputer-smp.sql).

**Kelas Pemrograman SMP** adalah jalur Python dasar untuk kelas VII–IX. Buka `/pemrograman-smp` untuk menggunakan editor dan lima modul. Koneksi dibutuhkan saat browser mengunduh mesin Python. Draf tantangan bertahan setelah halaman dimuat ulang di tab yang sama. Untuk mengumpulkan kode dan refleksi, admin menerbitkan materi yang sudah ditinjau, tutor membuat kelas sesuai tingkat dan membagikan tugas, lalu murid bergabung dengan kode kelasnya.

**Pilot SD kelas 3** memakai empat pertemuan dengan kegiatan konkret, menyimak, peta lingkungan, dan musyawarah. Gunakan [panduan kegiatan dan penilaian](docs/PANDUAN-BAHAN-AJAR.md#pilot-kkm-kelas-3-sd).

Setiap modul SMP punya pembahasan konsep, latihan tambahan, dan tautan bacaan rujukan. Di ruang Python, pilih **Baca materi lengkap** untuk membuka pembahasan di bawah editor.

Teknologi: **React, Vite, Tailwind CSS, React Router, dan Supabase**. Pengujian memakai Node.js Test Runner, Happy DOM, dan PGlite.

### Tampilan petualangan

Gaya claymorphism memakai Fredoka dan Nunito, tombol tekan 3D, serta tema coral/amber untuk Numeria, sky/lavender untuk Kata, dan emerald/mint untuk Eksplora. Enam karakter SVG—Rubi, Bobo, Tobi, Kiki, Momo dan Piko—memiliki ekspresi dan animasi kecil.

Framer Motion menangani pulau mengapung, perpindahan adegan komik, confetti dan XP bar. Animasi menghormati pengaturan kurangi gerakan, dapat dijeda, dan berhenti saat tab tersembunyi. Suara Web Audio bersifat opt-in dan tidak mengunduh MP3. Pada kuis Supabase, reaksi benar/salah ditampilkan setelah penilaian server; mini-check materi bersifat latihan tanpa tambahan XP.

## Jalankan di komputer

Siapkan **Git** dan **Node.js 22.12 atau lebih baru**, beserta npm. Instalasi proyek telah diuji memakai Node.js 24.19.0.

```sh
git clone https://github.com/aryapulosari-design/Petualangan-Ilmu.git petualangan-ilmu
cd petualangan-ilmu
npm ci
npm run dev
```

Buka **http://127.0.0.1:5173** dan biarkan terminal tetap berjalan. Tanpa konfigurasi tambahan, aplikasi memakai mode demo.

Di Windows, setelah dependensi terpasang, kamu juga dapat menjalankan `JALANKAN-LOKAL.cmd` dari folder proyek.

## Mode demo dan Supabase

| Mode     | Perlu database? | Penyimpanan progres               |
| -------- | --------------- | --------------------------------- |
| Demo     | Tidak           | Browser dan alamat/port yang sama |
| Supabase | Ya              | Akun dan database proyek Supabase |

**Mencoba demo:** masuk sebagai siswa, pilih kelas, buka materi, lalu kerjakan kuis. Mode tutor dan admin tersedia untuk mencoba alur kelas serta pengelolaan konten. Gunakan data rekaan pada demo.

Mode demo memuat paket materi yang lebih besar untuk eksplorasi. Paket demo tidak otomatis dimasukkan ke database Supabase, dan bank soal demo tidak disertakan pada build produksi Supabase.

### Mengaktifkan Supabase

1. Pasang skema dan seed melalui [panduan database ringan](#pasang-database-ringan).
2. Salin `.env.example` menjadi `.env.local` di folder proyek.
3. Isi konfigurasi berikut dengan nilai proyekmu, lalu mulai ulang server:

```dotenv
VITE_APP_MODE=supabase
VITE_SUPABASE_URL=https://PROJECT_ID.supabase.co
VITE_SUPABASE_PUBLISHABLE_KEY=YOUR_PUBLISHABLE_KEY
```

Variabel `VITE_*` dapat dibaca browser. Gunakan **publishable key** atau legacy anon key; simpan kredensial server di lingkungan server. `.env.local` sudah diabaikan Git.

Atur Email/Password Auth serta Site URL dan Redirect URLs untuk `/auth/callback` dan `/reset-password`. Akun baru memperoleh peran siswa; pengangkatan admin pertama dilakukan pemilik database. Rincian ada di [panduan operasional](docs/OPERASIONAL.md).

Pendaftaran meminta nama panggilan, kelas, email, dan kata sandi. Aktifkan konfirmasi email di Supabase. Setelah email terverifikasi, siswa masuk dengan email dan kata sandi. Avatar bisa diganti dari profil.

## Pasang database ringan

Untuk proyek yang akan dipakai murid, mulai dengan [seed draf dasar](database/seed.sql), [seed Komputer SMP](database/seed-komputer-smp.sql), dan [seed Python SMP](database/seed-pemrograman-smp.sql). Admin menerbitkan bab yang sudah ditinjau guru.

[Paket komik ringan lama](database/seed_materi_lengkap.sql) memiliki cakupan berikut. Gunakan pada database uji karena file ini langsung menandai materi sebagai published sementara review guru masih diperlukan.

| Isi                  |                               Jumlah |
| -------------------- | -----------------------------------: |
| Mata pelajaran       | 3: Matematika, Bahasa Indonesia, IPA |
| Kelas                |                                  1–6 |
| Materi               |      36: dua bab per kelas/pelajaran |
| Soal                 |            216: enam soal per materi |
| Kesulitan per materi |             2 easy, 2 medium, 2 hard |

### Urutan pemasangan pada proyek Supabase baru

Jalankan melalui SQL Editor sebagai pemilik database:

1. [Migration 001 — skema awal](database/migrations/202610160001_initial_schema.sql).
2. [Migration 002 — fitur platform](database/migrations/202610160002_platform_features.sql).
3. [Migration 003 — penyimpanan privat](database/migrations/202610160003_private_storage.sql).
4. [Migration 004 — editor soal](database/migrations/202610160004_editor_questions.sql).
5. [Migration 005 — avatar Kiki, Momo dan Piko](database/migrations/202610180005_adventure_avatars.sql).
6. [Migration 006 — dukungan kelas VII dan Fase D](database/migrations/202611280006_grade_7_python.sql).
7. [Migration 007 — perluasan draf materi SMP](database/migrations/202611290007_expand_smp_material.sql).
8. [Migration 008 — Python SMP kelas VII–IX dan pengelolaan kelas](database/migrations/202612130008_python_smp_dan_pengelolaan_kelas.sql).
9. Pasang [seed draf dasar](database/seed.sql) dan paket yang dibutuhkan, termasuk [Komputer SMP](database/seed-komputer-smp.sql) dan [Python SMP](database/seed-pemrograman-smp.sql).
10. Jalankan [verifikasi skema](database/verify-setup.sql) dan [fitur platform](database/verify-platform.sql).

Jika migration sudah terpasang, periksa versinya lalu lanjutkan dengan seed yang dibutuhkan. Migration awal ditujukan untuk database baru. Paket tambahan 72 bab, draf kurikulum, dan seed buku bisa dipasang sesuai kebutuhan review.

Jika proyek sudah memakai migration 001–007, tambahkan migration 008 lalu jalankan ulang seed Python SMP untuk mengisi kelas VIII–IX. Profil dan progres lama tetap digunakan.

### Cara menghemat penyimpanan

- Teks materi disimpan sekali dalam `content.scenes`; aplikasi membentuk tampilan bacanya saat diperlukan.
- Kolom `blocks` tetap berupa array kosong untuk kompatibilitas skema.
- Database menyimpan URL media, tanpa menyertakan binary atau base64 gambar/video.
- ID materi dan soal tetap konsisten; seed dapat dijalankan ulang tanpa membuat duplikat.
- Record yang isinya identik dilewati agar tidak ditulis ulang.

File SQL berukuran sekitar **285 KB**, turun dari 580 KB. Ukuran JSON materi turun sekitar **55%**; angka ini bukan ukuran keseluruhan database beserta indeks dan riwayat pengguna.

Seed menerbitkan materi dan soal sebagai `published`. Metadata tetap mencatat bahwa review guru diperlukan. Bank soal bertingkat tersedia; pemilihan adaptif berdasarkan performa siswa belum diimplementasikan.

Baca [panduan seed lengkap](database/README-seed-materi-lengkap.md) untuk cakupan, kompatibilitas dan hasil pengukuran.

## Perintah pengembangan

Jalankan dari folder yang memiliki `package.json`.

| Perintah                    | Kegunaan                                                 |
| --------------------------- | -------------------------------------------------------- |
| `npm run dev`               | Server pengembangan di port 5173                         |
| `npm test`                  | Seluruh tes otomatis                                     |
| `npm run test:db`           | Tes skema dan perilaku database lokal                    |
| `npm run db:seed:complete`  | Regenerasi SQL seed ringan                               |
| `npm run db:seed:computer`  | Regenerasi tiga modul dan 15 soal draf Komputer SMP       |
| `npm run db:seed:python`    | Regenerasi lima modul dan 25 soal draf per tingkat SMP   |
| `npm run content:adventure` | Ekspor paket tambahan 72 bab                             |
| `npm run build`             | Build sesuai mode; default demo                          |
| `npm run preview`           | Preview hasil build di port 4173                         |
| `npm run build:production`  | Build mode Supabase dengan konfigurasi publik yang valid |
| `npm run verify:production` | Audit pemisahan data demo dari hasil build Supabase      |

## Build dan deployment

Untuk mencoba hasil build demo:

```sh
npm run build
npm run preview
```

Untuk deployment Supabase, isi konfigurasi publik yang valid pada lingkungan build, lalu jalankan:

```sh
npm run build:production
```

`vercel.json` menetapkan build Supabase, hasil di `dist/`, dan fallback untuk membuka tautan langsung. Atur `VITE_APP_MODE=supabase`, `VITE_SUPABASE_URL`, dan `VITE_SUPABASE_PUBLISHABLE_KEY` di Vercel. Jangan unggah `.env.local` atau kunci admin. Preview dan produksi saat ini memakai proyek Supabase yang sama. Gunakan proyek uji terpisah untuk pengujian yang mengubah data.

### Menerbitkan pembaruan

Kelola rilis di [dashboard Vercel](https://vercel.com/aryas-projects-e3577003/petualangan-ilmu). Selama [integrasi Git](https://vercel.com/aryas-projects-e3577003/petualangan-ilmu/settings/git) belum aktif, jalankan perintah berikut dari folder proyek dengan Vercel CLI yang sudah masuk ke akun pemilik. Lanjutkan hanya jika setiap langkah berhasil.

```sh
vercel link --yes --scope aryas-projects-e3577003 --project petualangan-ilmu
npm test
npm run build:production
vercel deploy --prod --scope aryas-projects-e3577003
```

Langkah `vercel link` hanya diperlukan sekali di folder baru. Periksa [beranda](https://petualangan-ilmu.vercel.app), [masuk](https://petualangan-ilmu.vercel.app/login), dan [latihan Python](https://petualangan-ilmu.vercel.app/pemrograman-smp/python-kasir-sederhana) setelah rilis. Jika perlu kembali ke versi sebelumnya, gunakan menu **Deployments → Instant Rollback** di Vercel. Pemulihan ini hanya mengubah versi aplikasi. Kelola migrasi dan cadangan database secara terpisah.

Di Supabase **Authentication → URL Configuration**, tetapkan Site URL ke `https://petualangan-ilmu.vercel.app`. Pertahankan URL lokal yang masih digunakan dan tambahkan kedua Redirect URLs berikut.

- `https://petualangan-ilmu.vercel.app/auth/callback`
- `https://petualangan-ilmu.vercel.app/reset-password`

Sebelum membuka pendaftaran kelas, ikuti [panduan operasional](docs/OPERASIONAL.md) untuk memeriksa migrasi, pengiriman email lewat SMTP, dan akses siswa serta tutor dengan akun uji.

## Struktur proyek

```text
petualangan-ilmu/
├── frontend/          React, halaman, komponen, CSS, dan aset browser
│   ├── src/           Kode antarmuka dan naskah demo
│   ├── public/        Aset statis
│   └── index.html     Halaman masuk Vite
├── backend/           Alat administrasi server Supabase
├── database/          Migration, seed, fungsi RPC, dan kebijakan RLS
├── docs/              Arsitektur, operasional, materi, dan QA
├── content/           Manifest dan referensi pembelajaran
├── scripts/           Generator konten, build, dan pemeriksaan
├── tests/             Tes aplikasi dan database lokal
├── dist/              Hasil build otomatis
├── package.json       Perintah dan dependensi bersama
└── JALANKAN-LOKAL.cmd  Peluncur Windows
```

Backend utama berjalan di Supabase. Fungsi server dan kebijakan akses didefinisikan dalam `database/migrations/`; `backend/` berisi alat administrasi privat. Semua perintah npm dan file `.env.local` tetap menggunakan folder utama proyek.

Baca [penjelasan frontend](frontend/README.md), [backend](backend/README.md), [database](database/README.md), serta [struktur dan alur aplikasi](docs/STRUKTUR-PROYEK.md). Dokumentasi lainnya tersedia di [indeks docs](docs/README.md).

## Status dan dokumentasi

Hasil pemeriksaan lokal **22 Oktober 2026: 112 tes lulus**, termasuk kompatibilitas seed, rerun tanpa duplikat atau perubahan row identik, pembaca/editor scenes, penilaian kuis, akses kunci dan audit bundle produksi.

Pemasangan dan pengujian Supabase cloud serta QA visual perangkat nyata belum dinyatakan selesai. Isi materi masih memerlukan review guru; paket ini tidak diklaim mencakup seluruh kurikulum nasional. Sains kelas 1–2 diperlakukan sebagai pengayaan.

| Panduan                                                                      | Isi                                                       |
| ---------------------------------------------------------------------------- | --------------------------------------------------------- |
| [Database ringan](database/README-seed-materi-lengkap.md)                    | Instalasi, penghematan dan kompatibilitas seed            |
| [QA black-box dan white-box](docs/qa/README.md)                              | Skenario, pengujian, bug dan laporan                      |
| [Hasil regresi terbaru](docs/qa/evidence/2026-10-22-folder-layout-tests.txt) | Bukti 112 tes lulus                                       |
| [Operasional](docs/OPERASIONAL.md)                                           | Auth, admin pertama, pengujian cloud dan pengelolaan data |
| [Paket tambahan 72 bab](docs/materi/paket-72-bab/README.md)                  | Materi dan kuis tambahan untuk review                     |
| [Roadmap pendidikan](docs/ROADMAP-PENDIDIKAN.md)                             | Rencana pengembangan bahan ajar                           |
| [Arsip panduan teknis](docs/PANDUAN-TEKNIS-ARSIP.md)                         | PRD dan catatan implementasi terdahulu                    |

Arsip mencatat kondisi versi sebelumnya. Untuk instalasi saat ini, ikuti README ini dan panduan database ringan.

## Mengatasi masalah umum

**`ERR_CONNECTION_REFUSED` saat membuka localhost**

Pastikan `npm run dev` masih berjalan dan buka alamat beserta port yang ditampilkan terminal. Server default memakai **5173**.

**Port 5173 sedang dipakai**

Jalankan dengan port lain, lalu buka alamat port tersebut:

```sh
npm run dev -- --port 5174
```

**Perintah `npm` tidak ditemukan**

Pasang Node.js beserta npm, buka ulang terminal, lalu periksa `node --version` dan `npm --version`.

**Materi tidak muncul pada mode Supabase**

Periksa konfigurasi `.env.local`, status pemasangan migration/seed, serta status `published` materi. Mode Supabase memakai katalog database sendiri.

**Progres demo berbeda saat mengganti port**

Penyimpanan demo mengikuti origin browser. `127.0.0.1:5173` dan `127.0.0.1:5174` memakai penyimpanan terpisah.
