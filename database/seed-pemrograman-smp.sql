-- Pemrograman SMP, kelas VII Fase D: 5 materi dan 25 soal draf.
-- Regenerasi: npm run db:seed:python
begin;
insert into public.subjects (id, name, slug, description)
values ('a69bd755-e1a5-50cf-a6ce-31b0b8bc47fc', 'Pemrograman SMP', 'pemrograman-smp', 'Praktik Python untuk pemula kelas VII. Mulai dari input sampai proyek inventaris.')
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select '138d4366-54af-5bee-bda3-24af2b5b5c27', id, 'Input, variabel, dan hitung', 'python-kasir-sederhana', 7, 'D', 'Modul 1', 'dasar', 15, 'draft', '{"summary":"Membaca bilangan dari pengguna dan menghitung hasil dengan variabel.","video_url":null,"review_status":"needs_teacher_review","editorial_notice":"Draf pengayaan Fase D untuk kelas VII, menunggu tinjauan guru.","objectives":["Membaca bilangan dari pengguna dan menghitung hasil dengan variabel."],"blocks":[{"type":"text","body":"input() membaca satu baris sebagai teks. Untuk menghitung bilangan bulat, ubah teks dengan int(). Simpan nilai dalam variabel dengan nama yang menjelaskan isinya. print() menampilkan hasil."},{"type":"tip","body":"Pendamping: beri 5 menit untuk menebak keluaran. Jalankan sendiri contohnya di editor, lalu beri waktu murid membaca kode dan menjelaskan alurnya. Pertanyaan awal: Jika ada 3 kotak dan setiap kotak berisi 4 pensil, berapa angka yang tampil?"},{"type":"text","body":"Diskusi: Nilai apa yang disimpan di kotak? Mengapa input() dibungkus dengan int()?\nEksperimen: Ubah isi_per_kotak menjadi 5. Coba masukan 0. Jelaskan hasilnya."},{"type":"text","body":"Tantangan: Buat kalkulator kasir. Baca jumlah buku di baris pertama dan harga satu buku dalam rupiah di baris kedua. Cetak total harga sebagai bilangan bulat, tanpa tulisan tambahan. Kedua masukan berupa bilangan bulat nol atau lebih."},{"type":"tip","body":"Saat memberi umpan balik, lihat keluaran program, cara murid menguji, dan penjelasannya. Sebutkan satu hal yang sudah tepat dan satu percobaan yang bisa dilakukan berikutnya."}]}'::jsonb
from public.subjects where slug = 'pemrograman-smp'
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select 'e4dc7377-4b61-539d-b411-068ae3e38bd3', id, 'Percabangan if dan else', 'python-status-stok', 7, 'D', 'Modul 2', 'dasar', 15, 'draft', '{"summary":"Memilih tindakan berdasarkan perbandingan dan mengecek nilai batas.","video_url":null,"review_status":"needs_teacher_review","editorial_notice":"Draf pengayaan Fase D untuk kelas VII, menunggu tinjauan guru.","objectives":["Memilih tindakan berdasarkan perbandingan dan mengecek nilai batas."],"blocks":[{"type":"text","body":"if menjalankan bloknya saat kondisi benar. else menjalankan blok lain jika kondisi salah. Tanda titik dua membuka blok. Baris dalam blok menjorok empat spasi. Operator >= berarti lebih dari atau sama dengan, sedangkan < berarti kurang dari."},{"type":"tip","body":"Pendamping: beri 5 menit untuk menebak keluaran. Jalankan sendiri contohnya di editor, lalu beri waktu murid membaca kode dan menjelaskan alurnya. Pertanyaan awal: Jika poin tepat 10, cabang mana yang dijalankan?"},{"type":"text","body":"Diskusi: Jelaskan mengapa 9 dan 10 menghasilkan pesan berbeda.\nEksperimen: Ubah target menjadi 15 dan coba masukan 14, 15, serta 16."},{"type":"text","body":"Tantangan: Baca satu bilangan bulat stok, bernilai nol atau lebih. Jika stok kurang dari 3, cetak “Pesan lagi”. Untuk stok 3 ke atas, cetak “Cukup”. Tulis pesannya tanpa tanda kutip."},{"type":"tip","body":"Saat memberi umpan balik, lihat keluaran program, cara murid menguji, dan penjelasannya. Sebutkan satu hal yang sudah tepat dan satu percobaan yang bisa dilakukan berikutnya."}]}'::jsonb
from public.subjects where slug = 'pemrograman-smp'
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select 'c9a0ebfb-3c83-5df7-b292-ba3d2ae879c0', id, 'Perulangan dan daftar', 'python-total-penjualan', 7, 'D', 'Modul 3', 'dasar', 15, 'draft', '{"summary":"Memproses setiap elemen daftar dan menjumlahkannya dengan sebuah penghitung.","video_url":null,"review_status":"needs_teacher_review","editorial_notice":"Draf pengayaan Fase D untuk kelas VII, menunggu tinjauan guru.","objectives":["Memproses setiap elemen daftar dan menjumlahkannya dengan sebuah penghitung."],"blocks":[{"type":"text","body":"Daftar menyimpan beberapa nilai dalam satu variabel. split() memisahkan teks menurut spasi. for membaca elemen satu per satu. Mulai total dari 0 sebelum perulangan, lalu tambahkan nilai saat setiap elemen diproses."},{"type":"tip","body":"Pendamping: beri 5 menit untuk menebak keluaran. Jalankan sendiri contohnya di editor, lalu beri waktu murid membaca kode dan menjelaskan alurnya. Pertanyaan awal: Berapa nilai total setelah angka 4 ditambahkan? Apa hasil akhirnya?"},{"type":"text","body":"Diskusi: Mengapa print(total) ditulis sejajar dengan for, di luar blok?\nEksperimen: Ubah daftar ke [2, 4, 3, 1], lalu coba daftar kosong []."},{"type":"text","body":"Tantangan: Baca satu baris berisi jumlah penjualan harian berupa bilangan bulat yang dipisahkan spasi. Gunakan for untuk menjumlahkan semuanya dan cetak total. Jika barisnya kosong, cetak 0."},{"type":"tip","body":"Saat memberi umpan balik, lihat keluaran program, cara murid menguji, dan penjelasannya. Sebutkan satu hal yang sudah tepat dan satu percobaan yang bisa dilakukan berikutnya."}]}'::jsonb
from public.subjects where slug = 'pemrograman-smp'
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select '364d2953-bbc5-5fc9-a98f-886173f4d3f0', id, 'Fungsi dan nilai balik', 'python-fungsi', 7, 'D', 'Modul 4', 'dasar', 15, 'draft', '{"summary":"Membuat fungsi dengan parameter dan memakai hasil yang dikembalikan.","video_url":null,"review_status":"needs_teacher_review","editorial_notice":"Draf pengayaan Fase D untuk kelas VII, menunggu tinjauan guru.","objectives":["Membuat fungsi dengan parameter dan memakai hasil yang dikembalikan."],"blocks":[{"type":"text","body":"def memberi nama pada langkah yang bisa dipakai berulang kali. Parameter menerima nilai dari pemanggil. return mengembalikan hasil ke pemanggil. print() menampilkan sesuatu di konsol."},{"type":"tip","body":"Pendamping: beri 5 menit untuk menebak keluaran. Jalankan sendiri contohnya di editor, lalu beri waktu murid membaca kode dan menjelaskan alurnya. Pertanyaan awal: Apa yang ditampilkan ketika luas dipanggil dengan 4 dan 3?"},{"type":"text","body":"Diskusi: Apa yang diterima luas_meja dari return? Baris mana yang menampilkannya?\nEksperimen: Panggil luas lagi untuk ukuran 2 dan 5, lalu tampilkan kedua hasilnya."},{"type":"text","body":"Tantangan: Buat fungsi biaya(jumlah, harga) yang mengembalikan hasil kali keduanya. Baca jumlah dan harga dari dua baris, panggil biaya, lalu tampilkan hasilnya sekali. Semua masukan bilangan bulat nol atau lebih."},{"type":"tip","body":"Saat memberi umpan balik, lihat keluaran program, cara murid menguji, dan penjelasannya. Sebutkan satu hal yang sudah tepat dan satu percobaan yang bisa dilakukan berikutnya."}]}'::jsonb
from public.subjects where slug = 'pemrograman-smp'
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select 'a75ee34b-d906-5ef9-bf6a-b7481dc13643', id, 'Proyek inventaris kelas', 'python-proyek-inventaris', 7, 'D', 'Modul 5', 'sedang', 15, 'draft', '{"summary":"Memecah masalah menjadi input, perhitungan total, dan penghitungan stok rendah.","video_url":null,"review_status":"needs_teacher_review","editorial_notice":"Draf pengayaan Fase D untuk kelas VII, menunggu tinjauan guru.","objectives":["Memecah masalah menjadi input, perhitungan total, dan penghitungan stok rendah."],"blocks":[{"type":"text","body":"Tulis langkah dalam pseudocode sebelum membuat program. BACA daftar stok. ATUR total dan rendah ke 0. UNTUK SETIAP stok, tambahkan ke total. JIKA stok di bawah 3, tambah rendah. Setelah perulangan, TAMPILKAN total dan rendah."},{"type":"tip","body":"Pendamping: beri 5 menit untuk menebak keluaran. Jalankan sendiri contohnya di editor, lalu beri waktu murid membaca kode dan menjelaskan alurnya. Pertanyaan awal: Berapa nilai yang memenuhi kondisi >= 7? Apakah 7 ikut dihitung?"},{"type":"text","body":"Diskusi: Bandingkan posisi if, penambahan penghitung, dan print. Mengapa tingkat indentasinya berbeda?\nEksperimen: Ganti kondisi agar hanya menghitung nilai di bawah 7, lalu uji daftar yang berisi tepat 7."},{"type":"text","body":"Tantangan: Baca satu baris berisi stok beberapa barang, dipisahkan spasi. Nilainya bilangan bulat nol atau lebih. Cetak jumlah semua stok di baris pertama. Di baris kedua, cetak banyak barang yang stoknya kurang dari 3. Untuk baris kosong, hasilnya 0 di kedua baris."},{"type":"tip","body":"Saat memberi umpan balik, lihat keluaran program, cara murid menguji, dan penjelasannya. Sebutkan satu hal yang sudah tepat dan satu percobaan yang bisa dilakukan berikutnya."}]}'::jsonb
from public.subjects where slug = 'pemrograman-smp'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '2eb7775d-f989-570a-8a7d-0437bacdd37f', id, 'Jika pengguna mengetik 5, tipe hasil input() apa?', '["Bilangan bulat","Teks","Daftar","Boolean"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '138d4366-54af-5bee-bda3-24af2b5b5c27' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'input() membaca teks. int() mengubah teks angka menjadi bilangan bulat.'
from public.questions where id = '2eb7775d-f989-570a-8a7d-0437bacdd37f' and lesson_id = '138d4366-54af-5bee-bda3-24af2b5b5c27' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '559370bd-aca8-5ead-90ee-17961f387c42', id, 'Jika harga = 2000 dan jumlah = 3, apa hasil harga * jumlah?', '["2003","600","6000","200020002000"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '138d4366-54af-5bee-bda3-24af2b5b5c27' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Perkalian dua bilangan bulat menghasilkan 6000.'
from public.questions where id = '559370bd-aca8-5ead-90ee-17961f387c42' and lesson_id = '138d4366-54af-5bee-bda3-24af2b5b5c27' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '3b4da988-d8b4-5c9f-9f35-cec35af0e645', id, 'Apa yang ditampilkan print(int("7") + 2)?', '["9","72","7","Kesalahan"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '138d4366-54af-5bee-bda3-24af2b5b5c27' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'int("7") menghasilkan bilangan 7, lalu ditambah 2.'
from public.questions where id = '3b4da988-d8b4-5c9f-9f35-cec35af0e645' and lesson_id = '138d4366-54af-5bee-bda3-24af2b5b5c27' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '0aea4d7a-d6ba-59ab-8608-ff68298e6e9e', id, 'Nama variabel mana paling jelas untuk menyimpan harga satu buku?', '["x","hasil_akhir","nomor","harga_satuan"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '138d4366-54af-5bee-bda3-24af2b5b5c27' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'harga_satuan menjelaskan isi variabel.'
from public.questions where id = '0aea4d7a-d6ba-59ab-8608-ff68298e6e9e' and lesson_id = '138d4366-54af-5bee-bda3-24af2b5b5c27' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '4bf76578-939b-5d18-a6fb-ad16072c7710', id, 'Mengapa mencoba jumlah 0 saat menguji kasir?', '["Agar hasilnya selalu 1","Untuk memeriksa bahwa pembelian kosong totalnya 0","Untuk mengubah harga satuan","Agar input menjadi daftar"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '138d4366-54af-5bee-bda3-24af2b5b5c27' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Nol adalah nilai yang sah dan total pembelian harus nol.'
from public.questions where id = '4bf76578-939b-5d18-a6fb-ad16072c7710' and lesson_id = '138d4366-54af-5bee-bda3-24af2b5b5c27' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '90802244-4f82-51a5-adcd-b91319e9f7ef', id, 'Jika syaratnya stok < 3, apa hasil perbandingan saat stok = 3?', '["Benar","Tidak dapat dihitung","Salah","3"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'e4dc7377-4b61-539d-b411-068ae3e38bd3' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Nilai 3 sama dengan batas, sehingga tidak kurang dari 3.'
from public.questions where id = '90802244-4f82-51a5-adcd-b91319e9f7ef' and lesson_id = 'e4dc7377-4b61-539d-b411-068ae3e38bd3' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'b6d786f7-3c69-5072-9132-ca9513a06077', id, 'Kapan blok else dijalankan?', '["Saat kondisi if salah","Setiap kali sebelum if","Saat kondisi if benar","Hanya saat input kosong"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'e4dc7377-4b61-539d-b411-068ae3e38bd3' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'else adalah tindakan alternatif ketika kondisi if salah.'
from public.questions where id = 'b6d786f7-3c69-5072-9132-ca9513a06077' and lesson_id = 'e4dc7377-4b61-539d-b411-068ae3e38bd3' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '9c06f1cf-28fa-5883-837b-dfcc340d889d', id, 'Apa arti stok >= 3?', '["Stok kurang dari 3","Stok berbeda dari 3","Stok tepat 3 saja","Stok minimal 3"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'e4dc7377-4b61-539d-b411-068ae3e38bd3' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'Operator >= mencakup nilai yang sama dengan batas maupun lebih besar.'
from public.questions where id = '9c06f1cf-28fa-5883-837b-dfcc340d889d' and lesson_id = 'e4dc7377-4b61-539d-b411-068ae3e38bd3' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '3dba1ccd-d03e-50ee-b8d7-f73e5d85df16', id, 'Bagaimana menulis baris yang ada di dalam blok if pada latihan ini?', '["Sejajar dengan if","Menjorok empat spasi","Dimulai dengan tanda pagar","Ditaruh sebelum if"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'e4dc7377-4b61-539d-b411-068ae3e38bd3' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Python memakai indentasi untuk menentukan baris mana yang termasuk blok.'
from public.questions where id = '3dba1ccd-d03e-50ee-b8d7-f73e5d85df16' and lesson_id = 'e4dc7377-4b61-539d-b411-068ae3e38bd3' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'd8c3eaca-39d4-5880-8329-d7aec62f58cf', id, 'Masukan mana yang paling tepat untuk memeriksa pergantian cabang stok < 3?', '["0 dan 1","5 dan 6","2 dan 3","4 dan 5"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'e4dc7377-4b61-539d-b411-068ae3e38bd3' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Nilai 2 dan 3 berada langsung di kedua sisi pergantian cabang.'
from public.questions where id = 'd8c3eaca-39d4-5880-8329-d7aec62f58cf' and lesson_id = 'e4dc7377-4b61-539d-b411-068ae3e38bd3' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '066722b4-59ab-5b78-a708-3c38692deb43', id, 'Berapa kali blok for berjalan untuk daftar [2, 4, 3]?', '["3","2","4","9"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'c9a0ebfb-3c83-5df7-b292-ba3d2ae879c0' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'Ada tiga elemen, jadi badan for berjalan tiga kali.'
from public.questions where id = '066722b4-59ab-5b78-a708-3c38692deb43' and lesson_id = 'c9a0ebfb-3c83-5df7-b292-ba3d2ae879c0' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '252980c8-3e2e-5ded-9293-572cf440e856', id, 'Apa hasil "2  5".split()?', '["[2, 5]","\"25\"","[\"2  5\"]","[\"2\", \"5\"]"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'c9a0ebfb-3c83-5df7-b292-ba3d2ae879c0' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'split() memisahkan teks pada rangkaian spasi dan menghasilkan daftar teks.'
from public.questions where id = '252980c8-3e2e-5ded-9293-572cf440e856' and lesson_id = 'c9a0ebfb-3c83-5df7-b292-ba3d2ae879c0' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'a0abebb7-e28b-5785-99bc-df5f88e31e92', id, 'Untuk mencetak total satu kali setelah semua nilai dijumlah, di mana tempat print?', '["Di awal blok for","Di luar blok for setelah perulangan","Sebelum total dibuat","Pada baris if"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'c9a0ebfb-3c83-5df7-b292-ba3d2ae879c0' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Baris setelah for menunggu semua elemen selesai diproses.'
from public.questions where id = 'a0abebb7-e28b-5785-99bc-df5f88e31e92' and lesson_id = 'c9a0ebfb-3c83-5df7-b292-ba3d2ae879c0' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '122e54ed-e024-5b77-a130-b69c69943822', id, 'Apa hasil penjumlahan daftar kosong jika total dimulai dari 0?', '["1","Kesalahan","0","Elemen terakhir"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'c9a0ebfb-3c83-5df7-b292-ba3d2ae879c0' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Perulangan atas daftar kosong tidak mengubah nilai awal total.'
from public.questions where id = '122e54ed-e024-5b77-a130-b69c69943822' and lesson_id = 'c9a0ebfb-3c83-5df7-b292-ba3d2ae879c0' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '82fab431-cdf2-5118-8de7-903ddcd6a9f3', id, 'Jika total saat ini 4 dan elemen berikutnya 6, berapa total sesudah total = total + elemen?', '["10","4","6","46"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'c9a0ebfb-3c83-5df7-b292-ba3d2ae879c0' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'Nilai baru dihitung dari 4 + 6 ketika elemen sudah berupa bilangan.'
from public.questions where id = '82fab431-cdf2-5118-8de7-903ddcd6a9f3' and lesson_id = 'c9a0ebfb-3c83-5df7-b292-ba3d2ae879c0' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'abb0ea5a-6889-51e3-aa4c-4b355265ce9c', id, 'Apa yang dilakukan return pada fungsi biaya?', '["Mencetak nilai","Membaca input berikutnya","Mengulang fungsi","Mengirimkan hasil ke pemanggil"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '364d2953-bbc5-5fc9-a98f-886173f4d3f0' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'return mengembalikan nilai agar dapat disimpan atau dipakai oleh pemanggil.'
from public.questions where id = 'abb0ea5a-6889-51e3-aa4c-4b355265ce9c' and lesson_id = '364d2953-bbc5-5fc9-a98f-886173f4d3f0' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '6446d033-992a-5bd5-bdb6-0703a58697b5', id, 'Di def luas(panjang, lebar):, mana parameternya?', '["luas","panjang dan lebar","def","panjang saja"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '364d2953-bbc5-5fc9-a98f-886173f4d3f0' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Kedua nama dalam kurung menerima nilai saat fungsi dipanggil.'
from public.questions where id = '6446d033-992a-5bd5-bdb6-0703a58697b5' and lesson_id = '364d2953-bbc5-5fc9-a98f-886173f4d3f0' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '0066d5af-eb71-533d-af67-3758b37fc781', id, 'Jika biaya(jumlah, harga) mengembalikan jumlah * harga, apa hasil biaya(2, 3500)?', '["7000","3502","3500","2"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '364d2953-bbc5-5fc9-a98f-886173f4d3f0' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'Nilai parameter saat pemanggilan adalah 2 dan 3500, sehingga produknya 7000.'
from public.questions where id = '0066d5af-eb71-533d-af67-3758b37fc781' and lesson_id = '364d2953-bbc5-5fc9-a98f-886173f4d3f0' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '9d45dced-22d4-509a-b709-2dd50633b26e', id, 'Baris mana yang memanggil fungsi luas dan menyimpan hasilnya?', '["def luas(p, l):","return p * l","hasil = luas(4, 3)","print(\"luas\")"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '364d2953-bbc5-5fc9-a98f-886173f4d3f0' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Pemanggilan luas(4, 3) menghasilkan nilai yang dapat disimpan di hasil.'
from public.questions where id = '9d45dced-22d4-509a-b709-2dd50633b26e' and lesson_id = '364d2953-bbc5-5fc9-a98f-886173f4d3f0' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '732f6bfd-4f2d-53c2-ad71-686dd58d170a', id, 'Jika fungsi hanya menjalankan print(5) tanpa return, apa nilai yang diterima pemanggil?', '["5","\"5\"","0","None"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '364d2953-bbc5-5fc9-a98f-886173f4d3f0' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'Tanpa return dengan nilai, hasil fungsi adalah None meski konsol menampilkan 5.'
from public.questions where id = '732f6bfd-4f2d-53c2-ad71-686dd58d170a' and lesson_id = '364d2953-bbc5-5fc9-a98f-886173f4d3f0' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '7db8448d-3f31-5f50-b537-1b20488913ff', id, 'Untuk stok 2, 3, 0, 5, berapa barang yang stoknya kurang dari 3?', '["1","2","3","4"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'a75ee34b-d906-5ef9-bf6a-b7481dc13643' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Stok 2 dan 0 kurang dari 3. Stok 3 tepat pada batas.'
from public.questions where id = '7db8448d-3f31-5f50-b537-1b20488913ff' and lesson_id = 'a75ee34b-d906-5ef9-bf6a-b7481dc13643' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '2294679c-cca9-5035-a65a-f9635014ecc6', id, 'Variabel mana yang harus ditambah untuk setiap barang, berapa pun stoknya?', '["Penghitung stok rendah","Batas stok","Total stok","Nama barang"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'a75ee34b-d906-5ef9-bf6a-b7481dc13643' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Total stok menjumlahkan seluruh nilai, termasuk saat stok sama dengan batas.'
from public.questions where id = '2294679c-cca9-5035-a65a-f9635014ecc6' and lesson_id = 'a75ee34b-d906-5ef9-bf6a-b7481dc13643' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '3ab567ef-0b5a-584e-9435-f973b0eaad3c', id, 'Masukan mana paling tepat untuk menguji daftar tanpa barang?', '["3 3","2","0 5","Baris kosong"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'a75ee34b-d906-5ef9-bf6a-b7481dc13643' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'Baris kosong mewakili daftar tanpa elemen. Keduanya seharusnya menghasilkan 0.'
from public.questions where id = '3ab567ef-0b5a-584e-9435-f973b0eaad3c' and lesson_id = 'a75ee34b-d906-5ef9-bf6a-b7481dc13643' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '39f3eb33-3a5f-5bfd-9b68-cfdcae71b80f', id, 'Jika daftar hanya berisi 3 dan 8, apa yang dicetak di baris kedua?', '["0","2","8","11"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'a75ee34b-d906-5ef9-bf6a-b7481dc13643' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'Baris kedua menghitung stok di bawah 3. Kedua nilai tidak memenuhi.'
from public.questions where id = '39f3eb33-3a5f-5bfd-9b68-cfdcae71b80f' and lesson_id = 'a75ee34b-d906-5ef9-bf6a-b7481dc13643' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '1f21b8cc-1aea-57d0-b4dc-144c4979f3a7', id, 'Apa refleksi yang membantu tutor mengerti prosesmu?', '["“Program selesai.”","“Untuk input 3 dan 2, hanya 2 yang dihitung karena syaratnya < 3.”","“Kodeku panjang.”","“Aku sudah membuka editor.”"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'a75ee34b-d906-5ef9-bf6a-b7481dc13643' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Refleksi yang baik menghubungkan kondisi, masukan yang diuji, dan hasilnya.'
from public.questions where id = '1f21b8cc-1aea-57d0-b4dc-144c4979f3a7' and lesson_id = 'a75ee34b-d906-5ef9-bf6a-b7481dc13643' and status = 'draft'
on conflict do nothing;
commit;
