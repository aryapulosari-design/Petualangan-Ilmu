-- Pemrograman SMP, kelas VII–IX Fase D: 5 materi dan 25 soal draf per tingkat.
-- Regenerasi: npm run db:seed:python
begin;
insert into public.subjects (id, name, slug, description)
values ('a69bd755-e1a5-50cf-a6ce-31b0b8bc47fc', 'Pemrograman SMP', 'pemrograman-smp', 'Praktik Python untuk pemula kelas VII–IX. Mulai dari input sampai proyek inventaris.')
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select '138d4366-54af-5bee-bda3-24af2b5b5c27', id, 'Input, variabel, dan hitung', 'python-kasir-sederhana', 7, 'D', 'Modul 1', 'dasar', 15, 'draft', '{"summary":"Membaca bilangan dari pengguna dan menghitung hasil dengan variabel.","video_url":null,"review_status":"needs_teacher_review","editorial_notice":"Draf pemrograman Fase D, menunggu tinjauan guru.","objectives":["Membaca bilangan dari pengguna dan menghitung hasil dengan variabel."],"source_refs":[{"title":"Tipe bilangan dan operasi","url":"https://docs.python.org/3.12/tutorial/introduction.html#numbers"},{"title":"Fungsi input() dan int()","url":"https://docs.python.org/3.12/library/functions.html#input"}],"blocks":[{"type":"text","body":"input() membaca satu baris sebagai teks. Untuk menghitung bilangan bulat, ubah teks dengan int(). Simpan nilai dalam variabel dengan nama yang menjelaskan isinya. print() menampilkan hasil."},{"type":"text","heading":"Masukan, proses, dan keluaran","body":"Mulai dengan tiga pertanyaan. Data apa yang dibutuhkan, apa yang dihitung, dan apa yang perlu ditampilkan? Untuk menghitung jumlah pensil, masukan adalah jumlah kotak, prosesnya perkalian dengan isi tiap kotak, dan keluarannya jumlah seluruh pensil. Python mengikuti urutan baris dari atas ke bawah."},{"type":"text","heading":"Teks dan bilangan bulat","body":"Angka yang diketik ke input() masih berupa teks. Misalnya, \"2\" + \"3\" menghasilkan \"23\", sedangkan int(\"2\") + int(\"3\") menghasilkan 5. Untuk latihan ini, ketik 4500 untuk harga empat ribu lima ratus rupiah. Teks seperti Rp4.500 atau 4.500 tidak dapat dibaca langsung sebagai bilangan bulat oleh int()."},{"type":"text","heading":"Membaca penugasan","body":"Pada jumlah = jumlah + 1, Python menghitung sisi kanan memakai nilai lama, lalu menyimpan hasilnya dengan nama jumlah. Jika awalnya 4, nilai baru adalah 5. Gunakan nama yang menjelaskan isi dan satuannya, misalnya harga_rupiah."},{"type":"text","heading":"Menelusuri contoh","body":"Saat masukan 3, int(input()) menghasilkan 3. Karena isi_per_kotak bernilai 4, perkaliannya menghasilkan 12. print() kemudian menampilkan 12. Ulangi untuk masukan 0 dan periksa hasilnya."},{"type":"text","heading":"Latihan tambahan","body":"Hitung jumlah halaman yang masih perlu dibaca. Masukan pertama jumlah seluruh halaman, masukan kedua jumlah yang sudah dibaca. Coba 60 dan 25, lalu 40 dan 40. Hasilnya berturut-turut 35 dan 0."},{"type":"tip","body":"Pendamping: beri 5 menit untuk menebak keluaran. Jalankan sendiri contohnya di editor, lalu beri waktu murid membaca kode dan menjelaskan alurnya. Pertanyaan awal: Jika ada 3 kotak dan setiap kotak berisi 4 pensil, berapa angka yang tampil?"},{"type":"text","body":"Diskusi: Nilai apa yang disimpan di kotak? Mengapa input() dibungkus dengan int()?\nEksperimen: Ubah isi_per_kotak menjadi 5. Coba masukan 0. Jelaskan hasilnya."},{"type":"text","body":"Tantangan: Buat kalkulator kasir. Baca jumlah buku di baris pertama dan harga satu buku dalam rupiah di baris kedua. Cetak total harga sebagai bilangan bulat, tanpa tulisan tambahan. Kedua masukan berupa bilangan bulat nol atau lebih."},{"type":"tip","body":"Saat memberi umpan balik, lihat keluaran program, cara murid menguji, dan penjelasannya. Sebutkan satu hal yang sudah tepat dan satu percobaan yang bisa dilakukan berikutnya."}]}'::jsonb
from public.subjects where slug = 'pemrograman-smp'
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select 'e4dc7377-4b61-539d-b411-068ae3e38bd3', id, 'Percabangan if dan else', 'python-status-stok', 7, 'D', 'Modul 2', 'dasar', 15, 'draft', '{"summary":"Memilih tindakan berdasarkan perbandingan dan mengecek nilai batas.","video_url":null,"review_status":"needs_teacher_review","editorial_notice":"Draf pemrograman Fase D, menunggu tinjauan guru.","objectives":["Memilih tindakan berdasarkan perbandingan dan mengecek nilai batas."],"source_refs":[{"title":"Percabangan if dan elif","url":"https://docs.python.org/3.12/tutorial/controlflow.html#if-statements"},{"title":"Operator pembanding","url":"https://docs.python.org/3.12/library/stdtypes.html#comparisons"}],"blocks":[{"type":"text","body":"if menjalankan bloknya saat kondisi benar. else menjalankan blok lain jika kondisi salah. Tanda titik dua membuka blok. Baris dalam blok menjorok empat spasi. Operator >= berarti lebih dari atau sama dengan, sedangkan < berarti kurang dari."},{"type":"text","heading":"Kondisi menghasilkan benar atau salah","body":"Perbandingan 9 >= 10 menghasilkan False, sedangkan 10 >= 10 menghasilkan True. Tanda = menyimpan nilai, sementara == membandingkan kesamaan. Pada if kondisi:, blok yang berindentasi di bawahnya dijalankan saat kondisi bernilai True."},{"type":"text","heading":"Urutan keputusan","body":"Dalam satu rangkaian if, elif, dan else, Python memilih cabang pertama yang syaratnya benar. Misalnya, stok 0 berarti “Habis”, stok 1 atau 2 berarti “Hampir habis”, dan stok 3 ke atas berarti “Cukup”. Periksa stok == 0 dahulu. Jika stok < 3 diperiksa lebih dahulu, stok 0 akan masuk ke cabang itu."},{"type":"text","heading":"Uji nilai di sekitar batas","body":"Untuk ambang minimal 10, jalankan program dengan 9, 10, dan 11. Keluaran dari contoh adalah “Belum tercapai”, “Tercapai”, dan “Tercapai”. Jika hasil pada 10 berbeda, periksa apakah kamu memakai > atau >=."},{"type":"text","heading":"Indentasi dan alur","body":"Gunakan empat spasi untuk baris dalam blok. Sejajarkan else dengan if. Baris yang sejajar setelah kedua blok akan berjalan sesudah keputusan diambil. Jika muncul IndentationError, baca nomor baris dan periksa juga baris sebelumnya."},{"type":"text","heading":"Latihan tambahan","body":"Klasifikasikan waktu pengembalian buku. Masukan negatif berarti lebih awal, nol berarti tepat waktu, dan positif berarti terlambat. Uji dengan -1, 0, dan 1, lalu jelaskan mengapa ketiganya perlu diuji."},{"type":"tip","body":"Pendamping: beri 5 menit untuk menebak keluaran. Jalankan sendiri contohnya di editor, lalu beri waktu murid membaca kode dan menjelaskan alurnya. Pertanyaan awal: Jika poin tepat 10, cabang mana yang dijalankan?"},{"type":"text","body":"Diskusi: Jelaskan mengapa 9 dan 10 menghasilkan pesan berbeda.\nEksperimen: Ubah target menjadi 15 dan coba masukan 14, 15, serta 16."},{"type":"text","body":"Tantangan: Baca satu bilangan bulat stok, bernilai nol atau lebih. Jika stok kurang dari 3, cetak “Pesan lagi”. Untuk stok 3 ke atas, cetak “Cukup”. Tulis pesannya tanpa tanda kutip."},{"type":"tip","body":"Saat memberi umpan balik, lihat keluaran program, cara murid menguji, dan penjelasannya. Sebutkan satu hal yang sudah tepat dan satu percobaan yang bisa dilakukan berikutnya."}]}'::jsonb
from public.subjects where slug = 'pemrograman-smp'
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select 'c9a0ebfb-3c83-5df7-b292-ba3d2ae879c0', id, 'Perulangan dan daftar', 'python-total-penjualan', 7, 'D', 'Modul 3', 'dasar', 15, 'draft', '{"summary":"Memproses setiap elemen daftar dan menjumlahkannya dengan sebuah penghitung.","video_url":null,"review_status":"needs_teacher_review","editorial_notice":"Draf pemrograman Fase D, menunggu tinjauan guru.","objectives":["Memproses setiap elemen daftar dan menjumlahkannya dengan sebuah penghitung."],"source_refs":[{"title":"Daftar Python","url":"https://docs.python.org/3.12/tutorial/introduction.html#lists"},{"title":"Perulangan for","url":"https://docs.python.org/3.12/tutorial/controlflow.html#for-statements"},{"title":"Cara kerja str.split()","url":"https://docs.python.org/3.12/library/stdtypes.html#str.split"}],"blocks":[{"type":"text","body":"Daftar menyimpan beberapa nilai dalam satu variabel. split() memisahkan teks menurut spasi. for membaca elemen satu per satu. Mulai total dari 0 sebelum perulangan, lalu tambahkan nilai saat setiap elemen diproses."},{"type":"text","heading":"Daftar dan urutan","body":"Daftar [2, 4, 3] memiliki tiga elemen. Python menghitung indeks mulai dari 0, sehingga jarak[0] bernilai 2 dan jarak[2] bernilai 3. Daftar kosong ditulis []. Untuk menjumlahkan semua elemen, gunakan for untuk mengambil nilai satu per satu."},{"type":"text","heading":"Dari teks menjadi daftar","body":"input().split() pada masukan 2  5 3 menghasilkan [\"2\", \"5\", \"3\"]. Spasi ganda tetap memisahkan angka dengan baik. Setiap elemen masih teks. Ubah dengan int() sebelum menambahkannya ke total. Baris kosong menghasilkan daftar kosong."},{"type":"text","heading":"Total yang berubah setiap putaran","body":"Pada contoh, total berawal dari 0. Setelah membaca 2, total menjadi 2. Setelah membaca 4, total menjadi 6. Setelah membaca 3, total menjadi 9. Buat total sebelum for agar nilai dari putaran sebelumnya tetap tersedia."},{"type":"text","heading":"Satu keluaran atau banyak keluaran","body":"print(total) di dalam blok akan menampilkan hasil antara. Jika diminta satu hasil akhir, sejajarkan print(total) dengan for. Saat daftar kosong, isi blok for tidak berjalan dan hasil akhir tetap 0."},{"type":"text","heading":"Latihan tambahan","body":"Baca daftar skor, lalu hitung berapa skor bernilai minimal 70. Uji masukan 69 70 92 dan baris kosong. Hasilnya 2 dan 0. Untuk setiap skor yang memenuhi syarat, tambahkan 1 ke penghitung."},{"type":"tip","body":"Pendamping: beri 5 menit untuk menebak keluaran. Jalankan sendiri contohnya di editor, lalu beri waktu murid membaca kode dan menjelaskan alurnya. Pertanyaan awal: Berapa nilai total setelah angka 4 ditambahkan? Apa hasil akhirnya?"},{"type":"text","body":"Diskusi: Mengapa print(total) ditulis sejajar dengan for, di luar blok?\nEksperimen: Ubah daftar ke [2, 4, 3, 1], lalu coba daftar kosong []."},{"type":"text","body":"Tantangan: Baca satu baris berisi jumlah penjualan harian berupa bilangan bulat yang dipisahkan spasi. Gunakan for untuk menjumlahkan semuanya dan cetak total. Jika barisnya kosong, cetak 0."},{"type":"tip","body":"Saat memberi umpan balik, lihat keluaran program, cara murid menguji, dan penjelasannya. Sebutkan satu hal yang sudah tepat dan satu percobaan yang bisa dilakukan berikutnya."}]}'::jsonb
from public.subjects where slug = 'pemrograman-smp'
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select '364d2953-bbc5-5fc9-a98f-886173f4d3f0', id, 'Fungsi dan nilai balik', 'python-fungsi', 7, 'D', 'Modul 4', 'dasar', 15, 'draft', '{"summary":"Membuat fungsi dengan parameter dan memakai hasil yang dikembalikan.","video_url":null,"review_status":"needs_teacher_review","editorial_notice":"Draf pemrograman Fase D, menunggu tinjauan guru.","objectives":["Membuat fungsi dengan parameter dan memakai hasil yang dikembalikan."],"source_refs":[{"title":"Mendefinisikan fungsi dan return","url":"https://docs.python.org/3.12/tutorial/controlflow.html#defining-functions"},{"title":"Fungsi print()","url":"https://docs.python.org/3.12/library/functions.html#print"}],"blocks":[{"type":"text","body":"def memberi nama pada langkah yang bisa dipakai berulang kali. Parameter menerima nilai dari pemanggil. return mengembalikan hasil ke pemanggil. print() menampilkan sesuatu di konsol."},{"type":"text","heading":"Definisi, parameter, dan argumen","body":"Pada def luas(panjang, lebar):, panjang dan lebar adalah parameter. Pada luas(4, 3), angka 4 dan 3 adalah argumen. Saat dipanggil, fungsi memakai 4 sebagai panjang dan 3 sebagai lebar. Menulis definisi saja belum menjalankan isi fungsi."},{"type":"text","heading":"Nilai balik dan keluaran layar","body":"return panjang * lebar memberi nilai itu kepada pemanggil. Nilainya bisa disimpan atau dipakai pada perhitungan lain. print() menuliskan sesuatu ke konsol. Jika fungsi selesai tanpa return yang membawa nilai, pemanggil menerima None."},{"type":"text","heading":"Satu fungsi untuk satu pekerjaan","body":"Biarkan fungsi luas menerima ukuran dan mengembalikan hasil. Baca masukan dengan input() di luar fungsi, lalu panggil dan tampilkan hasilnya. Susunan ini memudahkan menguji luas(4, 3) dan luas(2, 5) tanpa mengetik ulang masukan."},{"type":"text","heading":"Uji panggilan yang berbeda","body":"Coba luas(4, 3), luas(2, 5), dan luas(0, 5). Hasilnya 12, 10, dan 0. Gunakan hasil yang diharapkan untuk memeriksa apakah kedua parameter benar-benar dipakai."},{"type":"text","heading":"Latihan tambahan","body":"Tulis fungsi keliling(panjang, lebar) yang mengembalikan 2 * (panjang + lebar). Simpan hasil keliling(4, 3) dan keliling(5, 5), lalu tampilkan keduanya. Hasil yang diharapkan adalah 14 dan 20."},{"type":"tip","body":"Pendamping: beri 5 menit untuk menebak keluaran. Jalankan sendiri contohnya di editor, lalu beri waktu murid membaca kode dan menjelaskan alurnya. Pertanyaan awal: Apa yang ditampilkan ketika luas dipanggil dengan 4 dan 3?"},{"type":"text","body":"Diskusi: Apa yang diterima luas_meja dari return? Baris mana yang menampilkannya?\nEksperimen: Panggil luas lagi untuk ukuran 2 dan 5, lalu tampilkan kedua hasilnya."},{"type":"text","body":"Tantangan: Buat fungsi biaya(jumlah, harga) yang mengembalikan hasil kali keduanya. Baca jumlah dan harga dari dua baris, panggil biaya, lalu tampilkan hasilnya sekali. Semua masukan bilangan bulat nol atau lebih."},{"type":"tip","body":"Saat memberi umpan balik, lihat keluaran program, cara murid menguji, dan penjelasannya. Sebutkan satu hal yang sudah tepat dan satu percobaan yang bisa dilakukan berikutnya."}]}'::jsonb
from public.subjects where slug = 'pemrograman-smp'
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select 'a75ee34b-d906-5ef9-bf6a-b7481dc13643', id, 'Proyek inventaris kelas', 'python-proyek-inventaris', 7, 'D', 'Modul 5', 'sedang', 15, 'draft', '{"summary":"Memecah masalah menjadi input, perhitungan total, dan penghitungan stok rendah.","video_url":null,"review_status":"needs_teacher_review","editorial_notice":"Draf pemrograman Fase D, menunggu tinjauan guru.","objectives":["Memecah masalah menjadi input, perhitungan total, dan penghitungan stok rendah."],"source_refs":[{"title":"Pseudocode dan data sederhana dalam Informatika Fase D","url":"https://repositori.kemendikdasmen.go.id/33634/"},{"title":"Perulangan dan percabangan Python","url":"https://docs.python.org/3.12/tutorial/controlflow.html"},{"title":"Memahami pesan kesalahan","url":"https://docs.python.org/3.12/tutorial/errors.html#syntax-errors"}],"blocks":[{"type":"text","body":"Tulis langkah dalam pseudocode sebelum membuat program. BACA daftar stok. ATUR total dan rendah ke 0. UNTUK SETIAP stok, tambahkan ke total. JIKA stok di bawah 3, tambah rendah. Setelah perulangan, TAMPILKAN total dan rendah."},{"type":"text","heading":"Baca syarat proyek","body":"Satu baris berisi jumlah unit per barang. Program menghasilkan dua angka pada dua baris. Baris pertama menjumlahkan semua unit. Baris kedua menghitung berapa jenis barang yang stoknya kurang dari 3. Pisahkan arti kedua angka sebelum menulis kode."},{"type":"text","heading":"Susun langkah sebelum menulis Python","body":"Tulis pseudocode dengan indentasi. Baca daftar, mulai total dan rendah dari 0, lalu kunjungi setiap nilai. Di dalam perulangan, tambahkan nilainya ke total. Jika nilainya di bawah 3, tambahkan 1 ke rendah. Tampilkan kedua hasil setelah perulangan selesai."},{"type":"text","heading":"Telusuri nilai di kertas","body":"Untuk masukan 2 3 0 5, pasangan (total, rendah) berubah dari (0, 0) menjadi (2, 1), (5, 1), (5, 2), lalu (10, 2). Stok 3 ikut dijumlahkan tetapi belum termasuk stok rendah. Nilai 0 tidak menambah total, namun tetap dihitung sebagai satu jenis barang yang stoknya rendah."},{"type":"text","heading":"Rancang uji yang berbeda","body":"Coba daftar biasa 2 3 0 5, kasus tepat batas 3, semua stok rendah 0 1 2, dan baris kosong. Untuk kasus 3, hasilnya 3 lalu 0. Untuk 0 1 2, hasilnya 3 lalu 3. Jika ada lebih dari dua baris keluaran, periksa posisi print()."},{"type":"text","heading":"Pengembangan berikutnya","body":"Setelah versi dasar benar, coba pisahkan penghitungan stok rendah ke sebuah fungsi. Beri nama yang menjelaskan tugasnya. Ulangi kasus uji sebelumnya dan jelaskan bagaimana kamu tahu hasil fungsi sama dengan hasil versi pertama."},{"type":"tip","body":"Pendamping: beri 5 menit untuk menebak keluaran. Jalankan sendiri contohnya di editor, lalu beri waktu murid membaca kode dan menjelaskan alurnya. Pertanyaan awal: Berapa nilai yang memenuhi kondisi >= 7? Apakah 7 ikut dihitung?"},{"type":"text","body":"Diskusi: Bandingkan posisi if, penambahan penghitung, dan print. Mengapa tingkat indentasinya berbeda?\nEksperimen: Ganti kondisi agar hanya menghitung nilai di bawah 7, lalu uji daftar yang berisi tepat 7."},{"type":"text","body":"Tantangan: Baca satu baris berisi stok beberapa barang, dipisahkan spasi. Nilainya bilangan bulat nol atau lebih. Cetak jumlah semua stok di baris pertama. Di baris kedua, cetak banyak barang yang stoknya kurang dari 3. Untuk baris kosong, hasilnya 0 di kedua baris."},{"type":"tip","body":"Saat memberi umpan balik, lihat keluaran program, cara murid menguji, dan penjelasannya. Sebutkan satu hal yang sudah tepat dan satu percobaan yang bisa dilakukan berikutnya."}]}'::jsonb
from public.subjects where slug = 'pemrograman-smp'
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select '1431a382-ca01-5b76-ab75-7d79d1b1e3a8', id, 'Input, variabel, dan hitung', 'smp-8-python-kasir-sederhana', 8, 'D', 'Modul 1', 'dasar', 15, 'draft', '{"summary":"Membaca bilangan dari pengguna dan menghitung hasil dengan variabel.","video_url":null,"review_status":"needs_teacher_review","editorial_notice":"Draf pemrograman Fase D, menunggu tinjauan guru.","objectives":["Membaca bilangan dari pengguna dan menghitung hasil dengan variabel."],"source_refs":[{"title":"Tipe bilangan dan operasi","url":"https://docs.python.org/3.12/tutorial/introduction.html#numbers"},{"title":"Fungsi input() dan int()","url":"https://docs.python.org/3.12/library/functions.html#input"}],"blocks":[{"type":"text","body":"input() membaca satu baris sebagai teks. Untuk menghitung bilangan bulat, ubah teks dengan int(). Simpan nilai dalam variabel dengan nama yang menjelaskan isinya. print() menampilkan hasil."},{"type":"text","heading":"Masukan, proses, dan keluaran","body":"Mulai dengan tiga pertanyaan. Data apa yang dibutuhkan, apa yang dihitung, dan apa yang perlu ditampilkan? Untuk menghitung jumlah pensil, masukan adalah jumlah kotak, prosesnya perkalian dengan isi tiap kotak, dan keluarannya jumlah seluruh pensil. Python mengikuti urutan baris dari atas ke bawah."},{"type":"text","heading":"Teks dan bilangan bulat","body":"Angka yang diketik ke input() masih berupa teks. Misalnya, \"2\" + \"3\" menghasilkan \"23\", sedangkan int(\"2\") + int(\"3\") menghasilkan 5. Untuk latihan ini, ketik 4500 untuk harga empat ribu lima ratus rupiah. Teks seperti Rp4.500 atau 4.500 tidak dapat dibaca langsung sebagai bilangan bulat oleh int()."},{"type":"text","heading":"Membaca penugasan","body":"Pada jumlah = jumlah + 1, Python menghitung sisi kanan memakai nilai lama, lalu menyimpan hasilnya dengan nama jumlah. Jika awalnya 4, nilai baru adalah 5. Gunakan nama yang menjelaskan isi dan satuannya, misalnya harga_rupiah."},{"type":"text","heading":"Menelusuri contoh","body":"Saat masukan 3, int(input()) menghasilkan 3. Karena isi_per_kotak bernilai 4, perkaliannya menghasilkan 12. print() kemudian menampilkan 12. Ulangi untuk masukan 0 dan periksa hasilnya."},{"type":"text","heading":"Latihan tambahan","body":"Hitung jumlah halaman yang masih perlu dibaca. Masukan pertama jumlah seluruh halaman, masukan kedua jumlah yang sudah dibaca. Coba 60 dan 25, lalu 40 dan 40. Hasilnya berturut-turut 35 dan 0."},{"type":"tip","body":"Pendamping: beri 5 menit untuk menebak keluaran. Jalankan sendiri contohnya di editor, lalu beri waktu murid membaca kode dan menjelaskan alurnya. Pertanyaan awal: Jika ada 3 kotak dan setiap kotak berisi 4 pensil, berapa angka yang tampil?"},{"type":"text","body":"Diskusi: Nilai apa yang disimpan di kotak? Mengapa input() dibungkus dengan int()?\nEksperimen: Ubah isi_per_kotak menjadi 5. Coba masukan 0. Jelaskan hasilnya."},{"type":"text","body":"Tantangan: Buat kalkulator kasir. Baca jumlah buku di baris pertama dan harga satu buku dalam rupiah di baris kedua. Cetak total harga sebagai bilangan bulat, tanpa tulisan tambahan. Kedua masukan berupa bilangan bulat nol atau lebih."},{"type":"tip","body":"Saat memberi umpan balik, lihat keluaran program, cara murid menguji, dan penjelasannya. Sebutkan satu hal yang sudah tepat dan satu percobaan yang bisa dilakukan berikutnya."}]}'::jsonb
from public.subjects where slug = 'pemrograman-smp'
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select 'd11478ff-f052-5a0a-889e-038b39860008', id, 'Percabangan if dan else', 'smp-8-python-status-stok', 8, 'D', 'Modul 2', 'dasar', 15, 'draft', '{"summary":"Memilih tindakan berdasarkan perbandingan dan mengecek nilai batas.","video_url":null,"review_status":"needs_teacher_review","editorial_notice":"Draf pemrograman Fase D, menunggu tinjauan guru.","objectives":["Memilih tindakan berdasarkan perbandingan dan mengecek nilai batas."],"source_refs":[{"title":"Percabangan if dan elif","url":"https://docs.python.org/3.12/tutorial/controlflow.html#if-statements"},{"title":"Operator pembanding","url":"https://docs.python.org/3.12/library/stdtypes.html#comparisons"}],"blocks":[{"type":"text","body":"if menjalankan bloknya saat kondisi benar. else menjalankan blok lain jika kondisi salah. Tanda titik dua membuka blok. Baris dalam blok menjorok empat spasi. Operator >= berarti lebih dari atau sama dengan, sedangkan < berarti kurang dari."},{"type":"text","heading":"Kondisi menghasilkan benar atau salah","body":"Perbandingan 9 >= 10 menghasilkan False, sedangkan 10 >= 10 menghasilkan True. Tanda = menyimpan nilai, sementara == membandingkan kesamaan. Pada if kondisi:, blok yang berindentasi di bawahnya dijalankan saat kondisi bernilai True."},{"type":"text","heading":"Urutan keputusan","body":"Dalam satu rangkaian if, elif, dan else, Python memilih cabang pertama yang syaratnya benar. Misalnya, stok 0 berarti “Habis”, stok 1 atau 2 berarti “Hampir habis”, dan stok 3 ke atas berarti “Cukup”. Periksa stok == 0 dahulu. Jika stok < 3 diperiksa lebih dahulu, stok 0 akan masuk ke cabang itu."},{"type":"text","heading":"Uji nilai di sekitar batas","body":"Untuk ambang minimal 10, jalankan program dengan 9, 10, dan 11. Keluaran dari contoh adalah “Belum tercapai”, “Tercapai”, dan “Tercapai”. Jika hasil pada 10 berbeda, periksa apakah kamu memakai > atau >=."},{"type":"text","heading":"Indentasi dan alur","body":"Gunakan empat spasi untuk baris dalam blok. Sejajarkan else dengan if. Baris yang sejajar setelah kedua blok akan berjalan sesudah keputusan diambil. Jika muncul IndentationError, baca nomor baris dan periksa juga baris sebelumnya."},{"type":"text","heading":"Latihan tambahan","body":"Klasifikasikan waktu pengembalian buku. Masukan negatif berarti lebih awal, nol berarti tepat waktu, dan positif berarti terlambat. Uji dengan -1, 0, dan 1, lalu jelaskan mengapa ketiganya perlu diuji."},{"type":"tip","body":"Pendamping: beri 5 menit untuk menebak keluaran. Jalankan sendiri contohnya di editor, lalu beri waktu murid membaca kode dan menjelaskan alurnya. Pertanyaan awal: Jika poin tepat 10, cabang mana yang dijalankan?"},{"type":"text","body":"Diskusi: Jelaskan mengapa 9 dan 10 menghasilkan pesan berbeda.\nEksperimen: Ubah target menjadi 15 dan coba masukan 14, 15, serta 16."},{"type":"text","body":"Tantangan: Baca satu bilangan bulat stok, bernilai nol atau lebih. Jika stok kurang dari 3, cetak “Pesan lagi”. Untuk stok 3 ke atas, cetak “Cukup”. Tulis pesannya tanpa tanda kutip."},{"type":"tip","body":"Saat memberi umpan balik, lihat keluaran program, cara murid menguji, dan penjelasannya. Sebutkan satu hal yang sudah tepat dan satu percobaan yang bisa dilakukan berikutnya."}]}'::jsonb
from public.subjects where slug = 'pemrograman-smp'
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select 'ce5a66fe-ce70-5509-87b4-6b2593367e79', id, 'Perulangan dan daftar', 'smp-8-python-total-penjualan', 8, 'D', 'Modul 3', 'dasar', 15, 'draft', '{"summary":"Memproses setiap elemen daftar dan menjumlahkannya dengan sebuah penghitung.","video_url":null,"review_status":"needs_teacher_review","editorial_notice":"Draf pemrograman Fase D, menunggu tinjauan guru.","objectives":["Memproses setiap elemen daftar dan menjumlahkannya dengan sebuah penghitung."],"source_refs":[{"title":"Daftar Python","url":"https://docs.python.org/3.12/tutorial/introduction.html#lists"},{"title":"Perulangan for","url":"https://docs.python.org/3.12/tutorial/controlflow.html#for-statements"},{"title":"Cara kerja str.split()","url":"https://docs.python.org/3.12/library/stdtypes.html#str.split"}],"blocks":[{"type":"text","body":"Daftar menyimpan beberapa nilai dalam satu variabel. split() memisahkan teks menurut spasi. for membaca elemen satu per satu. Mulai total dari 0 sebelum perulangan, lalu tambahkan nilai saat setiap elemen diproses."},{"type":"text","heading":"Daftar dan urutan","body":"Daftar [2, 4, 3] memiliki tiga elemen. Python menghitung indeks mulai dari 0, sehingga jarak[0] bernilai 2 dan jarak[2] bernilai 3. Daftar kosong ditulis []. Untuk menjumlahkan semua elemen, gunakan for untuk mengambil nilai satu per satu."},{"type":"text","heading":"Dari teks menjadi daftar","body":"input().split() pada masukan 2  5 3 menghasilkan [\"2\", \"5\", \"3\"]. Spasi ganda tetap memisahkan angka dengan baik. Setiap elemen masih teks. Ubah dengan int() sebelum menambahkannya ke total. Baris kosong menghasilkan daftar kosong."},{"type":"text","heading":"Total yang berubah setiap putaran","body":"Pada contoh, total berawal dari 0. Setelah membaca 2, total menjadi 2. Setelah membaca 4, total menjadi 6. Setelah membaca 3, total menjadi 9. Buat total sebelum for agar nilai dari putaran sebelumnya tetap tersedia."},{"type":"text","heading":"Satu keluaran atau banyak keluaran","body":"print(total) di dalam blok akan menampilkan hasil antara. Jika diminta satu hasil akhir, sejajarkan print(total) dengan for. Saat daftar kosong, isi blok for tidak berjalan dan hasil akhir tetap 0."},{"type":"text","heading":"Latihan tambahan","body":"Baca daftar skor, lalu hitung berapa skor bernilai minimal 70. Uji masukan 69 70 92 dan baris kosong. Hasilnya 2 dan 0. Untuk setiap skor yang memenuhi syarat, tambahkan 1 ke penghitung."},{"type":"tip","body":"Pendamping: beri 5 menit untuk menebak keluaran. Jalankan sendiri contohnya di editor, lalu beri waktu murid membaca kode dan menjelaskan alurnya. Pertanyaan awal: Berapa nilai total setelah angka 4 ditambahkan? Apa hasil akhirnya?"},{"type":"text","body":"Diskusi: Mengapa print(total) ditulis sejajar dengan for, di luar blok?\nEksperimen: Ubah daftar ke [2, 4, 3, 1], lalu coba daftar kosong []."},{"type":"text","body":"Tantangan: Baca satu baris berisi jumlah penjualan harian berupa bilangan bulat yang dipisahkan spasi. Gunakan for untuk menjumlahkan semuanya dan cetak total. Jika barisnya kosong, cetak 0."},{"type":"tip","body":"Saat memberi umpan balik, lihat keluaran program, cara murid menguji, dan penjelasannya. Sebutkan satu hal yang sudah tepat dan satu percobaan yang bisa dilakukan berikutnya."}]}'::jsonb
from public.subjects where slug = 'pemrograman-smp'
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select 'c2bb1ac6-c004-55ef-87ca-5b2c99c84f59', id, 'Fungsi dan nilai balik', 'smp-8-python-fungsi', 8, 'D', 'Modul 4', 'dasar', 15, 'draft', '{"summary":"Membuat fungsi dengan parameter dan memakai hasil yang dikembalikan.","video_url":null,"review_status":"needs_teacher_review","editorial_notice":"Draf pemrograman Fase D, menunggu tinjauan guru.","objectives":["Membuat fungsi dengan parameter dan memakai hasil yang dikembalikan."],"source_refs":[{"title":"Mendefinisikan fungsi dan return","url":"https://docs.python.org/3.12/tutorial/controlflow.html#defining-functions"},{"title":"Fungsi print()","url":"https://docs.python.org/3.12/library/functions.html#print"}],"blocks":[{"type":"text","body":"def memberi nama pada langkah yang bisa dipakai berulang kali. Parameter menerima nilai dari pemanggil. return mengembalikan hasil ke pemanggil. print() menampilkan sesuatu di konsol."},{"type":"text","heading":"Definisi, parameter, dan argumen","body":"Pada def luas(panjang, lebar):, panjang dan lebar adalah parameter. Pada luas(4, 3), angka 4 dan 3 adalah argumen. Saat dipanggil, fungsi memakai 4 sebagai panjang dan 3 sebagai lebar. Menulis definisi saja belum menjalankan isi fungsi."},{"type":"text","heading":"Nilai balik dan keluaran layar","body":"return panjang * lebar memberi nilai itu kepada pemanggil. Nilainya bisa disimpan atau dipakai pada perhitungan lain. print() menuliskan sesuatu ke konsol. Jika fungsi selesai tanpa return yang membawa nilai, pemanggil menerima None."},{"type":"text","heading":"Satu fungsi untuk satu pekerjaan","body":"Biarkan fungsi luas menerima ukuran dan mengembalikan hasil. Baca masukan dengan input() di luar fungsi, lalu panggil dan tampilkan hasilnya. Susunan ini memudahkan menguji luas(4, 3) dan luas(2, 5) tanpa mengetik ulang masukan."},{"type":"text","heading":"Uji panggilan yang berbeda","body":"Coba luas(4, 3), luas(2, 5), dan luas(0, 5). Hasilnya 12, 10, dan 0. Gunakan hasil yang diharapkan untuk memeriksa apakah kedua parameter benar-benar dipakai."},{"type":"text","heading":"Latihan tambahan","body":"Tulis fungsi keliling(panjang, lebar) yang mengembalikan 2 * (panjang + lebar). Simpan hasil keliling(4, 3) dan keliling(5, 5), lalu tampilkan keduanya. Hasil yang diharapkan adalah 14 dan 20."},{"type":"tip","body":"Pendamping: beri 5 menit untuk menebak keluaran. Jalankan sendiri contohnya di editor, lalu beri waktu murid membaca kode dan menjelaskan alurnya. Pertanyaan awal: Apa yang ditampilkan ketika luas dipanggil dengan 4 dan 3?"},{"type":"text","body":"Diskusi: Apa yang diterima luas_meja dari return? Baris mana yang menampilkannya?\nEksperimen: Panggil luas lagi untuk ukuran 2 dan 5, lalu tampilkan kedua hasilnya."},{"type":"text","body":"Tantangan: Buat fungsi biaya(jumlah, harga) yang mengembalikan hasil kali keduanya. Baca jumlah dan harga dari dua baris, panggil biaya, lalu tampilkan hasilnya sekali. Semua masukan bilangan bulat nol atau lebih."},{"type":"tip","body":"Saat memberi umpan balik, lihat keluaran program, cara murid menguji, dan penjelasannya. Sebutkan satu hal yang sudah tepat dan satu percobaan yang bisa dilakukan berikutnya."}]}'::jsonb
from public.subjects where slug = 'pemrograman-smp'
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select '81789f64-97ea-5d56-a9fd-1449207fc2c2', id, 'Proyek inventaris kelas', 'smp-8-python-proyek-inventaris', 8, 'D', 'Modul 5', 'sedang', 15, 'draft', '{"summary":"Memecah masalah menjadi input, perhitungan total, dan penghitungan stok rendah.","video_url":null,"review_status":"needs_teacher_review","editorial_notice":"Draf pemrograman Fase D, menunggu tinjauan guru.","objectives":["Memecah masalah menjadi input, perhitungan total, dan penghitungan stok rendah."],"source_refs":[{"title":"Pseudocode dan data sederhana dalam Informatika Fase D","url":"https://repositori.kemendikdasmen.go.id/33634/"},{"title":"Perulangan dan percabangan Python","url":"https://docs.python.org/3.12/tutorial/controlflow.html"},{"title":"Memahami pesan kesalahan","url":"https://docs.python.org/3.12/tutorial/errors.html#syntax-errors"}],"blocks":[{"type":"text","body":"Tulis langkah dalam pseudocode sebelum membuat program. BACA daftar stok. ATUR total dan rendah ke 0. UNTUK SETIAP stok, tambahkan ke total. JIKA stok di bawah 3, tambah rendah. Setelah perulangan, TAMPILKAN total dan rendah."},{"type":"text","heading":"Baca syarat proyek","body":"Satu baris berisi jumlah unit per barang. Program menghasilkan dua angka pada dua baris. Baris pertama menjumlahkan semua unit. Baris kedua menghitung berapa jenis barang yang stoknya kurang dari 3. Pisahkan arti kedua angka sebelum menulis kode."},{"type":"text","heading":"Susun langkah sebelum menulis Python","body":"Tulis pseudocode dengan indentasi. Baca daftar, mulai total dan rendah dari 0, lalu kunjungi setiap nilai. Di dalam perulangan, tambahkan nilainya ke total. Jika nilainya di bawah 3, tambahkan 1 ke rendah. Tampilkan kedua hasil setelah perulangan selesai."},{"type":"text","heading":"Telusuri nilai di kertas","body":"Untuk masukan 2 3 0 5, pasangan (total, rendah) berubah dari (0, 0) menjadi (2, 1), (5, 1), (5, 2), lalu (10, 2). Stok 3 ikut dijumlahkan tetapi belum termasuk stok rendah. Nilai 0 tidak menambah total, namun tetap dihitung sebagai satu jenis barang yang stoknya rendah."},{"type":"text","heading":"Rancang uji yang berbeda","body":"Coba daftar biasa 2 3 0 5, kasus tepat batas 3, semua stok rendah 0 1 2, dan baris kosong. Untuk kasus 3, hasilnya 3 lalu 0. Untuk 0 1 2, hasilnya 3 lalu 3. Jika ada lebih dari dua baris keluaran, periksa posisi print()."},{"type":"text","heading":"Pengembangan berikutnya","body":"Setelah versi dasar benar, coba pisahkan penghitungan stok rendah ke sebuah fungsi. Beri nama yang menjelaskan tugasnya. Ulangi kasus uji sebelumnya dan jelaskan bagaimana kamu tahu hasil fungsi sama dengan hasil versi pertama."},{"type":"tip","body":"Pendamping: beri 5 menit untuk menebak keluaran. Jalankan sendiri contohnya di editor, lalu beri waktu murid membaca kode dan menjelaskan alurnya. Pertanyaan awal: Berapa nilai yang memenuhi kondisi >= 7? Apakah 7 ikut dihitung?"},{"type":"text","body":"Diskusi: Bandingkan posisi if, penambahan penghitung, dan print. Mengapa tingkat indentasinya berbeda?\nEksperimen: Ganti kondisi agar hanya menghitung nilai di bawah 7, lalu uji daftar yang berisi tepat 7."},{"type":"text","body":"Tantangan: Baca satu baris berisi stok beberapa barang, dipisahkan spasi. Nilainya bilangan bulat nol atau lebih. Cetak jumlah semua stok di baris pertama. Di baris kedua, cetak banyak barang yang stoknya kurang dari 3. Untuk baris kosong, hasilnya 0 di kedua baris."},{"type":"tip","body":"Saat memberi umpan balik, lihat keluaran program, cara murid menguji, dan penjelasannya. Sebutkan satu hal yang sudah tepat dan satu percobaan yang bisa dilakukan berikutnya."}]}'::jsonb
from public.subjects where slug = 'pemrograman-smp'
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select '635bb762-cb4d-5bb7-b479-5eff8b4de36a', id, 'Input, variabel, dan hitung', 'smp-9-python-kasir-sederhana', 9, 'D', 'Modul 1', 'dasar', 15, 'draft', '{"summary":"Membaca bilangan dari pengguna dan menghitung hasil dengan variabel.","video_url":null,"review_status":"needs_teacher_review","editorial_notice":"Draf pemrograman Fase D, menunggu tinjauan guru.","objectives":["Membaca bilangan dari pengguna dan menghitung hasil dengan variabel."],"source_refs":[{"title":"Tipe bilangan dan operasi","url":"https://docs.python.org/3.12/tutorial/introduction.html#numbers"},{"title":"Fungsi input() dan int()","url":"https://docs.python.org/3.12/library/functions.html#input"}],"blocks":[{"type":"text","body":"input() membaca satu baris sebagai teks. Untuk menghitung bilangan bulat, ubah teks dengan int(). Simpan nilai dalam variabel dengan nama yang menjelaskan isinya. print() menampilkan hasil."},{"type":"text","heading":"Masukan, proses, dan keluaran","body":"Mulai dengan tiga pertanyaan. Data apa yang dibutuhkan, apa yang dihitung, dan apa yang perlu ditampilkan? Untuk menghitung jumlah pensil, masukan adalah jumlah kotak, prosesnya perkalian dengan isi tiap kotak, dan keluarannya jumlah seluruh pensil. Python mengikuti urutan baris dari atas ke bawah."},{"type":"text","heading":"Teks dan bilangan bulat","body":"Angka yang diketik ke input() masih berupa teks. Misalnya, \"2\" + \"3\" menghasilkan \"23\", sedangkan int(\"2\") + int(\"3\") menghasilkan 5. Untuk latihan ini, ketik 4500 untuk harga empat ribu lima ratus rupiah. Teks seperti Rp4.500 atau 4.500 tidak dapat dibaca langsung sebagai bilangan bulat oleh int()."},{"type":"text","heading":"Membaca penugasan","body":"Pada jumlah = jumlah + 1, Python menghitung sisi kanan memakai nilai lama, lalu menyimpan hasilnya dengan nama jumlah. Jika awalnya 4, nilai baru adalah 5. Gunakan nama yang menjelaskan isi dan satuannya, misalnya harga_rupiah."},{"type":"text","heading":"Menelusuri contoh","body":"Saat masukan 3, int(input()) menghasilkan 3. Karena isi_per_kotak bernilai 4, perkaliannya menghasilkan 12. print() kemudian menampilkan 12. Ulangi untuk masukan 0 dan periksa hasilnya."},{"type":"text","heading":"Latihan tambahan","body":"Hitung jumlah halaman yang masih perlu dibaca. Masukan pertama jumlah seluruh halaman, masukan kedua jumlah yang sudah dibaca. Coba 60 dan 25, lalu 40 dan 40. Hasilnya berturut-turut 35 dan 0."},{"type":"tip","body":"Pendamping: beri 5 menit untuk menebak keluaran. Jalankan sendiri contohnya di editor, lalu beri waktu murid membaca kode dan menjelaskan alurnya. Pertanyaan awal: Jika ada 3 kotak dan setiap kotak berisi 4 pensil, berapa angka yang tampil?"},{"type":"text","body":"Diskusi: Nilai apa yang disimpan di kotak? Mengapa input() dibungkus dengan int()?\nEksperimen: Ubah isi_per_kotak menjadi 5. Coba masukan 0. Jelaskan hasilnya."},{"type":"text","body":"Tantangan: Buat kalkulator kasir. Baca jumlah buku di baris pertama dan harga satu buku dalam rupiah di baris kedua. Cetak total harga sebagai bilangan bulat, tanpa tulisan tambahan. Kedua masukan berupa bilangan bulat nol atau lebih."},{"type":"tip","body":"Saat memberi umpan balik, lihat keluaran program, cara murid menguji, dan penjelasannya. Sebutkan satu hal yang sudah tepat dan satu percobaan yang bisa dilakukan berikutnya."}]}'::jsonb
from public.subjects where slug = 'pemrograman-smp'
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select '9302b88e-310f-5b6e-bd18-a0af08e0d49d', id, 'Percabangan if dan else', 'smp-9-python-status-stok', 9, 'D', 'Modul 2', 'dasar', 15, 'draft', '{"summary":"Memilih tindakan berdasarkan perbandingan dan mengecek nilai batas.","video_url":null,"review_status":"needs_teacher_review","editorial_notice":"Draf pemrograman Fase D, menunggu tinjauan guru.","objectives":["Memilih tindakan berdasarkan perbandingan dan mengecek nilai batas."],"source_refs":[{"title":"Percabangan if dan elif","url":"https://docs.python.org/3.12/tutorial/controlflow.html#if-statements"},{"title":"Operator pembanding","url":"https://docs.python.org/3.12/library/stdtypes.html#comparisons"}],"blocks":[{"type":"text","body":"if menjalankan bloknya saat kondisi benar. else menjalankan blok lain jika kondisi salah. Tanda titik dua membuka blok. Baris dalam blok menjorok empat spasi. Operator >= berarti lebih dari atau sama dengan, sedangkan < berarti kurang dari."},{"type":"text","heading":"Kondisi menghasilkan benar atau salah","body":"Perbandingan 9 >= 10 menghasilkan False, sedangkan 10 >= 10 menghasilkan True. Tanda = menyimpan nilai, sementara == membandingkan kesamaan. Pada if kondisi:, blok yang berindentasi di bawahnya dijalankan saat kondisi bernilai True."},{"type":"text","heading":"Urutan keputusan","body":"Dalam satu rangkaian if, elif, dan else, Python memilih cabang pertama yang syaratnya benar. Misalnya, stok 0 berarti “Habis”, stok 1 atau 2 berarti “Hampir habis”, dan stok 3 ke atas berarti “Cukup”. Periksa stok == 0 dahulu. Jika stok < 3 diperiksa lebih dahulu, stok 0 akan masuk ke cabang itu."},{"type":"text","heading":"Uji nilai di sekitar batas","body":"Untuk ambang minimal 10, jalankan program dengan 9, 10, dan 11. Keluaran dari contoh adalah “Belum tercapai”, “Tercapai”, dan “Tercapai”. Jika hasil pada 10 berbeda, periksa apakah kamu memakai > atau >=."},{"type":"text","heading":"Indentasi dan alur","body":"Gunakan empat spasi untuk baris dalam blok. Sejajarkan else dengan if. Baris yang sejajar setelah kedua blok akan berjalan sesudah keputusan diambil. Jika muncul IndentationError, baca nomor baris dan periksa juga baris sebelumnya."},{"type":"text","heading":"Latihan tambahan","body":"Klasifikasikan waktu pengembalian buku. Masukan negatif berarti lebih awal, nol berarti tepat waktu, dan positif berarti terlambat. Uji dengan -1, 0, dan 1, lalu jelaskan mengapa ketiganya perlu diuji."},{"type":"tip","body":"Pendamping: beri 5 menit untuk menebak keluaran. Jalankan sendiri contohnya di editor, lalu beri waktu murid membaca kode dan menjelaskan alurnya. Pertanyaan awal: Jika poin tepat 10, cabang mana yang dijalankan?"},{"type":"text","body":"Diskusi: Jelaskan mengapa 9 dan 10 menghasilkan pesan berbeda.\nEksperimen: Ubah target menjadi 15 dan coba masukan 14, 15, serta 16."},{"type":"text","body":"Tantangan: Baca satu bilangan bulat stok, bernilai nol atau lebih. Jika stok kurang dari 3, cetak “Pesan lagi”. Untuk stok 3 ke atas, cetak “Cukup”. Tulis pesannya tanpa tanda kutip."},{"type":"tip","body":"Saat memberi umpan balik, lihat keluaran program, cara murid menguji, dan penjelasannya. Sebutkan satu hal yang sudah tepat dan satu percobaan yang bisa dilakukan berikutnya."}]}'::jsonb
from public.subjects where slug = 'pemrograman-smp'
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select '4bf79f35-e67d-5f3e-af11-6446b1798793', id, 'Perulangan dan daftar', 'smp-9-python-total-penjualan', 9, 'D', 'Modul 3', 'dasar', 15, 'draft', '{"summary":"Memproses setiap elemen daftar dan menjumlahkannya dengan sebuah penghitung.","video_url":null,"review_status":"needs_teacher_review","editorial_notice":"Draf pemrograman Fase D, menunggu tinjauan guru.","objectives":["Memproses setiap elemen daftar dan menjumlahkannya dengan sebuah penghitung."],"source_refs":[{"title":"Daftar Python","url":"https://docs.python.org/3.12/tutorial/introduction.html#lists"},{"title":"Perulangan for","url":"https://docs.python.org/3.12/tutorial/controlflow.html#for-statements"},{"title":"Cara kerja str.split()","url":"https://docs.python.org/3.12/library/stdtypes.html#str.split"}],"blocks":[{"type":"text","body":"Daftar menyimpan beberapa nilai dalam satu variabel. split() memisahkan teks menurut spasi. for membaca elemen satu per satu. Mulai total dari 0 sebelum perulangan, lalu tambahkan nilai saat setiap elemen diproses."},{"type":"text","heading":"Daftar dan urutan","body":"Daftar [2, 4, 3] memiliki tiga elemen. Python menghitung indeks mulai dari 0, sehingga jarak[0] bernilai 2 dan jarak[2] bernilai 3. Daftar kosong ditulis []. Untuk menjumlahkan semua elemen, gunakan for untuk mengambil nilai satu per satu."},{"type":"text","heading":"Dari teks menjadi daftar","body":"input().split() pada masukan 2  5 3 menghasilkan [\"2\", \"5\", \"3\"]. Spasi ganda tetap memisahkan angka dengan baik. Setiap elemen masih teks. Ubah dengan int() sebelum menambahkannya ke total. Baris kosong menghasilkan daftar kosong."},{"type":"text","heading":"Total yang berubah setiap putaran","body":"Pada contoh, total berawal dari 0. Setelah membaca 2, total menjadi 2. Setelah membaca 4, total menjadi 6. Setelah membaca 3, total menjadi 9. Buat total sebelum for agar nilai dari putaran sebelumnya tetap tersedia."},{"type":"text","heading":"Satu keluaran atau banyak keluaran","body":"print(total) di dalam blok akan menampilkan hasil antara. Jika diminta satu hasil akhir, sejajarkan print(total) dengan for. Saat daftar kosong, isi blok for tidak berjalan dan hasil akhir tetap 0."},{"type":"text","heading":"Latihan tambahan","body":"Baca daftar skor, lalu hitung berapa skor bernilai minimal 70. Uji masukan 69 70 92 dan baris kosong. Hasilnya 2 dan 0. Untuk setiap skor yang memenuhi syarat, tambahkan 1 ke penghitung."},{"type":"tip","body":"Pendamping: beri 5 menit untuk menebak keluaran. Jalankan sendiri contohnya di editor, lalu beri waktu murid membaca kode dan menjelaskan alurnya. Pertanyaan awal: Berapa nilai total setelah angka 4 ditambahkan? Apa hasil akhirnya?"},{"type":"text","body":"Diskusi: Mengapa print(total) ditulis sejajar dengan for, di luar blok?\nEksperimen: Ubah daftar ke [2, 4, 3, 1], lalu coba daftar kosong []."},{"type":"text","body":"Tantangan: Baca satu baris berisi jumlah penjualan harian berupa bilangan bulat yang dipisahkan spasi. Gunakan for untuk menjumlahkan semuanya dan cetak total. Jika barisnya kosong, cetak 0."},{"type":"tip","body":"Saat memberi umpan balik, lihat keluaran program, cara murid menguji, dan penjelasannya. Sebutkan satu hal yang sudah tepat dan satu percobaan yang bisa dilakukan berikutnya."}]}'::jsonb
from public.subjects where slug = 'pemrograman-smp'
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select '512042be-f5d7-5034-9e3a-10ae8182b764', id, 'Fungsi dan nilai balik', 'smp-9-python-fungsi', 9, 'D', 'Modul 4', 'dasar', 15, 'draft', '{"summary":"Membuat fungsi dengan parameter dan memakai hasil yang dikembalikan.","video_url":null,"review_status":"needs_teacher_review","editorial_notice":"Draf pemrograman Fase D, menunggu tinjauan guru.","objectives":["Membuat fungsi dengan parameter dan memakai hasil yang dikembalikan."],"source_refs":[{"title":"Mendefinisikan fungsi dan return","url":"https://docs.python.org/3.12/tutorial/controlflow.html#defining-functions"},{"title":"Fungsi print()","url":"https://docs.python.org/3.12/library/functions.html#print"}],"blocks":[{"type":"text","body":"def memberi nama pada langkah yang bisa dipakai berulang kali. Parameter menerima nilai dari pemanggil. return mengembalikan hasil ke pemanggil. print() menampilkan sesuatu di konsol."},{"type":"text","heading":"Definisi, parameter, dan argumen","body":"Pada def luas(panjang, lebar):, panjang dan lebar adalah parameter. Pada luas(4, 3), angka 4 dan 3 adalah argumen. Saat dipanggil, fungsi memakai 4 sebagai panjang dan 3 sebagai lebar. Menulis definisi saja belum menjalankan isi fungsi."},{"type":"text","heading":"Nilai balik dan keluaran layar","body":"return panjang * lebar memberi nilai itu kepada pemanggil. Nilainya bisa disimpan atau dipakai pada perhitungan lain. print() menuliskan sesuatu ke konsol. Jika fungsi selesai tanpa return yang membawa nilai, pemanggil menerima None."},{"type":"text","heading":"Satu fungsi untuk satu pekerjaan","body":"Biarkan fungsi luas menerima ukuran dan mengembalikan hasil. Baca masukan dengan input() di luar fungsi, lalu panggil dan tampilkan hasilnya. Susunan ini memudahkan menguji luas(4, 3) dan luas(2, 5) tanpa mengetik ulang masukan."},{"type":"text","heading":"Uji panggilan yang berbeda","body":"Coba luas(4, 3), luas(2, 5), dan luas(0, 5). Hasilnya 12, 10, dan 0. Gunakan hasil yang diharapkan untuk memeriksa apakah kedua parameter benar-benar dipakai."},{"type":"text","heading":"Latihan tambahan","body":"Tulis fungsi keliling(panjang, lebar) yang mengembalikan 2 * (panjang + lebar). Simpan hasil keliling(4, 3) dan keliling(5, 5), lalu tampilkan keduanya. Hasil yang diharapkan adalah 14 dan 20."},{"type":"tip","body":"Pendamping: beri 5 menit untuk menebak keluaran. Jalankan sendiri contohnya di editor, lalu beri waktu murid membaca kode dan menjelaskan alurnya. Pertanyaan awal: Apa yang ditampilkan ketika luas dipanggil dengan 4 dan 3?"},{"type":"text","body":"Diskusi: Apa yang diterima luas_meja dari return? Baris mana yang menampilkannya?\nEksperimen: Panggil luas lagi untuk ukuran 2 dan 5, lalu tampilkan kedua hasilnya."},{"type":"text","body":"Tantangan: Buat fungsi biaya(jumlah, harga) yang mengembalikan hasil kali keduanya. Baca jumlah dan harga dari dua baris, panggil biaya, lalu tampilkan hasilnya sekali. Semua masukan bilangan bulat nol atau lebih."},{"type":"tip","body":"Saat memberi umpan balik, lihat keluaran program, cara murid menguji, dan penjelasannya. Sebutkan satu hal yang sudah tepat dan satu percobaan yang bisa dilakukan berikutnya."}]}'::jsonb
from public.subjects where slug = 'pemrograman-smp'
on conflict do nothing;
insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select '16e98181-e732-5fba-8bb2-6c0402d9b57d', id, 'Proyek inventaris kelas', 'smp-9-python-proyek-inventaris', 9, 'D', 'Modul 5', 'sedang', 15, 'draft', '{"summary":"Memecah masalah menjadi input, perhitungan total, dan penghitungan stok rendah.","video_url":null,"review_status":"needs_teacher_review","editorial_notice":"Draf pemrograman Fase D, menunggu tinjauan guru.","objectives":["Memecah masalah menjadi input, perhitungan total, dan penghitungan stok rendah."],"source_refs":[{"title":"Pseudocode dan data sederhana dalam Informatika Fase D","url":"https://repositori.kemendikdasmen.go.id/33634/"},{"title":"Perulangan dan percabangan Python","url":"https://docs.python.org/3.12/tutorial/controlflow.html"},{"title":"Memahami pesan kesalahan","url":"https://docs.python.org/3.12/tutorial/errors.html#syntax-errors"}],"blocks":[{"type":"text","body":"Tulis langkah dalam pseudocode sebelum membuat program. BACA daftar stok. ATUR total dan rendah ke 0. UNTUK SETIAP stok, tambahkan ke total. JIKA stok di bawah 3, tambah rendah. Setelah perulangan, TAMPILKAN total dan rendah."},{"type":"text","heading":"Baca syarat proyek","body":"Satu baris berisi jumlah unit per barang. Program menghasilkan dua angka pada dua baris. Baris pertama menjumlahkan semua unit. Baris kedua menghitung berapa jenis barang yang stoknya kurang dari 3. Pisahkan arti kedua angka sebelum menulis kode."},{"type":"text","heading":"Susun langkah sebelum menulis Python","body":"Tulis pseudocode dengan indentasi. Baca daftar, mulai total dan rendah dari 0, lalu kunjungi setiap nilai. Di dalam perulangan, tambahkan nilainya ke total. Jika nilainya di bawah 3, tambahkan 1 ke rendah. Tampilkan kedua hasil setelah perulangan selesai."},{"type":"text","heading":"Telusuri nilai di kertas","body":"Untuk masukan 2 3 0 5, pasangan (total, rendah) berubah dari (0, 0) menjadi (2, 1), (5, 1), (5, 2), lalu (10, 2). Stok 3 ikut dijumlahkan tetapi belum termasuk stok rendah. Nilai 0 tidak menambah total, namun tetap dihitung sebagai satu jenis barang yang stoknya rendah."},{"type":"text","heading":"Rancang uji yang berbeda","body":"Coba daftar biasa 2 3 0 5, kasus tepat batas 3, semua stok rendah 0 1 2, dan baris kosong. Untuk kasus 3, hasilnya 3 lalu 0. Untuk 0 1 2, hasilnya 3 lalu 3. Jika ada lebih dari dua baris keluaran, periksa posisi print()."},{"type":"text","heading":"Pengembangan berikutnya","body":"Setelah versi dasar benar, coba pisahkan penghitungan stok rendah ke sebuah fungsi. Beri nama yang menjelaskan tugasnya. Ulangi kasus uji sebelumnya dan jelaskan bagaimana kamu tahu hasil fungsi sama dengan hasil versi pertama."},{"type":"tip","body":"Pendamping: beri 5 menit untuk menebak keluaran. Jalankan sendiri contohnya di editor, lalu beri waktu murid membaca kode dan menjelaskan alurnya. Pertanyaan awal: Berapa nilai yang memenuhi kondisi >= 7? Apakah 7 ikut dihitung?"},{"type":"text","body":"Diskusi: Bandingkan posisi if, penambahan penghitung, dan print. Mengapa tingkat indentasinya berbeda?\nEksperimen: Ganti kondisi agar hanya menghitung nilai di bawah 7, lalu uji daftar yang berisi tepat 7."},{"type":"text","body":"Tantangan: Baca satu baris berisi stok beberapa barang, dipisahkan spasi. Nilainya bilangan bulat nol atau lebih. Cetak jumlah semua stok di baris pertama. Di baris kedua, cetak banyak barang yang stoknya kurang dari 3. Untuk baris kosong, hasilnya 0 di kedua baris."},{"type":"tip","body":"Saat memberi umpan balik, lihat keluaran program, cara murid menguji, dan penjelasannya. Sebutkan satu hal yang sudah tepat dan satu percobaan yang bisa dilakukan berikutnya."}]}'::jsonb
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
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '05312f5e-fb50-5f32-8bd2-1ea49b94228e', id, 'Jika pengguna mengetik 5, tipe hasil input() apa?', '["Bilangan bulat","Teks","Daftar","Boolean"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '1431a382-ca01-5b76-ab75-7d79d1b1e3a8' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'input() membaca teks. int() mengubah teks angka menjadi bilangan bulat.'
from public.questions where id = '05312f5e-fb50-5f32-8bd2-1ea49b94228e' and lesson_id = '1431a382-ca01-5b76-ab75-7d79d1b1e3a8' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '12100d9b-7c3b-5c03-bcd4-bd58d57f8e6a', id, 'Jika harga = 2000 dan jumlah = 3, apa hasil harga * jumlah?', '["2003","600","6000","200020002000"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '1431a382-ca01-5b76-ab75-7d79d1b1e3a8' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Perkalian dua bilangan bulat menghasilkan 6000.'
from public.questions where id = '12100d9b-7c3b-5c03-bcd4-bd58d57f8e6a' and lesson_id = '1431a382-ca01-5b76-ab75-7d79d1b1e3a8' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '8c0e8cf7-a194-5c98-ba2b-db491cb2f60d', id, 'Apa yang ditampilkan print(int("7") + 2)?', '["9","72","7","Kesalahan"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '1431a382-ca01-5b76-ab75-7d79d1b1e3a8' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'int("7") menghasilkan bilangan 7, lalu ditambah 2.'
from public.questions where id = '8c0e8cf7-a194-5c98-ba2b-db491cb2f60d' and lesson_id = '1431a382-ca01-5b76-ab75-7d79d1b1e3a8' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '915450dd-bea7-58ba-ad4a-66710f899823', id, 'Nama variabel mana paling jelas untuk menyimpan harga satu buku?', '["x","hasil_akhir","nomor","harga_satuan"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '1431a382-ca01-5b76-ab75-7d79d1b1e3a8' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'harga_satuan menjelaskan isi variabel.'
from public.questions where id = '915450dd-bea7-58ba-ad4a-66710f899823' and lesson_id = '1431a382-ca01-5b76-ab75-7d79d1b1e3a8' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '890a5067-10c9-58fb-839f-453c25a10a6c', id, 'Mengapa mencoba jumlah 0 saat menguji kasir?', '["Agar hasilnya selalu 1","Untuk memeriksa bahwa pembelian kosong totalnya 0","Untuk mengubah harga satuan","Agar input menjadi daftar"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '1431a382-ca01-5b76-ab75-7d79d1b1e3a8' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Nol adalah nilai yang sah dan total pembelian harus nol.'
from public.questions where id = '890a5067-10c9-58fb-839f-453c25a10a6c' and lesson_id = '1431a382-ca01-5b76-ab75-7d79d1b1e3a8' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '8fe2bdb2-b34a-5b62-af46-19b977836d85', id, 'Jika syaratnya stok < 3, apa hasil perbandingan saat stok = 3?', '["Benar","Tidak dapat dihitung","Salah","3"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'd11478ff-f052-5a0a-889e-038b39860008' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Nilai 3 sama dengan batas, sehingga tidak kurang dari 3.'
from public.questions where id = '8fe2bdb2-b34a-5b62-af46-19b977836d85' and lesson_id = 'd11478ff-f052-5a0a-889e-038b39860008' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '8ce0050e-e899-5ec4-9793-a450d3f7f0d7', id, 'Kapan blok else dijalankan?', '["Saat kondisi if salah","Setiap kali sebelum if","Saat kondisi if benar","Hanya saat input kosong"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'd11478ff-f052-5a0a-889e-038b39860008' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'else adalah tindakan alternatif ketika kondisi if salah.'
from public.questions where id = '8ce0050e-e899-5ec4-9793-a450d3f7f0d7' and lesson_id = 'd11478ff-f052-5a0a-889e-038b39860008' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '150c9995-a27e-5f5d-9e2f-3b86a23fbf2d', id, 'Apa arti stok >= 3?', '["Stok kurang dari 3","Stok berbeda dari 3","Stok tepat 3 saja","Stok minimal 3"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'd11478ff-f052-5a0a-889e-038b39860008' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'Operator >= mencakup nilai yang sama dengan batas maupun lebih besar.'
from public.questions where id = '150c9995-a27e-5f5d-9e2f-3b86a23fbf2d' and lesson_id = 'd11478ff-f052-5a0a-889e-038b39860008' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'd380eb60-3e11-531d-b4be-494f67ceb8f8', id, 'Bagaimana menulis baris yang ada di dalam blok if pada latihan ini?', '["Sejajar dengan if","Menjorok empat spasi","Dimulai dengan tanda pagar","Ditaruh sebelum if"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'd11478ff-f052-5a0a-889e-038b39860008' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Python memakai indentasi untuk menentukan baris mana yang termasuk blok.'
from public.questions where id = 'd380eb60-3e11-531d-b4be-494f67ceb8f8' and lesson_id = 'd11478ff-f052-5a0a-889e-038b39860008' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'be941cc1-4bbb-5c42-a737-cc06e98b9bfa', id, 'Masukan mana yang paling tepat untuk memeriksa pergantian cabang stok < 3?', '["0 dan 1","5 dan 6","2 dan 3","4 dan 5"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'd11478ff-f052-5a0a-889e-038b39860008' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Nilai 2 dan 3 berada langsung di kedua sisi pergantian cabang.'
from public.questions where id = 'be941cc1-4bbb-5c42-a737-cc06e98b9bfa' and lesson_id = 'd11478ff-f052-5a0a-889e-038b39860008' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '1eab49f5-c419-576f-bd0c-549bea3261c8', id, 'Berapa kali blok for berjalan untuk daftar [2, 4, 3]?', '["3","2","4","9"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'ce5a66fe-ce70-5509-87b4-6b2593367e79' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'Ada tiga elemen, jadi badan for berjalan tiga kali.'
from public.questions where id = '1eab49f5-c419-576f-bd0c-549bea3261c8' and lesson_id = 'ce5a66fe-ce70-5509-87b4-6b2593367e79' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '49f5827d-35e8-50d4-b589-d9c07dec7830', id, 'Apa hasil "2  5".split()?', '["[2, 5]","\"25\"","[\"2  5\"]","[\"2\", \"5\"]"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'ce5a66fe-ce70-5509-87b4-6b2593367e79' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'split() memisahkan teks pada rangkaian spasi dan menghasilkan daftar teks.'
from public.questions where id = '49f5827d-35e8-50d4-b589-d9c07dec7830' and lesson_id = 'ce5a66fe-ce70-5509-87b4-6b2593367e79' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'f9f15779-4348-5771-a0c0-77b939c67c3b', id, 'Untuk mencetak total satu kali setelah semua nilai dijumlah, di mana tempat print?', '["Di awal blok for","Di luar blok for setelah perulangan","Sebelum total dibuat","Pada baris if"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'ce5a66fe-ce70-5509-87b4-6b2593367e79' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Baris setelah for menunggu semua elemen selesai diproses.'
from public.questions where id = 'f9f15779-4348-5771-a0c0-77b939c67c3b' and lesson_id = 'ce5a66fe-ce70-5509-87b4-6b2593367e79' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '07dda46e-2f28-5a34-adf8-24b87636d02d', id, 'Apa hasil penjumlahan daftar kosong jika total dimulai dari 0?', '["1","Kesalahan","0","Elemen terakhir"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'ce5a66fe-ce70-5509-87b4-6b2593367e79' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Perulangan atas daftar kosong tidak mengubah nilai awal total.'
from public.questions where id = '07dda46e-2f28-5a34-adf8-24b87636d02d' and lesson_id = 'ce5a66fe-ce70-5509-87b4-6b2593367e79' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '9ada8f93-d19f-5017-bcf3-fdf3443cef13', id, 'Jika total saat ini 4 dan elemen berikutnya 6, berapa total sesudah total = total + elemen?', '["10","4","6","46"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'ce5a66fe-ce70-5509-87b4-6b2593367e79' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'Nilai baru dihitung dari 4 + 6 ketika elemen sudah berupa bilangan.'
from public.questions where id = '9ada8f93-d19f-5017-bcf3-fdf3443cef13' and lesson_id = 'ce5a66fe-ce70-5509-87b4-6b2593367e79' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '5003507b-3ab6-5bbb-8450-23c804ec4362', id, 'Apa yang dilakukan return pada fungsi biaya?', '["Mencetak nilai","Membaca input berikutnya","Mengulang fungsi","Mengirimkan hasil ke pemanggil"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'c2bb1ac6-c004-55ef-87ca-5b2c99c84f59' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'return mengembalikan nilai agar dapat disimpan atau dipakai oleh pemanggil.'
from public.questions where id = '5003507b-3ab6-5bbb-8450-23c804ec4362' and lesson_id = 'c2bb1ac6-c004-55ef-87ca-5b2c99c84f59' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '6714e4a0-6973-59ef-ba49-eb7f9ccb2874', id, 'Di def luas(panjang, lebar):, mana parameternya?', '["luas","panjang dan lebar","def","panjang saja"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'c2bb1ac6-c004-55ef-87ca-5b2c99c84f59' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Kedua nama dalam kurung menerima nilai saat fungsi dipanggil.'
from public.questions where id = '6714e4a0-6973-59ef-ba49-eb7f9ccb2874' and lesson_id = 'c2bb1ac6-c004-55ef-87ca-5b2c99c84f59' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'f873e83e-e686-5dd0-9ce1-e01f98acd789', id, 'Jika biaya(jumlah, harga) mengembalikan jumlah * harga, apa hasil biaya(2, 3500)?', '["7000","3502","3500","2"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'c2bb1ac6-c004-55ef-87ca-5b2c99c84f59' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'Nilai parameter saat pemanggilan adalah 2 dan 3500, sehingga produknya 7000.'
from public.questions where id = 'f873e83e-e686-5dd0-9ce1-e01f98acd789' and lesson_id = 'c2bb1ac6-c004-55ef-87ca-5b2c99c84f59' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'ef12e6d6-d169-5f6a-b3a0-5aa653e73556', id, 'Baris mana yang memanggil fungsi luas dan menyimpan hasilnya?', '["def luas(p, l):","return p * l","hasil = luas(4, 3)","print(\"luas\")"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'c2bb1ac6-c004-55ef-87ca-5b2c99c84f59' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Pemanggilan luas(4, 3) menghasilkan nilai yang dapat disimpan di hasil.'
from public.questions where id = 'ef12e6d6-d169-5f6a-b3a0-5aa653e73556' and lesson_id = 'c2bb1ac6-c004-55ef-87ca-5b2c99c84f59' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '435b24ba-f845-516c-8be8-d12fb766d92d', id, 'Jika fungsi hanya menjalankan print(5) tanpa return, apa nilai yang diterima pemanggil?', '["5","\"5\"","0","None"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = 'c2bb1ac6-c004-55ef-87ca-5b2c99c84f59' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'Tanpa return dengan nilai, hasil fungsi adalah None meski konsol menampilkan 5.'
from public.questions where id = '435b24ba-f845-516c-8be8-d12fb766d92d' and lesson_id = 'c2bb1ac6-c004-55ef-87ca-5b2c99c84f59' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '27b895b9-ce76-51ae-aa56-480325ede9f5', id, 'Untuk stok 2, 3, 0, 5, berapa barang yang stoknya kurang dari 3?', '["1","2","3","4"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '81789f64-97ea-5d56-a9fd-1449207fc2c2' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Stok 2 dan 0 kurang dari 3. Stok 3 tepat pada batas.'
from public.questions where id = '27b895b9-ce76-51ae-aa56-480325ede9f5' and lesson_id = '81789f64-97ea-5d56-a9fd-1449207fc2c2' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'ae586241-bdcb-5dda-9714-30a7a68a11b3', id, 'Variabel mana yang harus ditambah untuk setiap barang, berapa pun stoknya?', '["Penghitung stok rendah","Batas stok","Total stok","Nama barang"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '81789f64-97ea-5d56-a9fd-1449207fc2c2' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Total stok menjumlahkan seluruh nilai, termasuk saat stok sama dengan batas.'
from public.questions where id = 'ae586241-bdcb-5dda-9714-30a7a68a11b3' and lesson_id = '81789f64-97ea-5d56-a9fd-1449207fc2c2' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '85187cda-2a6a-5e11-a6ba-d78c105fd740', id, 'Masukan mana paling tepat untuk menguji daftar tanpa barang?', '["3 3","2","0 5","Baris kosong"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '81789f64-97ea-5d56-a9fd-1449207fc2c2' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'Baris kosong mewakili daftar tanpa elemen. Keduanya seharusnya menghasilkan 0.'
from public.questions where id = '85187cda-2a6a-5e11-a6ba-d78c105fd740' and lesson_id = '81789f64-97ea-5d56-a9fd-1449207fc2c2' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'b0ba99db-3317-5671-8525-e063ba157d13', id, 'Jika daftar hanya berisi 3 dan 8, apa yang dicetak di baris kedua?', '["0","2","8","11"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '81789f64-97ea-5d56-a9fd-1449207fc2c2' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'Baris kedua menghitung stok di bawah 3. Kedua nilai tidak memenuhi.'
from public.questions where id = 'b0ba99db-3317-5671-8525-e063ba157d13' and lesson_id = '81789f64-97ea-5d56-a9fd-1449207fc2c2' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'b89734da-b1b1-5d06-8c67-2942b24393c9', id, 'Apa refleksi yang membantu tutor mengerti prosesmu?', '["“Program selesai.”","“Untuk input 3 dan 2, hanya 2 yang dihitung karena syaratnya < 3.”","“Kodeku panjang.”","“Aku sudah membuka editor.”"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '81789f64-97ea-5d56-a9fd-1449207fc2c2' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Refleksi yang baik menghubungkan kondisi, masukan yang diuji, dan hasilnya.'
from public.questions where id = 'b89734da-b1b1-5d06-8c67-2942b24393c9' and lesson_id = '81789f64-97ea-5d56-a9fd-1449207fc2c2' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '57d141db-d48c-5978-966b-818038b37901', id, 'Jika pengguna mengetik 5, tipe hasil input() apa?', '["Bilangan bulat","Teks","Daftar","Boolean"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '635bb762-cb4d-5bb7-b479-5eff8b4de36a' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'input() membaca teks. int() mengubah teks angka menjadi bilangan bulat.'
from public.questions where id = '57d141db-d48c-5978-966b-818038b37901' and lesson_id = '635bb762-cb4d-5bb7-b479-5eff8b4de36a' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '820f8064-32af-5d09-8de9-0b9183fccd4f', id, 'Jika harga = 2000 dan jumlah = 3, apa hasil harga * jumlah?', '["2003","600","6000","200020002000"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '635bb762-cb4d-5bb7-b479-5eff8b4de36a' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Perkalian dua bilangan bulat menghasilkan 6000.'
from public.questions where id = '820f8064-32af-5d09-8de9-0b9183fccd4f' and lesson_id = '635bb762-cb4d-5bb7-b479-5eff8b4de36a' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '1245f287-e07e-5895-9a74-6dfc80b0a84b', id, 'Apa yang ditampilkan print(int("7") + 2)?', '["9","72","7","Kesalahan"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '635bb762-cb4d-5bb7-b479-5eff8b4de36a' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'int("7") menghasilkan bilangan 7, lalu ditambah 2.'
from public.questions where id = '1245f287-e07e-5895-9a74-6dfc80b0a84b' and lesson_id = '635bb762-cb4d-5bb7-b479-5eff8b4de36a' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '68e63884-65c4-5713-9336-2b5175ae0d3b', id, 'Nama variabel mana paling jelas untuk menyimpan harga satu buku?', '["x","hasil_akhir","nomor","harga_satuan"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '635bb762-cb4d-5bb7-b479-5eff8b4de36a' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'harga_satuan menjelaskan isi variabel.'
from public.questions where id = '68e63884-65c4-5713-9336-2b5175ae0d3b' and lesson_id = '635bb762-cb4d-5bb7-b479-5eff8b4de36a' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'c78908fd-73ab-534f-9cf2-b46e45c572ff', id, 'Mengapa mencoba jumlah 0 saat menguji kasir?', '["Agar hasilnya selalu 1","Untuk memeriksa bahwa pembelian kosong totalnya 0","Untuk mengubah harga satuan","Agar input menjadi daftar"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '635bb762-cb4d-5bb7-b479-5eff8b4de36a' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Nol adalah nilai yang sah dan total pembelian harus nol.'
from public.questions where id = 'c78908fd-73ab-534f-9cf2-b46e45c572ff' and lesson_id = '635bb762-cb4d-5bb7-b479-5eff8b4de36a' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '162e1e70-223c-598d-99ed-b3dd16132af1', id, 'Jika syaratnya stok < 3, apa hasil perbandingan saat stok = 3?', '["Benar","Tidak dapat dihitung","Salah","3"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '9302b88e-310f-5b6e-bd18-a0af08e0d49d' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Nilai 3 sama dengan batas, sehingga tidak kurang dari 3.'
from public.questions where id = '162e1e70-223c-598d-99ed-b3dd16132af1' and lesson_id = '9302b88e-310f-5b6e-bd18-a0af08e0d49d' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '13ed1a35-9c67-5eea-b68b-8a75e11b9746', id, 'Kapan blok else dijalankan?', '["Saat kondisi if salah","Setiap kali sebelum if","Saat kondisi if benar","Hanya saat input kosong"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '9302b88e-310f-5b6e-bd18-a0af08e0d49d' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'else adalah tindakan alternatif ketika kondisi if salah.'
from public.questions where id = '13ed1a35-9c67-5eea-b68b-8a75e11b9746' and lesson_id = '9302b88e-310f-5b6e-bd18-a0af08e0d49d' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'a2f03864-b049-5520-832d-39b2df38ce15', id, 'Apa arti stok >= 3?', '["Stok kurang dari 3","Stok berbeda dari 3","Stok tepat 3 saja","Stok minimal 3"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '9302b88e-310f-5b6e-bd18-a0af08e0d49d' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'Operator >= mencakup nilai yang sama dengan batas maupun lebih besar.'
from public.questions where id = 'a2f03864-b049-5520-832d-39b2df38ce15' and lesson_id = '9302b88e-310f-5b6e-bd18-a0af08e0d49d' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '83d27af3-0caf-5a37-b281-52500095b817', id, 'Bagaimana menulis baris yang ada di dalam blok if pada latihan ini?', '["Sejajar dengan if","Menjorok empat spasi","Dimulai dengan tanda pagar","Ditaruh sebelum if"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '9302b88e-310f-5b6e-bd18-a0af08e0d49d' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Python memakai indentasi untuk menentukan baris mana yang termasuk blok.'
from public.questions where id = '83d27af3-0caf-5a37-b281-52500095b817' and lesson_id = '9302b88e-310f-5b6e-bd18-a0af08e0d49d' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '3ac459ff-a396-5beb-8e61-97b41e8a135c', id, 'Masukan mana yang paling tepat untuk memeriksa pergantian cabang stok < 3?', '["0 dan 1","5 dan 6","2 dan 3","4 dan 5"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '9302b88e-310f-5b6e-bd18-a0af08e0d49d' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Nilai 2 dan 3 berada langsung di kedua sisi pergantian cabang.'
from public.questions where id = '3ac459ff-a396-5beb-8e61-97b41e8a135c' and lesson_id = '9302b88e-310f-5b6e-bd18-a0af08e0d49d' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '619d6be6-124e-5185-842a-50a9c46cf3b5', id, 'Berapa kali blok for berjalan untuk daftar [2, 4, 3]?', '["3","2","4","9"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '4bf79f35-e67d-5f3e-af11-6446b1798793' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'Ada tiga elemen, jadi badan for berjalan tiga kali.'
from public.questions where id = '619d6be6-124e-5185-842a-50a9c46cf3b5' and lesson_id = '4bf79f35-e67d-5f3e-af11-6446b1798793' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '3ea46052-68ec-531b-948b-ddd0c3ab5e9f', id, 'Apa hasil "2  5".split()?', '["[2, 5]","\"25\"","[\"2  5\"]","[\"2\", \"5\"]"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '4bf79f35-e67d-5f3e-af11-6446b1798793' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'split() memisahkan teks pada rangkaian spasi dan menghasilkan daftar teks.'
from public.questions where id = '3ea46052-68ec-531b-948b-ddd0c3ab5e9f' and lesson_id = '4bf79f35-e67d-5f3e-af11-6446b1798793' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '8ef18987-8710-59dc-a4b5-9b49b2e4705c', id, 'Untuk mencetak total satu kali setelah semua nilai dijumlah, di mana tempat print?', '["Di awal blok for","Di luar blok for setelah perulangan","Sebelum total dibuat","Pada baris if"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '4bf79f35-e67d-5f3e-af11-6446b1798793' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Baris setelah for menunggu semua elemen selesai diproses.'
from public.questions where id = '8ef18987-8710-59dc-a4b5-9b49b2e4705c' and lesson_id = '4bf79f35-e67d-5f3e-af11-6446b1798793' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '8be229bf-58aa-500b-b549-ce80cc3b0352', id, 'Apa hasil penjumlahan daftar kosong jika total dimulai dari 0?', '["1","Kesalahan","0","Elemen terakhir"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '4bf79f35-e67d-5f3e-af11-6446b1798793' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Perulangan atas daftar kosong tidak mengubah nilai awal total.'
from public.questions where id = '8be229bf-58aa-500b-b549-ce80cc3b0352' and lesson_id = '4bf79f35-e67d-5f3e-af11-6446b1798793' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '6e06125f-1e29-556f-b199-e6a95fa6999a', id, 'Jika total saat ini 4 dan elemen berikutnya 6, berapa total sesudah total = total + elemen?', '["10","4","6","46"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '4bf79f35-e67d-5f3e-af11-6446b1798793' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'Nilai baru dihitung dari 4 + 6 ketika elemen sudah berupa bilangan.'
from public.questions where id = '6e06125f-1e29-556f-b199-e6a95fa6999a' and lesson_id = '4bf79f35-e67d-5f3e-af11-6446b1798793' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '1f6250e2-3470-5fce-a23f-36c5dbe27792', id, 'Apa yang dilakukan return pada fungsi biaya?', '["Mencetak nilai","Membaca input berikutnya","Mengulang fungsi","Mengirimkan hasil ke pemanggil"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '512042be-f5d7-5034-9e3a-10ae8182b764' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'return mengembalikan nilai agar dapat disimpan atau dipakai oleh pemanggil.'
from public.questions where id = '1f6250e2-3470-5fce-a23f-36c5dbe27792' and lesson_id = '512042be-f5d7-5034-9e3a-10ae8182b764' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '661bf9ac-0c4c-532c-a520-1d570eb12a97', id, 'Di def luas(panjang, lebar):, mana parameternya?', '["luas","panjang dan lebar","def","panjang saja"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '512042be-f5d7-5034-9e3a-10ae8182b764' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Kedua nama dalam kurung menerima nilai saat fungsi dipanggil.'
from public.questions where id = '661bf9ac-0c4c-532c-a520-1d570eb12a97' and lesson_id = '512042be-f5d7-5034-9e3a-10ae8182b764' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'e06b350c-f95e-5040-9c90-23996af2d406', id, 'Jika biaya(jumlah, harga) mengembalikan jumlah * harga, apa hasil biaya(2, 3500)?', '["7000","3502","3500","2"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '512042be-f5d7-5034-9e3a-10ae8182b764' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'Nilai parameter saat pemanggilan adalah 2 dan 3500, sehingga produknya 7000.'
from public.questions where id = 'e06b350c-f95e-5040-9c90-23996af2d406' and lesson_id = '512042be-f5d7-5034-9e3a-10ae8182b764' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '549c91ca-a521-506f-b232-cdd8b360a371', id, 'Baris mana yang memanggil fungsi luas dan menyimpan hasilnya?', '["def luas(p, l):","return p * l","hasil = luas(4, 3)","print(\"luas\")"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '512042be-f5d7-5034-9e3a-10ae8182b764' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Pemanggilan luas(4, 3) menghasilkan nilai yang dapat disimpan di hasil.'
from public.questions where id = '549c91ca-a521-506f-b232-cdd8b360a371' and lesson_id = '512042be-f5d7-5034-9e3a-10ae8182b764' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '2fbe169f-4ad9-5a65-a9d0-5e8c668aed67', id, 'Jika fungsi hanya menjalankan print(5) tanpa return, apa nilai yang diterima pemanggil?', '["5","\"5\"","0","None"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '512042be-f5d7-5034-9e3a-10ae8182b764' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'Tanpa return dengan nilai, hasil fungsi adalah None meski konsol menampilkan 5.'
from public.questions where id = '2fbe169f-4ad9-5a65-a9d0-5e8c668aed67' and lesson_id = '512042be-f5d7-5034-9e3a-10ae8182b764' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '0d5a25f7-8114-5c3c-91bc-613d0db1bc41', id, 'Untuk stok 2, 3, 0, 5, berapa barang yang stoknya kurang dari 3?', '["1","2","3","4"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '16e98181-e732-5fba-8bb2-6c0402d9b57d' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Stok 2 dan 0 kurang dari 3. Stok 3 tepat pada batas.'
from public.questions where id = '0d5a25f7-8114-5c3c-91bc-613d0db1bc41' and lesson_id = '16e98181-e732-5fba-8bb2-6c0402d9b57d' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select 'b2260cee-b75d-558c-9434-9daf25488b02', id, 'Variabel mana yang harus ditambah untuk setiap barang, berapa pun stoknya?', '["Penghitung stok rendah","Batas stok","Total stok","Nama barang"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '16e98181-e732-5fba-8bb2-6c0402d9b57d' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 2, 'Total stok menjumlahkan seluruh nilai, termasuk saat stok sama dengan batas.'
from public.questions where id = 'b2260cee-b75d-558c-9434-9daf25488b02' and lesson_id = '16e98181-e732-5fba-8bb2-6c0402d9b57d' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '491fb731-6125-5680-a4d6-ce47ede1a770', id, 'Masukan mana paling tepat untuk menguji daftar tanpa barang?', '["3 3","2","0 5","Baris kosong"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '16e98181-e732-5fba-8bb2-6c0402d9b57d' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 3, 'Baris kosong mewakili daftar tanpa elemen. Keduanya seharusnya menghasilkan 0.'
from public.questions where id = '491fb731-6125-5680-a4d6-ce47ede1a770' and lesson_id = '16e98181-e732-5fba-8bb2-6c0402d9b57d' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '48a484c6-709e-5716-bf9f-08265ea87b71', id, 'Jika daftar hanya berisi 3 dan 8, apa yang dicetak di baris kedua?', '["0","2","8","11"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '16e98181-e732-5fba-8bb2-6c0402d9b57d' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 0, 'Baris kedua menghitung stok di bawah 3. Kedua nilai tidak memenuhi.'
from public.questions where id = '48a484c6-709e-5716-bf9f-08265ea87b71' and lesson_id = '16e98181-e732-5fba-8bb2-6c0402d9b57d' and status = 'draft'
on conflict do nothing;
insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select '1a898bc3-1788-5ba3-85a5-f14df7902780', id, 'Apa refleksi yang membantu tutor mengerti prosesmu?', '["“Program selesai.”","“Untuk input 3 dan 2, hanya 2 yang dihitung karena syaratnya < 3.”","“Kodeku panjang.”","“Aku sudah membuka editor.”"]'::jsonb, 'dasar', 'draft'
from public.lessons where id = '16e98181-e732-5fba-8bb2-6c0402d9b57d' and status = 'draft'
on conflict do nothing;
insert into private.question_keys (question_id, correct_option, explanation)
select id, 1, 'Refleksi yang baik menghubungkan kondisi, masukan yang diuji, dan hasilnya.'
from public.questions where id = '1a898bc3-1788-5ba3-85a5-f14df7902780' and lesson_id = '16e98181-e732-5fba-8bb2-6c0402d9b57d' and status = 'draft'
on conflict do nothing;
commit;
