-- Komputer & Literasi Digital, kelas VII Fase D: 3 materi dan 15 soal draf.
-- Regenerasi: npm run db:seed:computer
begin;
insert into public.subjects (id, name, slug, description)
values ('48869cc3-b04b-5f3b-9e69-af79481cb225', 'Komputer & Literasi Digital', 'komputer', 'Pengayaan kelas VII tentang perangkat, pengelolaan berkas, dan keamanan akun.')
on conflict do nothing;
create temporary table computer_smp_upgrade on commit drop as
select l.id from public.lessons l join public.subjects s on s.id = l.subject_id
where s.slug = 'komputer' and l.grade = 5 and l.id in ('c7831f0d-904e-5986-ab96-46a9a053d4c0', '5b5a7718-6a19-5780-bdfa-d92ff539f9c5', '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5');

do $$ begin
  if exists (
    select 1 from public.lessons l join pg_temp.computer_smp_upgrade u on u.id = l.id
    where l.status <> 'draft'
      or exists(select 1 from public.assignments a where a.lesson_id = l.id)
      or exists(select 1 from public.quiz_attempts a where a.lesson_id = l.id)
      or exists(select 1 from public.xp_events e where e.reference_id = l.id)
  ) then
    raise exception 'Selesaikan pemindahan materi Komputer yang pernah dipakai secara terpisah.';
  end if;
end $$;

