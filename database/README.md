# Database Petualangan Ilmu

Database memakai PostgreSQL pada Supabase. Folder ini menyimpan skema, fungsi RPC, kebijakan RLS, data awal, dan query verifikasi.

| Letak                     | Kegunaan                                                         |
| ------------------------- | ---------------------------------------------------------------- |
| `migrations/`             | Perubahan skema dan fitur, dijalankan berurutan berdasarkan nama |
| `seed_materi_lengkap.sql` | Paket ringan: 36 materi dan 216 soal                             |
| `seed.sql`                | Paket seed awal alternatif                                       |
| `seed-komputer-smp.sql`    | Komputer kelas VII Fase D, tiga modul dan 15 soal draf          |
| `seed-pemrograman-smp.sql` | Pengayaan Python kelas VII Fase D, lima modul dan 25 soal draf   |
| `books/`                  | Paket bahan ajar per buku                                        |
| `curriculum-draft.sql`    | Paket materi draf tambahan                                       |
| `paket-72-bab.sql`        | Paket tambahan 72 bab                                            |
| `verify-setup.sql`        | Pemeriksaan skema, RLS, dan hak akses                            |
| `verify-platform.sql`     | Pemeriksaan fitur platform                                       |

Untuk proyek Supabase baru, buka **SQL Editor** di proyek yang ditujukan untuk Petualangan Ilmu, lalu jalankan migration 001–006 sesuai urutan. Pasang `seed.sql`, `seed-komputer-smp.sql`, dan `seed-pemrograman-smp.sql` untuk mengisi draf. Jalankan kedua file verifikasi, lalu gunakan Studio Materi untuk meninjau dan menerbitkan bab yang siap diajarkan. Paket `seed_materi_lengkap.sql` langsung menerbitkan materi dan dipakai pada database uji sampai review selesai. Pada database yang sudah berisi data, periksa migration dan paket yang telah terpasang. Lihat [panduan operasional](../docs/OPERASIONAL.md).

## Melihat data di Supabase

Pilih proyek dari [Dashboard Supabase](https://supabase.com/dashboard/projects). Buka **Table Editor**, pilih skema **public**, dan buka tabel di bawah. **Authentication → Users** menampilkan identitas login. **Storage** menampilkan bucket privat `student-submissions`. **SQL Editor** bisa menjalankan kedua file verifikasi untuk melihat jumlah data dan memeriksa hak akses.

| Tabel | Data dan relasi |
| --- | --- |
| `profiles` | `id` sama dengan ID di `auth.users`. `role`, `grade` dan `total_xp` dipakai untuk peran, tingkat, dan progres. |
| `subjects` → `lessons` → `questions` | Mapel dipilih lewat `subjects.slug`. Babnya terhubung lewat `subject_id`, dan soal lewat `lesson_id`. `lessons.status` membedakan draf dan materi terbit. |
| `classes` → `class_members` | `classes.tutor_id` adalah pemilik kelas. `class_members.class_id` dan `student_id` menunjukkan keanggotaan murid. |
| `assignments` → `submissions` | Tugas mengaitkan `class_id` dan `lesson_id`. Kiriman mengaitkan `assignment_id` dan `student_id`, dengan `answer`, `score`, `feedback`, dan `file_path` bila ada lampiran. |
| `quiz_attempts` dan `xp_events` | Percobaan per murid dan materi, serta riwayat pemberian XP. |
| `account_deletion_requests` | Permintaan penghapusan akun yang perlu ditinjau pengelola. |
| Skema `private` | `question_keys`, `quiz_session_questions`, `audit_events`, `join_attempts`, dan `import_batches` untuk proses server. |

Untuk melihat kelas VII di proyek Petualangan Ilmu, cari `slug = komputer` dan `slug = pemrograman-smp` di tabel `subjects`. Buka `lessons` dan filter `grade = 7` serta `phase = D`. Hubungkan `questions.lesson_id` dengan `lessons.id` untuk melihat lima soal per modul. Kode dan refleksi yang dikumpulkan setelah tugas diterbitkan tersimpan di `submissions.answer`, dengan umpan balik di `submissions.feedback`. [Table Editor Petualangan Ilmu](https://supabase.com/dashboard/project/ekdjiuudeiyfvmtcnijd/editor).

Pada proyek yang memakai seed Komputer lama, `seed-komputer-smp.sql` memindahkan draf ke kelas VII dengan ID materi dan soal yang sama. Skrip berhenti jika modul lama masih berstatus terbit atau sudah memiliki riwayat belajar. Seed kelas 5 disimpan untuk menguji pemindahan.

### Menelusuri satu kegiatan Komputer

1. Setelah mengimpor seed draf, cari `subjects.slug = komputer` dan cocokkan ID-nya dengan `lessons.subject_id`. Tiga modul memiliki `grade = 7`, `phase = D`, dan `status = draft`.
2. Admin meninjau satu modul dan lima soalnya. Sesudah terbit, tutor kelas VII membuka **Tampilkan materi**, lalu membagikan tugas. Di `assignments`, catat `class_id` dan `lesson_id` tugas tersebut.
3. Murid uji login, bergabung lewat kode, membuka **Belajar Hari Ini**, dan mengumpulkan jawaban rekaan. Cari baris `submissions` lewat `assignment_id`. Sesudah tutor menilai, periksa bahwa `score` dan `feedback` muncul di sisi murid.
4. Dengan akun murid atau tutor dari kelas lain, ulangi pemeriksaan akses lewat aplikasi pada proyek uji. Table Editor memakai akses pengelola sehingga pemeriksaan itu harus dijalankan dari akun aplikasi juga.

Tes database lokal dijalankan dari folder utama:

```sh
npm run test:db
```

Tes memakai PGlite. Pemindahan folder ini tidak menjalankan SQL atau mengubah database cloud.
