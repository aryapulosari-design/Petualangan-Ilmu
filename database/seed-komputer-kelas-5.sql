-- Komputer & Literasi Digital, kelas 5: 3 materi dan 15 soal draf.
-- Regenerasi: npm run db:seed:computer
begin;
insert into public.subjects (id, name, slug, description)
values ('48869cc3-b04b-5f3b-9e69-af79481cb225', 'Komputer & Literasi Digital', 'komputer', 'Kenali perangkat, atur file, dan gunakan akun dengan aman.')
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select 'c7831f0d-904e-5986-ab96-46a9a053d4c0', id, 'Kenalan dengan komputer', 'perangkat-komputer-kelas-5', 5, 'C', 'Bab 1', 'dasar', 8, 'draft', '{"summary":"Murid bisa menjelaskan fungsi perangkat masukan, tampilan, dan penyimpanan.","objectives":["Murid bisa menjelaskan fungsi perangkat masukan, tampilan, dan penyimpanan."],"blocks":[{"type":"text","heading":"Dari tindakan ke hasil","body":"Saat mengetik HALO, keyboard mengirim masukan ke komputer. Komputer menjalankan perintah, lalu layar menunjukkan hasil. Saat kita menyimpan catatan, penyimpanan membantu kita membukanya lagi nanti."},{"type":"text","heading":"Perangkat dan fungsinya","body":"Keyboard digunakan untuk mengetik. Mouse atau touchpad digunakan untuk memilih dan menggerakkan penunjuk. Layar menampilkan gambar dan tulisan. Pada layar sentuh, bagian layar juga menerima masukan dari jari."},{"type":"text","heading":"Praktik dengan pendamping","body":"Buka editor teks. Ketik satu kata contoh, pilih kata itu dengan mouse atau touchpad, lalu tunjukkan hasil di layar. Jika memakai HP, bandingkan dengan papan ketik dan layar sentuh."},{"type":"text","heading":"Ceritakan kembali","body":"Sebutkan satu tindakanmu dan apa yang terjadi sesudahnya. Contoh yang bisa kamu jelaskan: aku menekan huruf A, lalu huruf A terlihat di layar."}],"tutor_guide":{"goal":"Murid bisa menjelaskan fungsi perangkat masukan, tampilan, dan penyimpanan.","demonstration":"Ketik kata HALO, lihat hasilnya di layar, lalu simpan catatan contoh.","check":"Minta murid menunjuk perangkat yang dipakai untuk mengetik, melihat hasil, dan menyimpan catatan."},"review_status":"needs_teacher_review","editorial_notice":"Draf pilot kelas 5. Tutor atau guru perlu meninjau materi sebelum publikasi.","source_refs":[{"title":"Panduan Koding dan Kecerdasan Artifisial Fase C — Literasi Digital","url":"https://bgtkkaltim.kemendikdasmen.go.id/2026/02/13/pelajaran-koding-dan-kecerdasan-artifisial-ka-fase-c-kelas-v-dan-vi-sd-mi/","audience":"teacher"}]}'::jsonb
from public.subjects where slug = 'komputer'
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select '5b5a7718-6a19-5780-bdfa-d92ff539f9c5', id, 'File dan folder', 'file-dan-folder-kelas-5', 5, 'C', 'Bab 2', 'dasar', 8, 'draft', '{"summary":"Murid bisa menyimpan, mengganti nama, dan membuka kembali file contoh.","objectives":["Murid bisa menyimpan, mengganti nama, dan membuka kembali file contoh."],"blocks":[{"type":"text","heading":"File menyimpan karya","body":"Dokumen, gambar, dan rekaman suara bisa disimpan sebagai file. Nama yang jelas, misalnya Catatan-Komputer, membantu kamu mengenali isinya."},{"type":"text","heading":"Folder membantu mengatur file","body":"Folder bisa berisi file dan folder lain. Untuk mencari dokumen, ingat nama file dan folder tempat kamu menyimpannya."},{"type":"text","heading":"Praktik dengan pendamping","body":"Buat folder Latihan. Di editor teks, ketik HALO KELAS dan simpan sebagai Catatan-Komputer di folder Latihan. Tutup editor, cari file lewat pengelola berkas, lalu ganti nama menjadi Praktik-Komputer. Buka kembali dan periksa isi dokumen."},{"type":"text","heading":"Jika file belum ketemu","body":"Periksa folder tempat file disimpan dan nama terakhirnya. Cari file dengan kata Praktik. Ceritakan letak file dengan urutan, misalnya folder Latihan lalu file Praktik-Komputer. Gunakan teks contoh untuk tugas ini."}],"tutor_guide":{"goal":"Murid bisa menyimpan, mengganti nama, dan membuka kembali file contoh.","demonstration":"Buat folder Latihan, ketik HALO KELAS di editor teks, lalu simpan di folder itu.","check":"Tutup editor. Minta murid membuka lagi file di folder Latihan dan menunjukkan namanya."},"review_status":"needs_teacher_review","editorial_notice":"Draf pilot kelas 5. Tutor atau guru perlu meninjau materi sebelum publikasi.","source_refs":[{"title":"Panduan Koding dan Kecerdasan Artifisial Fase C — Literasi Digital","url":"https://bgtkkaltim.kemendikdasmen.go.id/2026/02/13/pelajaran-koding-dan-kecerdasan-artifisial-ka-fase-c-kelas-v-dan-vi-sd-mi/","audience":"teacher"}]}'::jsonb
from public.subjects where slug = 'komputer'
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5', id, 'Akun dan keamanan digital', 'akun-aman-kelas-5', 5, 'C', 'Bab 3', 'dasar', 8, 'draft', '{"summary":"Murid bisa masuk dan keluar dari akun contoh serta mengenali permintaan data yang perlu dilaporkan.","objectives":["Murid bisa masuk dan keluar dari akun contoh serta mengenali permintaan data yang perlu dilaporkan."],"blocks":[{"type":"text","heading":"Untuk apa akun?","body":"Akun membantu aplikasi menyimpan pekerjaan untuk orang yang tepat. Kata sandi dan kode verifikasi membantu menjaga akses ke akun itu."},{"type":"text","heading":"Periksa sebelum memasukkan data","body":"Gunakan halaman yang sudah ditunjukkan tutor atau wali. Jika mendapat tautan yang tiba-tiba meminta kata sandi atau kode verifikasi, hentikan dan tanyakan kepada orang dewasa tepercaya."},{"type":"text","heading":"Praktik dengan akun contoh","body":"Tekan Masuk dengan akun contoh. Amati nama akun yang tampil. Tekan Keluar dari simulasi dan periksa bahwa status berubah menjadi sudah keluar."},{"type":"text","heading":"Komputer dipakai bersama","body":"Keluar dari akun setelah selesai dan pastikan halaman kembali ke keadaan belum masuk. Ceritakan apa yang akan kamu lakukan jika orang lain meminta kata sandi."}],"practice_kind":"account-simulation","tutor_guide":{"goal":"Murid bisa masuk dan keluar dari akun contoh serta mengenali permintaan data yang perlu dilaporkan.","demonstration":"Gunakan tombol simulasi masuk, lalu tunjukkan cara keluar sebelum berpindah tempat.","check":"Minta murid menjelaskan apa yang dilakukan jika pesan meminta kata sandi atau kode verifikasi."},"review_status":"needs_teacher_review","editorial_notice":"Draf pilot kelas 5. Tutor atau guru perlu meninjau materi sebelum publikasi.","source_refs":[{"title":"Panduan Koding dan Kecerdasan Artifisial Fase C — Literasi Digital","url":"https://bgtkkaltim.kemendikdasmen.go.id/2026/02/13/pelajaran-koding-dan-kecerdasan-artifisial-ka-fase-c-kelas-v-dan-vi-sd-mi/","audience":"teacher"}]}'::jsonb
from public.subjects where slug = 'komputer'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '94d57222-0044-5ab1-81a9-c769abaf82ff', id, 'Perangkat apa yang digunakan untuk mengetik huruf?', '["Layar","Keyboard","Speaker","Printer"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'c7831f0d-904e-5986-ab96-46a9a053d4c0' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Keyboard mengirim masukan berupa huruf, angka, dan tombol lain.'
from public.questions where id = '94d57222-0044-5ab1-81a9-c769abaf82ff' and lesson_id = 'c7831f0d-904e-5986-ab96-46a9a053d4c0' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '69429aae-7af5-5cb1-9196-77e16b86f811', id, 'Apa fungsi mouse atau touchpad?', '["Menyimpan dokumen","Memutar suara","Menggerakkan penunjuk dan memilih","Mencetak gambar"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'c7831f0d-904e-5986-ab96-46a9a053d4c0' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Mouse atau touchpad membantu mengarahkan penunjuk dan memilih sesuatu di layar.'
from public.questions where id = '69429aae-7af5-5cb1-9196-77e16b86f811' and lesson_id = 'c7831f0d-904e-5986-ab96-46a9a053d4c0' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'e280307b-bccf-511d-b980-a3e411ebcd55', id, 'Bagian mana yang menampilkan tulisan hasil ketikan?', '["Layar","Keyboard","Mikrofon","Penyimpanan"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'c7831f0d-904e-5986-ab96-46a9a053d4c0' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'Layar menampilkan keluaran dalam bentuk gambar atau tulisan.'
from public.questions where id = 'e280307b-bccf-511d-b980-a3e411ebcd55' and lesson_id = 'c7831f0d-904e-5986-ab96-46a9a053d4c0' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'e0d8dc60-73d8-5fb8-94ab-8b08a7792e54', id, 'Apa manfaat penyimpanan saat kamu menekan Simpan?', '["Membuat huruf lebih besar","Mematikan layar","Menambah tombol pada keyboard","Menyimpan catatan agar bisa dibuka lagi"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'c7831f0d-904e-5986-ab96-46a9a053d4c0' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'Penyimpanan menyimpan file supaya bisa dibuka lagi.'
from public.questions where id = 'e0d8dc60-73d8-5fb8-94ab-8b08a7792e54' and lesson_id = 'c7831f0d-904e-5986-ab96-46a9a053d4c0' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '33a581d8-3859-5ae8-891e-17d49a7c2d15', id, 'Saat menyentuh tombol pada layar HP, apa yang terjadi?', '["File selalu terhapus","Sentuhan menjadi masukan","Layar hanya memutar suara","HP wajib tersambung ke internet"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'c7831f0d-904e-5986-ab96-46a9a053d4c0' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Layar sentuh menampilkan informasi dan menerima masukan dari jari.'
from public.questions where id = '33a581d8-3859-5ae8-891e-17d49a7c2d15' and lesson_id = 'c7831f0d-904e-5986-ab96-46a9a053d4c0' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '36748c4d-0cd4-5dde-9376-a54414638d9b', id, 'Apa fungsi folder?', '["Mengatur file agar mudah ditemukan","Mengirim kata sandi","Mengubah dokumen menjadi keyboard","Menambah suara komputer"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '5b5a7718-6a19-5780-bdfa-d92ff539f9c5' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'Folder membantu mengelompokkan dan menemukan file.'
from public.questions where id = '36748c4d-0cd4-5dde-9376-a54414638d9b' and lesson_id = '5b5a7718-6a19-5780-bdfa-d92ff539f9c5' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'd35703d0-77ab-5181-a80d-6963dc97927c', id, 'Sebelum menutup editor, apa yang harus dilakukan agar catatan bisa dibuka lagi?', '["Mematikan layar","Menekan huruf A","Menyimpan catatan","Menghapus folder"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '5b5a7718-6a19-5780-bdfa-d92ff539f9c5' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Simpan catatan agar perubahan masuk ke file.'
from public.questions where id = 'd35703d0-77ab-5181-a80d-6963dc97927c' and lesson_id = '5b5a7718-6a19-5780-bdfa-d92ff539f9c5' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'a9cc6e3c-563f-5d06-9af1-450d62b9f67e', id, 'File disimpan di folder Latihan. Di mana kamu mulai mencarinya?', '["Mikrofon","Folder Latihan","Tombol volume","Akun teman"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '5b5a7718-6a19-5780-bdfa-d92ff539f9c5' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Buka folder tempat file disimpan.'
from public.questions where id = 'a9cc6e3c-563f-5d06-9af1-450d62b9f67e' and lesson_id = '5b5a7718-6a19-5780-bdfa-d92ff539f9c5' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '3f626aa4-b5d9-59eb-96b8-4018403991ea', id, 'Kamu mengganti nama Catatan-Komputer menjadi Praktik-Komputer. Apa yang berubah?', '["Isi dokumen dikosongkan","Folder ikut terhapus","Semua file mendapat nama yang sama","Nama file berubah, isi tetap"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '5b5a7718-6a19-5780-bdfa-d92ff539f9c5' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'Mengganti nama file tidak mengubah isi dokumen.'
from public.questions where id = '3f626aa4-b5d9-59eb-96b8-4018403991ea' and lesson_id = '5b5a7718-6a19-5780-bdfa-d92ff539f9c5' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'ed67f69a-0c25-5718-9168-26944a10d54e', id, 'Mana nama yang paling mudah dicari setelah praktik?', '["Praktik-Komputer","aaa","Tanpa Judul","111"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '5b5a7718-6a19-5780-bdfa-d92ff539f9c5' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'Nama Praktik-Komputer menjelaskan isi file dengan jelas.'
from public.questions where id = 'ed67f69a-0c25-5718-9168-26944a10d54e' and lesson_id = '5b5a7718-6a19-5780-bdfa-d92ff539f9c5' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '1a45617a-f7e4-518f-9028-a9969da92d76', id, 'Sesudah menggunakan akun di komputer bersama, apa langkah terakhir?', '["Matikan volume","Tinggalkan halaman terbuka","Keluar dari akun dan periksa statusnya","Berikan kata sandi ke pengguna berikutnya"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Keluar melindungi akun ketika perangkat dipakai bergantian.'
from public.questions where id = '1a45617a-f7e4-518f-9028-a9969da92d76' and lesson_id = '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'cecab5ac-b28b-5609-baef-b3d8320f48be', id, 'Ada pesan yang meminta kode verifikasimu. Apa yang kamu lakukan?', '["Kirim kode dengan cepat","Jangan kirim kode dan minta bantuan orang dewasa tepercaya","Bagikan ke grup kelas","Tulis kode di nama file"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Kode verifikasi membantu melindungi akun dan tidak dibagikan kepada orang yang meminta lewat pesan.'
from public.questions where id = 'cecab5ac-b28b-5609-baef-b3d8320f48be' and lesson_id = '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '3b997efc-aa6c-5786-94a5-aa8a9ad735bf', id, 'Halaman mana yang sebaiknya kamu gunakan untuk masuk?', '["Tautan dari pengirim asing","Halaman acak di iklan","Tautan yang minta data temanmu","Halaman yang sudah diperiksa bersama tutor atau wali"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'Buka alamat yang sudah kamu kenali atau diperiksa dengan pendamping.'
from public.questions where id = '3b997efc-aa6c-5786-94a5-aa8a9ad735bf' and lesson_id = '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '4acf2f8b-b57c-5dbe-a44c-1f20f6a134df', id, 'Data apa yang digunakan pada simulasi di materi ini?', '["Akun contoh yang sudah disediakan","Kata sandi asli","Kode verifikasi yang baru dikirim","Nomor telepon teman"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'Simulasi memakai contoh siap pakai dan tidak memerlukan data akun asli.'
from public.questions where id = '4acf2f8b-b57c-5dbe-a44c-1f20f6a134df' and lesson_id = '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'dd69bd70-eadc-5912-b231-b328073812be', id, 'Bagaimana kamu tahu sudah keluar dari simulasi?', '["Volume lebih kecil","Tidak ada hasil pencarian","Status berubah menjadi sudah keluar","Nama file berubah"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Perubahan status membantu kamu memeriksa apakah sesi contoh telah ditutup.'
from public.questions where id = 'dd69bd70-eadc-5912-b231-b328073812be' and lesson_id = '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5' and status = 'draft'
on conflict do nothing;
commit;