update public.subjects set description = 'Pengayaan kelas VII tentang perangkat, pengelolaan berkas, dan keamanan akun.'
where slug = 'komputer' and description = 'Kenali perangkat, atur file, dan gunakan akun dengan aman.';
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select 'c7831f0d-904e-5986-ab96-46a9a053d4c0', id, 'Perangkat, sistem operasi, dan spesifikasi', 'komputer-smp-perangkat', 7, 'D', 'Modul 1', 'dasar', 15, 'draft', '{"summary":"Membandingkan perangkat berdasarkan kebutuhan, anggaran, dan batasannya.","video_url":null,"objectives":["Membandingkan perangkat berdasarkan kebutuhan, anggaran, dan batasannya."],"blocks":[{"type":"text","heading":"CPU, RAM, dan penyimpanan","body":"CPU menjalankan instruksi. RAM menampung data yang sedang digunakan dan biasanya kehilangan isinya saat daya dimatikan. SSD menyimpan aplikasi dan berkas setelah perangkat mati. Kapasitas RAM dan ruang SSD mengukur hal yang berbeda."},{"type":"text","heading":"Sistem operasi dan aplikasi","body":"Sistem operasi mengatur perangkat dan menyediakan layanan bagi aplikasi. Pastikan aplikasi yang dibutuhkan dapat dijalankan di sistem operasi yang tersedia. Saat menilai spesifikasi, cek juga baterai, port, dan apakah perangkat masih menerima pembaruan."},{"type":"text","heading":"Studi kasus","body":"Tim dokumentasi punya batas anggaran Rp4,5 juta. Aplikasi yang dipakai menetapkan minimum 8 GB RAM dan 20 GB ruang kosong. Laptop A seharga Rp4 juta memiliki 4 GB RAM dan 80 GB ruang kosong. Laptop B seharga Rp4,4 juta memiliki 8 GB RAM dan 30 GB ruang kosong. Keduanya mendukung aplikasi dan memakai sistem operasi yang masih diperbarui."},{"type":"text","heading":"Alur masukan, proses, dan keluaran","body":"Saat membuka laporan, klik tetikus adalah masukan. Sistem operasi meneruskan perintah ke aplikasi. Data dibaca dari SSD ke RAM, CPU menjalankan instruksi, dan layar menampilkan laporan. Saat perubahan disimpan, aplikasi meminta sistem operasi menuliskannya kembali ke penyimpanan."},{"type":"text","heading":"Apa yang terlihat saat sumber daya hampir habis?","body":"Ruang kosong yang sedikit dapat membatasi penyimpanan berkas atau pemasangan pembaruan. RAM yang terbatas dapat memperlambat kerja saat banyak aplikasi dibuka. Mulai diagnosis dengan mencatat apa yang sedang dilakukan, lalu periksa penggunaan RAM dan sisa ruang secara terpisah."},{"type":"text","heading":"Cara membaca lembar spesifikasi","body":"Catat prosesor, RAM, kapasitas penyimpanan, ruang kosong, sistem operasi, serta kebutuhan aplikasi. Kapasitas SSD 256 GB adalah ukuran seluruh penyimpanan, sementara ruang kosong adalah bagian yang tersisa. Bandingkan angka dengan kebutuhan tugas dan periksa juga kompatibilitas aplikasi, port, dan kondisi baterai."},{"type":"text","heading":"Latihan tambahan","body":"Sebuah aplikasi membutuhkan 8 GB RAM dan 20 GB ruang kosong. Laptop C punya 16 GB RAM dan 12 GB ruang kosong. Tentukan syarat yang belum terpenuhi dan apa yang bisa diperiksa dahulu. C memenuhi syarat RAM, tetapi kurang 8 GB ruang kosong. Periksa apakah ruang dapat dibebaskan dengan aman."},{"type":"text","heading":"Latihan","body":"Pilih laptop dan bandingkan kedua pilihan dalam tabel kecil. Sebutkan syarat mana yang gagal dipenuhi dan satu hal yang masih ingin kamu periksa sebelum membeli."}],"tutor_guide":{"goal":"Membandingkan perangkat berdasarkan kebutuhan, anggaran, dan batasannya.","demonstration":"Pilih laptop dan bandingkan kedua pilihan dalam tabel kecil. Sebutkan syarat mana yang gagal dipenuhi dan satu hal yang masih ingin kamu periksa sebelum membeli.","check":"Laptop B memenuhi kedua syarat aplikasi dan berada dalam anggaran. Laptop A punya ruang kosong lebih besar, tetapi RAM-nya di bawah syarat. Baterai atau kondisi perangkat masih perlu diperiksa."},"review_status":"needs_teacher_review","editorial_notice":"Draf pengayaan Fase D untuk kelas VII, menunggu tinjauan guru.","source_refs":[{"title":"Microsoft — cara membaca persyaratan sistem","url":"https://www.microsoft.com/en-us/windows/windows-11-specifications"},{"title":"Kemendikdasmen — komponen dan fungsi komputer di Fase D","url":"https://repositori.kemendikdasmen.go.id/33634/"}]}'::jsonb
from public.subjects where slug = 'komputer'
on conflict (id) do update set title = excluded.title, slug = excluded.slug, grade = excluded.grade,
phase = excluded.phase, chapter = excluded.chapter, difficulty = excluded.difficulty,
duration = excluded.duration, content = excluded.content
where lessons.id in (select id from pg_temp.computer_smp_upgrade);
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select '5b5a7718-6a19-5780-bdfa-d92ff539f9c5', id, 'Pengelolaan berkas dan kolaborasi', 'komputer-smp-berkas', 7, 'D', 'Modul 2', 'dasar', 15, 'draft', '{"summary":"Membuat struktur folder, membedakan versi, dan memberi akses sesuai kebutuhan.","video_url":null,"objectives":["Membuat struktur folder, membedakan versi, dan memberi akses sesuai kebutuhan."],"blocks":[{"type":"text","heading":"Struktur dan nama","body":"Buat folder berdasarkan fungsi, misalnya riset, draf, dan terbit. Gunakan pola nama yang konsisten seperti laporan_inventaris_v02.odt. Ekstensi membantu mengenali format. Mengganti .odt menjadi .pdf pada nama file tidak mengonversi isinya."},{"type":"text","heading":"Salin, sinkron, dan cadangkan","body":"Salinan dapat menjadi versi terpisah. Sinkronisasi menyamakan perubahan dan pada layanan tertentu ikut menyebarkan penghapusan. Untuk pekerjaan penting, siapkan cadangan yang dapat dipulihkan dan terpisah dari berkas kerja."},{"type":"text","heading":"Hak akses","body":"Berikan hak sunting kepada orang yang mengerjakan draf. Beri hak lihat kepada pembaca bila laporan hanya perlu dibaca. Periksa siapa saja yang masih punya akses dan hindari tautan publik untuk berkas yang memuat data pribadi."},{"type":"text","heading":"Susun folder agar anggota baru bisa menemukan berkas","body":"Pisahkan data sumber, draf, dan hasil terbit dalam folder berbeda. Contoh alamat relatif dari folder proyek adalah data/stok.csv dan terbit/laporan.pdf. Beri nama yang menjelaskan isi dan versi. Untuk catatan bertanggal, pakai format tahun-bulan-tanggal agar urutan nama mengikuti urutan waktu."},{"type":"text","heading":"Pilih format sesuai tujuan","body":"CSV berguna untuk data tabel sederhana, tetapi tidak menyimpan rumus dan pemformatan lembar kerja sebagaimana berkas lembar kerja. Simpan dokumen yang masih diedit dalam format sumber. Ekspor salinan ke PDF ketika ingin membagikan versi baca. Buka hasil ekspor untuk memastikan halaman dan teks terlihat sesuai."},{"type":"text","heading":"Gunakan riwayat versi dan cadangan","body":"Riwayat versi pada layanan seperti OneDrive dapat membantu ketika perubahan keliru telah tersimpan. Cadangan terpisah berguna bila akun atau perangkat utama tidak bisa diakses. Latih pemulihan dengan membuat berkas rekaan, menyimpan salinan, mengubah versi kerja, lalu membuka salinan untuk membandingkan isi."},{"type":"text","heading":"Latihan tambahan","body":"Seorang anggota tim salah menghapus beberapa baris pada laporan bersama. Tentukan langkah memeriksa riwayat, memilih versi yang benar, dan mengecek apakah perubahan anggota lain perlu dipertahankan. Jelaskan kepada tim sebelum memulihkan versi lama supaya revisi yang masih diperlukan bisa disalin terlebih dahulu."},{"type":"text","heading":"Latihan","body":"Rancang folder untuk proyek inventaris. Buat contoh nama satu lembar data, dua versi laporan, dan satu PDF terbit. Tentukan izin untuk anggota tim dan pembaca. Gunakan berkas rekaan."}],"tutor_guide":{"goal":"Membuat struktur folder, membedakan versi, dan memberi akses sesuai kebutuhan.","demonstration":"Rancang folder untuk proyek inventaris. Buat contoh nama satu lembar data, dua versi laporan, dan satu PDF terbit. Tentukan izin untuk anggota tim dan pembaca. Gunakan berkas rekaan.","check":"Contoh: data/stok.csv, draf/laporan_v01.odt, draf/laporan_v02.odt, dan terbit/laporan.pdf. Anggota tim bisa menyunting draf. Pembaca mendapat izin lihat pada PDF."},"review_status":"needs_teacher_review","editorial_notice":"Draf pengayaan Fase D untuk kelas VII, menunggu tinjauan guru.","source_refs":[{"title":"Microsoft Support — memulihkan versi berkas OneDrive","url":"https://support.microsoft.com/en-us/onedrive/restore-a-previous-version-of-a-file-stored-in-onedrive"},{"title":"Kemendikdasmen — literasi digital dan pengolahan dokumen","url":"https://repositori.kemendikdasmen.go.id/33634/"}]}'::jsonb
from public.subjects where slug = 'komputer'
on conflict (id) do update set title = excluded.title, slug = excluded.slug, grade = excluded.grade,
phase = excluded.phase, chapter = excluded.chapter, difficulty = excluded.difficulty,
duration = excluded.duration, content = excluded.content
where lessons.id in (select id from pg_temp.computer_smp_upgrade);
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5', id, 'Keamanan akun dan keputusan digital', 'komputer-smp-keamanan-akun', 7, 'D', 'Modul 3', 'dasar', 15, 'draft', '{"summary":"Menilai permintaan mencurigakan dan menentukan tindakan yang melindungi akun.","video_url":null,"objectives":["Menilai permintaan mencurigakan dan menentukan tindakan yang melindungi akun."],"blocks":[{"type":"text","heading":"Masuk dan verifikasi","body":"Gunakan kata sandi panjang dan unik untuk setiap akun. Aktifkan verifikasi tambahan jika tersedia. Kode sekali pakai digunakan pada layanan yang kamu buka sendiri, dan hanya untuk proses yang memang kamu mulai."},{"type":"text","heading":"Kenali permintaan mencurigakan","body":"Nama pengirim dapat ditiru. Waspadai pesan yang menggunakan tekanan waktu, meminta kode verifikasi, atau mengarahkan ke alamat yang berbeda dari layanan sekolah. Buka aplikasi atau alamat resmi yang sudah kamu kenal dan cek kabar melalui saluran terpisah."},{"type":"text","heading":"Studi kasus","body":"Sebuah pesan mengaku dari pengurus kelas. Katanya akunmu akan ditutup dalam 10 menit dan kamu harus mengirim kode verifikasi. Nomor itu belum pernah dipakai pengurus. Kamu masih dapat membuka portal sekolah dari alamat yang biasa dipakai."},{"type":"text","heading":"Mengapa satu kata sandi untuk banyak akun berisiko","body":"Jika satu layanan mengalami kebocoran, orang lain dapat mencoba kredensial yang sama pada layanan lain. Gunakan kata sandi panjang dan unik sesuai aturan akun sekolah. Pengelola kata sandi tepercaya dapat membantu menyimpan kata sandi yang berbeda. Pada perangkat bersama, keluar dari akun setelah menggunakannya."},{"type":"text","heading":"Verifikasi tambahan dan notifikasi masuk","body":"Verifikasi multifaktor memakai bukti tambahan, seperti aplikasi autentikator atau kunci keamanan. Gunakan kode hanya untuk proses yang kamu mulai pada layanan resmi. Jika muncul permintaan persetujuan masuk tanpa kamu mencoba login, tolak dan hubungi pengelola akun lewat jalur resmi."},{"type":"text","heading":"Memeriksa asal pesan","body":"Nama dan foto profil dapat disalin. Cocokkan permintaan dengan informasi di portal yang kamu buka dari alamat tersimpan. Jika pesan menyebut guru atau petugas sekolah, hubungi lewat nomor yang sudah dipercaya. Desakan waktu, permintaan rahasia, dan alamat baru layak diperiksa bersama."},{"type":"text","heading":"Jika sudah menanggapi pesan","body":"Segera beri tahu orang dewasa tepercaya dan pengelola akun sekolah. Buka layanan melalui alamat resmi, ikuti prosedur pemulihan, dan minta bantuan memeriksa sesi masuk yang tidak dikenal. Jika kata sandi dipakai ulang, ganti juga pada akun lain dengan kata sandi unik. Catat kronologi tanpa menyalin kode atau kata sandi ke laporan."},{"type":"text","heading":"Latihan tambahan","body":"Bandingkan pemberitahuan jadwal biasa dari portal resmi dengan pesan pribadi yang meminta persetujuan masuk dalam lima menit. Untuk masing-masing, tulis apa yang bisa diverifikasi dan siapa yang bisa dihubungi. Gunakan contoh rekaan."},{"type":"text","heading":"Latihan","body":"Sebutkan tiga petunjuk pada pesan itu dan urutkan tindakanmu. Jelaskan apa yang kamu lakukan jika kode sudah terlanjur dibagikan. Gunakan situasi rekaan dan jangan tulis kredensial asli."}],"tutor_guide":{"goal":"Menilai permintaan mencurigakan dan menentukan tindakan yang melindungi akun.","demonstration":"Sebutkan tiga petunjuk pada pesan itu dan urutkan tindakanmu. Jelaskan apa yang kamu lakukan jika kode sudah terlanjur dibagikan. Gunakan situasi rekaan dan jangan tulis kredensial asli.","check":"Tekanan waktu, permintaan kode, dan nomor baru perlu diperiksa. Abaikan tautan, buka portal resmi, dan laporkan lewat kontak resmi. Jika kode sudah dibagikan, minta bantuan pengelola, amankan akun melalui portal resmi, dan periksa sesi aktif."},"review_status":"needs_teacher_review","editorial_notice":"Draf pengayaan Fase D untuk kelas VII, menunggu tinjauan guru.","source_refs":[{"title":"CISA — kata sandi, MFA, dan pelaporan phishing","url":"https://www.cisa.gov/sites/default/files/2024-09/Secure-Our-World-4-Easy-Ways-Stay-Safe-Online-Tip-Sheet.pdf"},{"title":"FTC — langkah melindungi akun","url":"https://consumer.ftc.gov/consumer-alerts/2024/08/five-ways-keep-scammers-hackers-away"}]}'::jsonb
from public.subjects where slug = 'komputer'
on conflict (id) do update set title = excluded.title, slug = excluded.slug, grade = excluded.grade,
phase = excluded.phase, chapter = excluded.chapter, difficulty = excluded.difficulty,
duration = excluded.duration, content = excluded.content
where lessons.id in (select id from pg_temp.computer_smp_upgrade);
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '94d57222-0044-5ab1-81a9-c769abaf82ff', id, 'Laptop harus punya minimal 8 GB RAM. Apa arti laptop 4 GB RAM dengan SSD besar?', '["Tetap memenuhi minimum RAM","Belum memenuhi minimum RAM","RAM akan otomatis bertambah","Semua aplikasi pasti berhenti"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'c7831f0d-904e-5986-ab96-46a9a053d4c0' and status = 'draft'
on conflict (id) do update set prompt = excluded.prompt, options = excluded.options, status = 'draft'
where questions.lesson_id = excluded.lesson_id
  and questions.lesson_id in (select id from pg_temp.computer_smp_upgrade);
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Ruang SSD dan RAM adalah sumber daya berbeda.'
from public.questions where id = '94d57222-0044-5ab1-81a9-c769abaf82ff' and lesson_id = 'c7831f0d-904e-5986-ab96-46a9a053d4c0' and status = 'draft'
on conflict (question_id) do update set correct_option = excluded.correct_option, explanation = excluded.explanation
where exists(select 1 from public.questions q join pg_temp.computer_smp_upgrade u on u.id = q.lesson_id
  where q.id = question_keys.question_id);
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '69429aae-7af5-5cb1-9196-77e16b86f811', id, 'Apa peran sistem operasi?', '["Mengatur perangkat dan menyediakan layanan untuk aplikasi","Menggantikan baterai","Menghapus semua file saat mati","Menambah kapasitas fisik SSD"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'c7831f0d-904e-5986-ab96-46a9a053d4c0' and status = 'draft'
on conflict (id) do update set prompt = excluded.prompt, options = excluded.options, status = 'draft'
where questions.lesson_id = excluded.lesson_id
  and questions.lesson_id in (select id from pg_temp.computer_smp_upgrade);
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'Sistem operasi menjadi perantara aplikasi dan perangkat.'
from public.questions where id = '69429aae-7af5-5cb1-9196-77e16b86f811' and lesson_id = 'c7831f0d-904e-5986-ab96-46a9a053d4c0' and status = 'draft'
on conflict (question_id) do update set correct_option = excluded.correct_option, explanation = excluded.explanation
where exists(select 1 from public.questions q join pg_temp.computer_smp_upgrade u on u.id = q.lesson_id
  where q.id = question_keys.question_id);
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'e280307b-bccf-511d-b980-a3e411ebcd55', id, 'Di mana berkas laporan biasanya tetap tersimpan setelah laptop dimatikan?', '["RAM biasa","CPU","Tampilan","SSD"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'c7831f0d-904e-5986-ab96-46a9a053d4c0' and status = 'draft'
on conflict (id) do update set prompt = excluded.prompt, options = excluded.options, status = 'draft'
where questions.lesson_id = excluded.lesson_id
  and questions.lesson_id in (select id from pg_temp.computer_smp_upgrade);
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'SSD adalah penyimpanan yang mempertahankan data tanpa daya.'
from public.questions where id = 'e280307b-bccf-511d-b980-a3e411ebcd55' and lesson_id = 'c7831f0d-904e-5986-ab96-46a9a053d4c0' and status = 'draft'
on conflict (question_id) do update set correct_option = excluded.correct_option, explanation = excluded.explanation
where exists(select 1 from public.questions q join pg_temp.computer_smp_upgrade u on u.id = q.lesson_id
  where q.id = question_keys.question_id);
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'e0d8dc60-73d8-5fb8-94ab-8b08a7792e54', id, 'Apa langkah awal saat memilih laptop untuk tugas tertentu?', '["Pilih warna yang sama dengan milik teman","Cari SSD terbesar saja","Catat kebutuhan aplikasi dan anggaran","Pilih layar paling terang"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'c7831f0d-904e-5986-ab96-46a9a053d4c0' and status = 'draft'
on conflict (id) do update set prompt = excluded.prompt, options = excluded.options, status = 'draft'
where questions.lesson_id = excluded.lesson_id
  and questions.lesson_id in (select id from pg_temp.computer_smp_upgrade);
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Persyaratan aplikasi dan anggaran menyaring pilihan.'
from public.questions where id = 'e0d8dc60-73d8-5fb8-94ab-8b08a7792e54' and lesson_id = 'c7831f0d-904e-5986-ab96-46a9a053d4c0' and status = 'draft'
on conflict (question_id) do update set correct_option = excluded.correct_option, explanation = excluded.explanation
where exists(select 1 from public.questions q join pg_temp.computer_smp_upgrade u on u.id = q.lesson_id
  where q.id = question_keys.question_id);
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '33a581d8-3859-5ae8-891e-17d49a7c2d15', id, 'Mengapa status pembaruan sistem operasi perlu dicek?', '["Pembaruan memperbaiki sebagian masalah kompatibilitas dan keamanan","Pembaruan menambah jumlah port USB","Tanpa pembaruan perangkat tidak bisa menampilkan teks","Pembaruan akan selalu memperbesar SSD"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'c7831f0d-904e-5986-ab96-46a9a053d4c0' and status = 'draft'
on conflict (id) do update set prompt = excluded.prompt, options = excluded.options, status = 'draft'
where questions.lesson_id = excluded.lesson_id
  and questions.lesson_id in (select id from pg_temp.computer_smp_upgrade);
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'Produsen dapat mengirim perbaikan sistem melalui pembaruan.'
from public.questions where id = '33a581d8-3859-5ae8-891e-17d49a7c2d15' and lesson_id = 'c7831f0d-904e-5986-ab96-46a9a053d4c0' and status = 'draft'
on conflict (question_id) do update set correct_option = excluded.correct_option, explanation = excluded.explanation
where exists(select 1 from public.questions q join pg_temp.computer_smp_upgrade u on u.id = q.lesson_id
  where q.id = question_keys.question_id);
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '36748c4d-0cd4-5dde-9376-a54414638d9b', id, 'Tim perlu membedakan revisi pertama dan kedua. Nama mana paling jelas?', '["a.odt dan b.odt","laporan_v01.odt dan laporan_v02.odt","laporan.odt dan laporan_baru_lagi.odt","selesai.odt dan selesai2a.odt"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '5b5a7718-6a19-5780-bdfa-d92ff539f9c5' and status = 'draft'
on conflict (id) do update set prompt = excluded.prompt, options = excluded.options, status = 'draft'
where questions.lesson_id = excluded.lesson_id
  and questions.lesson_id in (select id from pg_temp.computer_smp_upgrade);
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Nama berkas konsisten dan nomor versi memudahkan pencarian.'
from public.questions where id = '36748c4d-0cd4-5dde-9376-a54414638d9b' and lesson_id = '5b5a7718-6a19-5780-bdfa-d92ff539f9c5' and status = 'draft'
on conflict (question_id) do update set correct_option = excluded.correct_option, explanation = excluded.explanation
where exists(select 1 from public.questions q join pg_temp.computer_smp_upgrade u on u.id = q.lesson_id
  where q.id = question_keys.question_id);
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'd35703d0-77ab-5181-a80d-6963dc97927c', id, 'Apa yang terjadi jika laporan.odt hanya diganti namanya menjadi laporan.pdf?', '["Isi berubah menjadi PDF","Laporan diterbitkan","Format isi tetap sama","Izin membaca berubah"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '5b5a7718-6a19-5780-bdfa-d92ff539f9c5' and status = 'draft'
on conflict (id) do update set prompt = excluded.prompt, options = excluded.options, status = 'draft'
where questions.lesson_id = excluded.lesson_id
  and questions.lesson_id in (select id from pg_temp.computer_smp_upgrade);
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Perubahan ekstensi tidak mengonversi format isi berkas.'
from public.questions where id = 'd35703d0-77ab-5181-a80d-6963dc97927c' and lesson_id = '5b5a7718-6a19-5780-bdfa-d92ff539f9c5' and status = 'draft'
on conflict (question_id) do update set correct_option = excluded.correct_option, explanation = excluded.explanation
where exists(select 1 from public.questions q join pg_temp.computer_smp_upgrade u on u.id = q.lesson_id
  where q.id = question_keys.question_id);
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'a9cc6e3c-563f-5d06-9af1-450d62b9f67e', id, 'Izin apa yang sesuai bagi pembaca yang hanya perlu membuka laporan?', '["Pemilik","Hapus","Sunting","Lihat"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '5b5a7718-6a19-5780-bdfa-d92ff539f9c5' and status = 'draft'
on conflict (id) do update set prompt = excluded.prompt, options = excluded.options, status = 'draft'
where questions.lesson_id = excluded.lesson_id
  and questions.lesson_id in (select id from pg_temp.computer_smp_upgrade);
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'Izin lihat mencukupi untuk membuka laporan.'
from public.questions where id = 'a9cc6e3c-563f-5d06-9af1-450d62b9f67e' and lesson_id = '5b5a7718-6a19-5780-bdfa-d92ff539f9c5' and status = 'draft'
on conflict (question_id) do update set correct_option = excluded.correct_option, explanation = excluded.explanation
where exists(select 1 from public.questions q join pg_temp.computer_smp_upgrade u on u.id = q.lesson_id
  where q.id = question_keys.question_id);
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '3f626aa4-b5d9-59eb-96b8-4018403991ea', id, 'Penghapusan terlanjur tersinkron. Apa yang bisa membantu pemulihan?', '["Cadangan yang terpisah dan bisa dipulihkan","Nama folder yang lebih panjang","Tautan publik","Pengaturan kecerahan layar"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '5b5a7718-6a19-5780-bdfa-d92ff539f9c5' and status = 'draft'
on conflict (id) do update set prompt = excluded.prompt, options = excluded.options, status = 'draft'
where questions.lesson_id = excluded.lesson_id
  and questions.lesson_id in (select id from pg_temp.computer_smp_upgrade);
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'Cadangan yang terpisah dapat menyediakan salinan saat perubahan tersebar.'
from public.questions where id = '3f626aa4-b5d9-59eb-96b8-4018403991ea' and lesson_id = '5b5a7718-6a19-5780-bdfa-d92ff539f9c5' and status = 'draft'
on conflict (question_id) do update set correct_option = excluded.correct_option, explanation = excluded.explanation
where exists(select 1 from public.questions q join pg_temp.computer_smp_upgrade u on u.id = q.lesson_id
  where q.id = question_keys.question_id);
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'ed67f69a-0c25-5718-9168-26944a10d54e', id, 'Di mana paling tepat menyimpan laporan final yang dibagikan?', '["Di folder draf bersama semua revisi","Di folder terbit dengan akses yang diperiksa","Di dalam folder sementara data mentah","Di tempat tanpa nama proyek"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '5b5a7718-6a19-5780-bdfa-d92ff539f9c5' and status = 'draft'
on conflict (id) do update set prompt = excluded.prompt, options = excluded.options, status = 'draft'
where questions.lesson_id = excluded.lesson_id
  and questions.lesson_id in (select id from pg_temp.computer_smp_upgrade);
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Folder terbit memisahkan keluaran final dari draf.'
from public.questions where id = 'ed67f69a-0c25-5718-9168-26944a10d54e' and lesson_id = '5b5a7718-6a19-5780-bdfa-d92ff539f9c5' and status = 'draft'
on conflict (question_id) do update set correct_option = excluded.correct_option, explanation = excluded.explanation
where exists(select 1 from public.questions q join pg_temp.computer_smp_upgrade u on u.id = q.lesson_id
  where q.id = question_keys.question_id);
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '1a45617a-f7e4-518f-9028-a9969da92d76', id, 'Pesan dari nomor baru meminta kode verifikasi. Apa langkah awal yang tepat?', '["Balas dengan kode","Teruskan kode ke teman","Buka portal resmi sendiri dan cek lewat kontak resmi","Ikuti tautan supaya lebih cepat"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5' and status = 'draft'
on conflict (id) do update set prompt = excluded.prompt, options = excluded.options, status = 'draft'
where questions.lesson_id = excluded.lesson_id
  and questions.lesson_id in (select id from pg_temp.computer_smp_upgrade);
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Saluran independen mengurangi risiko mengikuti arahan pengirim palsu.'
from public.questions where id = '1a45617a-f7e4-518f-9028-a9969da92d76' and lesson_id = '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5' and status = 'draft'
on conflict (question_id) do update set correct_option = excluded.correct_option, explanation = excluded.explanation
where exists(select 1 from public.questions q join pg_temp.computer_smp_upgrade u on u.id = q.lesson_id
  where q.id = question_keys.question_id);
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'cecab5ac-b28b-5609-baef-b3d8320f48be', id, 'Mengapa gunakan kata sandi berbeda untuk setiap akun?', '["Agar satu kebocoran tidak langsung membuka akun lain","Agar semua akun bisa masuk tanpa kata sandi","Agar kode verifikasi tidak diperlukan","Agar portal sekolah lebih cepat"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5' and status = 'draft'
on conflict (id) do update set prompt = excluded.prompt, options = excluded.options, status = 'draft'
where questions.lesson_id = excluded.lesson_id
  and questions.lesson_id in (select id from pg_temp.computer_smp_upgrade);
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'Penggunaan ulang membuat kebocoran satu layanan berdampak lebih luas.'
from public.questions where id = 'cecab5ac-b28b-5609-baef-b3d8320f48be' and lesson_id = '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5' and status = 'draft'
on conflict (question_id) do update set correct_option = excluded.correct_option, explanation = excluded.explanation
where exists(select 1 from public.questions q join pg_temp.computer_smp_upgrade u on u.id = q.lesson_id
  where q.id = question_keys.question_id);
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '3b997efc-aa6c-5786-94a5-aa8a9ad735bf', id, 'Kapan memasukkan kode sekali pakai?', '["Saat diminta lewat pesan pribadi","Di formulir acak yang mendesak","Saat teman menawarkan bantuan lewat chat","Pada layanan resmi untuk proses yang kamu mulai"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5' and status = 'draft'
on conflict (id) do update set prompt = excluded.prompt, options = excluded.options, status = 'draft'
where questions.lesson_id = excluded.lesson_id
  and questions.lesson_id in (select id from pg_temp.computer_smp_upgrade);
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'Masukkan kode hanya untuk proses yang kamu kenali pada layanan yang benar.'
from public.questions where id = '3b997efc-aa6c-5786-94a5-aa8a9ad735bf' and lesson_id = '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5' and status = 'draft'
on conflict (question_id) do update set correct_option = excluded.correct_option, explanation = excluded.explanation
where exists(select 1 from public.questions q join pg_temp.computer_smp_upgrade u on u.id = q.lesson_id
  where q.id = question_keys.question_id);
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '4acf2f8b-b57c-5dbe-a44c-1f20f6a134df', id, 'Apa yang perlu dilakukan jika kode sudah dibagikan?', '["Tunggu sampai besok","Hubungi pengelola lewat jalur resmi, amankan akun, dan tinjau sesi aktif","Kirim kode kedua untuk membatalkan kode pertama","Hapus aplikasi pesan saja"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5' and status = 'draft'
on conflict (id) do update set prompt = excluded.prompt, options = excluded.options, status = 'draft'
where questions.lesson_id = excluded.lesson_id
  and questions.lesson_id in (select id from pg_temp.computer_smp_upgrade);
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Penanganan cepat dapat membantu mengamankan akun dan menutup akses yang tidak dikenal.'
from public.questions where id = '4acf2f8b-b57c-5dbe-a44c-1f20f6a134df' and lesson_id = '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5' and status = 'draft'
on conflict (question_id) do update set correct_option = excluded.correct_option, explanation = excluded.explanation
where exists(select 1 from public.questions q join pg_temp.computer_smp_upgrade u on u.id = q.lesson_id
  where q.id = question_keys.question_id);
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'dd69bd70-eadc-5912-b231-b328073812be', id, 'Petunjuk mana yang paling perlu diverifikasi?', '["Portal resmi memberi jadwal kelas biasa","Tutor menyebut topik latihan di kelas","Pesan mendesak meminta kode dan memakai alamat baru","Panduan sekolah menjelaskan cara membuat berkas"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5' and status = 'draft'
on conflict (id) do update set prompt = excluded.prompt, options = excluded.options, status = 'draft'
where questions.lesson_id = excluded.lesson_id
  and questions.lesson_id in (select id from pg_temp.computer_smp_upgrade);
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Gabungan desakan, permintaan kode, dan alamat asing perlu diperiksa secara independen.'
from public.questions where id = 'dd69bd70-eadc-5912-b231-b328073812be' and lesson_id = '96f3ba35-473d-5e6b-8dab-9daed4c1a5c5' and status = 'draft'
on conflict (question_id) do update set correct_option = excluded.correct_option, explanation = excluded.explanation
where exists(select 1 from public.questions q join pg_temp.computer_smp_upgrade u on u.id = q.lesson_id
  where q.id = question_keys.question_id);
commit;
