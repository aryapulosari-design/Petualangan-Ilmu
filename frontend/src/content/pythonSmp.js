export const findPythonModule = (slug) =>
  pythonModules.find((module) => module.slug === slug?.replace(/^smp-[89]-/, ''))

export const pythonModules = [
  {
    slug: 'python-kasir-sederhana',
    blocks: [
      {
        type: 'text',
        heading: 'Masukan, proses, dan keluaran',
        body: 'Mulai dengan tiga pertanyaan. Data apa yang dibutuhkan, apa yang dihitung, dan apa yang perlu ditampilkan? Untuk menghitung jumlah pensil, masukan adalah jumlah kotak, prosesnya perkalian dengan isi tiap kotak, dan keluarannya jumlah seluruh pensil. Python mengikuti urutan baris dari atas ke bawah.',
      },
      {
        type: 'text',
        heading: 'Teks dan bilangan bulat',
        body: 'Angka yang diketik ke input() masih berupa teks. Misalnya, "2" + "3" menghasilkan "23", sedangkan int("2") + int("3") menghasilkan 5. Untuk latihan ini, ketik 4500 untuk harga empat ribu lima ratus rupiah. Teks seperti Rp4.500 atau 4.500 tidak dapat dibaca langsung sebagai bilangan bulat oleh int().',
      },
      {
        type: 'text',
        heading: 'Membaca penugasan',
        body: 'Pada jumlah = jumlah + 1, Python menghitung sisi kanan memakai nilai lama, lalu menyimpan hasilnya dengan nama jumlah. Jika awalnya 4, nilai baru adalah 5. Gunakan nama yang menjelaskan isi dan satuannya, misalnya harga_rupiah.',
      },
      {
        type: 'text',
        heading: 'Menelusuri contoh',
        body: 'Saat masukan 3, int(input()) menghasilkan 3. Karena isi_per_kotak bernilai 4, perkaliannya menghasilkan 12. print() kemudian menampilkan 12. Ulangi untuk masukan 0 dan periksa hasilnya.',
      },
      {
        type: 'text',
        heading: 'Latihan tambahan',
        body: 'Hitung jumlah halaman yang masih perlu dibaca. Masukan pertama jumlah seluruh halaman, masukan kedua jumlah yang sudah dibaca. Coba 60 dan 25, lalu 40 dan 40. Hasilnya berturut-turut 35 dan 0.',
      },
    ],
    sources: [
      {
        title: 'Tipe bilangan dan operasi',
        url: 'https://docs.python.org/3.12/tutorial/introduction.html#numbers',
      },
      {
        title: 'Fungsi input() dan int()',
        url: 'https://docs.python.org/3.12/library/functions.html#input',
      },
    ],
    title: 'Input, variabel, dan hitung',
    goal: 'Membaca bilangan dari pengguna dan menghitung hasil dengan variabel.',
    explanation:
      'input() membaca satu baris sebagai teks. Untuk menghitung bilangan bulat, ubah teks dengan int(). Simpan nilai dalam variabel dengan nama yang menjelaskan isinya. print() menampilkan hasil.',
    example:
      'kotak = int(input())\nisi_per_kotak = 4\njumlah_pensil = kotak * isi_per_kotak\nprint(jumlah_pensil)',
    exampleInput: '3',
    exampleOutput: '12',
    predict: 'Jika ada 3 kotak dan setiap kotak berisi 4 pensil, berapa angka yang tampil?',
    investigate: 'Nilai apa yang disimpan di kotak? Mengapa input() dibungkus dengan int()?',
    modify: 'Ubah isi_per_kotak menjadi 5. Coba masukan 0. Jelaskan hasilnya.',
    challenge:
      'Buat kalkulator kasir. Baca jumlah buku di baris pertama dan harga satu buku dalam rupiah di baris kedua. Cetak total harga sebagai bilangan bulat, tanpa tulisan tambahan. Kedua masukan berupa bilangan bulat nol atau lebih.',
    starter:
      'jumlah = int(input())\nharga = int(input())\n# Hitung total dan tampilkan dengan print().',
    cases: [
      { input: '3\n4500', output: '13500' },
      { input: '0\n4500', output: '0' },
      { input: '1\n2500', output: '2500' },
    ],
  },
  {
    slug: 'python-status-stok',
    blocks: [
      {
        type: 'text',
        heading: 'Kondisi menghasilkan benar atau salah',
        body: 'Perbandingan 9 >= 10 menghasilkan False, sedangkan 10 >= 10 menghasilkan True. Tanda = menyimpan nilai, sementara == membandingkan kesamaan. Pada if kondisi:, blok yang berindentasi di bawahnya dijalankan saat kondisi bernilai True.',
      },
      {
        type: 'text',
        heading: 'Urutan keputusan',
        body: 'Dalam satu rangkaian if, elif, dan else, Python memilih cabang pertama yang syaratnya benar. Misalnya, stok 0 berarti “Habis”, stok 1 atau 2 berarti “Hampir habis”, dan stok 3 ke atas berarti “Cukup”. Periksa stok == 0 dahulu. Jika stok < 3 diperiksa lebih dahulu, stok 0 akan masuk ke cabang itu.',
      },
      {
        type: 'text',
        heading: 'Uji nilai di sekitar batas',
        body: 'Untuk ambang minimal 10, jalankan program dengan 9, 10, dan 11. Keluaran dari contoh adalah “Belum tercapai”, “Tercapai”, dan “Tercapai”. Jika hasil pada 10 berbeda, periksa apakah kamu memakai > atau >=.',
      },
      {
        type: 'text',
        heading: 'Indentasi dan alur',
        body: 'Gunakan empat spasi untuk baris dalam blok. Sejajarkan else dengan if. Baris yang sejajar setelah kedua blok akan berjalan sesudah keputusan diambil. Jika muncul IndentationError, baca nomor baris dan periksa juga baris sebelumnya.',
      },
      {
        type: 'text',
        heading: 'Latihan tambahan',
        body: 'Klasifikasikan waktu pengembalian buku. Masukan negatif berarti lebih awal, nol berarti tepat waktu, dan positif berarti terlambat. Uji dengan -1, 0, dan 1, lalu jelaskan mengapa ketiganya perlu diuji.',
      },
    ],
    sources: [
      {
        title: 'Percabangan if dan elif',
        url: 'https://docs.python.org/3.12/tutorial/controlflow.html#if-statements',
      },
      {
        title: 'Operator pembanding',
        url: 'https://docs.python.org/3.12/library/stdtypes.html#comparisons',
      },
    ],
    title: 'Percabangan if dan else',
    goal: 'Memilih tindakan berdasarkan perbandingan dan mengecek nilai batas.',
    explanation:
      'if menjalankan bloknya saat kondisi benar. else menjalankan blok lain jika kondisi salah. Tanda titik dua membuka blok. Baris dalam blok menjorok empat spasi. Operator >= berarti lebih dari atau sama dengan, sedangkan < berarti kurang dari.',
    example:
      'poin = int(input())\nif poin >= 10:\n    print("Tercapai")\nelse:\n    print("Belum tercapai")',
    exampleInput: '10',
    exampleOutput: 'Tercapai',
    predict: 'Jika poin tepat 10, cabang mana yang dijalankan?',
    investigate: 'Jelaskan mengapa 9 dan 10 menghasilkan pesan berbeda.',
    modify: 'Ubah target menjadi 15 dan coba masukan 14, 15, serta 16.',
    challenge:
      'Baca satu bilangan bulat stok, bernilai nol atau lebih. Jika stok kurang dari 3, cetak “Pesan lagi”. Untuk stok 3 ke atas, cetak “Cukup”. Tulis pesannya tanpa tanda kutip.',
    starter: 'stok = int(input())\n# Periksa stok dengan if dan else.',
    cases: [
      { input: '2', output: 'Pesan lagi' },
      { input: '3', output: 'Cukup' },
      { input: '0', output: 'Pesan lagi' },
    ],
  },
  {
    slug: 'python-total-penjualan',
    blocks: [
      {
        type: 'text',
        heading: 'Daftar dan urutan',
        body: 'Daftar [2, 4, 3] memiliki tiga elemen. Python menghitung indeks mulai dari 0, sehingga jarak[0] bernilai 2 dan jarak[2] bernilai 3. Daftar kosong ditulis []. Untuk menjumlahkan semua elemen, gunakan for untuk mengambil nilai satu per satu.',
      },
      {
        type: 'text',
        heading: 'Dari teks menjadi daftar',
        body: 'input().split() pada masukan 2  5 3 menghasilkan ["2", "5", "3"]. Spasi ganda tetap memisahkan angka dengan baik. Setiap elemen masih teks. Ubah dengan int() sebelum menambahkannya ke total. Baris kosong menghasilkan daftar kosong.',
      },
      {
        type: 'text',
        heading: 'Total yang berubah setiap putaran',
        body: 'Pada contoh, total berawal dari 0. Setelah membaca 2, total menjadi 2. Setelah membaca 4, total menjadi 6. Setelah membaca 3, total menjadi 9. Buat total sebelum for agar nilai dari putaran sebelumnya tetap tersedia.',
      },
      {
        type: 'text',
        heading: 'Satu keluaran atau banyak keluaran',
        body: 'print(total) di dalam blok akan menampilkan hasil antara. Jika diminta satu hasil akhir, sejajarkan print(total) dengan for. Saat daftar kosong, isi blok for tidak berjalan dan hasil akhir tetap 0.',
      },
      {
        type: 'text',
        heading: 'Latihan tambahan',
        body: 'Baca daftar skor, lalu hitung berapa skor bernilai minimal 70. Uji masukan 69 70 92 dan baris kosong. Hasilnya 2 dan 0. Untuk setiap skor yang memenuhi syarat, tambahkan 1 ke penghitung.',
      },
    ],
    sources: [
      {
        title: 'Daftar Python',
        url: 'https://docs.python.org/3.12/tutorial/introduction.html#lists',
      },
      {
        title: 'Perulangan for',
        url: 'https://docs.python.org/3.12/tutorial/controlflow.html#for-statements',
      },
      {
        title: 'Cara kerja str.split()',
        url: 'https://docs.python.org/3.12/library/stdtypes.html#str.split',
      },
    ],
    title: 'Perulangan dan daftar',
    goal: 'Memproses setiap elemen daftar dan menjumlahkannya dengan sebuah penghitung.',
    explanation:
      'Daftar menyimpan beberapa nilai dalam satu variabel. split() memisahkan teks menurut spasi. for membaca elemen satu per satu. Mulai total dari 0 sebelum perulangan, lalu tambahkan nilai saat setiap elemen diproses.',
    example: 'jarak = [2, 4, 3]\ntotal = 0\nfor km in jarak:\n    total = total + km\nprint(total)',
    exampleInput: '',
    exampleOutput: '9',
    predict: 'Berapa nilai total setelah angka 4 ditambahkan? Apa hasil akhirnya?',
    investigate: 'Mengapa print(total) ditulis sejajar dengan for, di luar blok?',
    modify: 'Ubah daftar ke [2, 4, 3, 1], lalu coba daftar kosong [].',
    challenge:
      'Baca satu baris berisi jumlah penjualan harian berupa bilangan bulat yang dipisahkan spasi. Gunakan for untuk menjumlahkan semuanya dan cetak total. Jika barisnya kosong, cetak 0.',
    starter:
      'penjualan = input().split()\ntotal = 0\n# Pakai for dan ubah setiap teks menjadi bilangan dengan int().\nprint(total)',
    cases: [
      { input: '2 5 3', output: '10' },
      { input: '0 0 7', output: '7' },
      { input: '', output: '0' },
    ],
  },
  {
    slug: 'python-fungsi',
    blocks: [
      {
        type: 'text',
        heading: 'Definisi, parameter, dan argumen',
        body: 'Pada def luas(panjang, lebar):, panjang dan lebar adalah parameter. Pada luas(4, 3), angka 4 dan 3 adalah argumen. Saat dipanggil, fungsi memakai 4 sebagai panjang dan 3 sebagai lebar. Menulis definisi saja belum menjalankan isi fungsi.',
      },
      {
        type: 'text',
        heading: 'Nilai balik dan keluaran layar',
        body: 'return panjang * lebar memberi nilai itu kepada pemanggil. Nilainya bisa disimpan atau dipakai pada perhitungan lain. print() menuliskan sesuatu ke konsol. Jika fungsi selesai tanpa return yang membawa nilai, pemanggil menerima None.',
      },
      {
        type: 'text',
        heading: 'Satu fungsi untuk satu pekerjaan',
        body: 'Biarkan fungsi luas menerima ukuran dan mengembalikan hasil. Baca masukan dengan input() di luar fungsi, lalu panggil dan tampilkan hasilnya. Susunan ini memudahkan menguji luas(4, 3) dan luas(2, 5) tanpa mengetik ulang masukan.',
      },
      {
        type: 'text',
        heading: 'Uji panggilan yang berbeda',
        body: 'Coba luas(4, 3), luas(2, 5), dan luas(0, 5). Hasilnya 12, 10, dan 0. Gunakan hasil yang diharapkan untuk memeriksa apakah kedua parameter benar-benar dipakai.',
      },
      {
        type: 'text',
        heading: 'Latihan tambahan',
        body: 'Tulis fungsi keliling(panjang, lebar) yang mengembalikan 2 * (panjang + lebar). Simpan hasil keliling(4, 3) dan keliling(5, 5), lalu tampilkan keduanya. Hasil yang diharapkan adalah 14 dan 20.',
      },
    ],
    sources: [
      {
        title: 'Mendefinisikan fungsi dan return',
        url: 'https://docs.python.org/3.12/tutorial/controlflow.html#defining-functions',
      },
      { title: 'Fungsi print()', url: 'https://docs.python.org/3.12/library/functions.html#print' },
    ],
    title: 'Fungsi dan nilai balik',
    goal: 'Membuat fungsi dengan parameter dan memakai hasil yang dikembalikan.',
    explanation:
      'def memberi nama pada langkah yang bisa dipakai berulang kali. Parameter menerima nilai dari pemanggil. return mengembalikan hasil ke pemanggil. print() menampilkan sesuatu di konsol.',
    example:
      'def luas(panjang, lebar):\n    return panjang * lebar\n\nluas_meja = luas(4, 3)\nprint(luas_meja)',
    exampleInput: '',
    exampleOutput: '12',
    predict: 'Apa yang ditampilkan ketika luas dipanggil dengan 4 dan 3?',
    investigate: 'Apa yang diterima luas_meja dari return? Baris mana yang menampilkannya?',
    modify: 'Panggil luas lagi untuk ukuran 2 dan 5, lalu tampilkan kedua hasilnya.',
    challenge:
      'Buat fungsi biaya(jumlah, harga) yang mengembalikan hasil kali keduanya. Baca jumlah dan harga dari dua baris, panggil biaya, lalu tampilkan hasilnya sekali. Semua masukan bilangan bulat nol atau lebih.',
    starter:
      'def biaya(jumlah, harga):\n    # Ganti pass dengan return yang sesuai.\n    pass\n\njumlah = int(input())\nharga = int(input())\n# Panggil biaya dan tampilkan hasilnya.',
    cases: [
      { input: '4\n1200', output: '4800' },
      { input: '0\n1500', output: '0' },
      { input: '2\n0', output: '0' },
    ],
  },
  {
    slug: 'python-proyek-inventaris',
    blocks: [
      {
        type: 'text',
        heading: 'Baca syarat proyek',
        body: 'Satu baris berisi jumlah unit per barang. Program menghasilkan dua angka pada dua baris. Baris pertama menjumlahkan semua unit. Baris kedua menghitung berapa jenis barang yang stoknya kurang dari 3. Pisahkan arti kedua angka sebelum menulis kode.',
      },
      {
        type: 'text',
        heading: 'Susun langkah sebelum menulis Python',
        body: 'Tulis pseudocode dengan indentasi. Baca daftar, mulai total dan rendah dari 0, lalu kunjungi setiap nilai. Di dalam perulangan, tambahkan nilainya ke total. Jika nilainya di bawah 3, tambahkan 1 ke rendah. Tampilkan kedua hasil setelah perulangan selesai.',
      },
      {
        type: 'text',
        heading: 'Telusuri nilai di kertas',
        body: 'Untuk masukan 2 3 0 5, pasangan (total, rendah) berubah dari (0, 0) menjadi (2, 1), (5, 1), (5, 2), lalu (10, 2). Stok 3 ikut dijumlahkan tetapi belum termasuk stok rendah. Nilai 0 tidak menambah total, namun tetap dihitung sebagai satu jenis barang yang stoknya rendah.',
      },
      {
        type: 'text',
        heading: 'Rancang uji yang berbeda',
        body: 'Coba daftar biasa 2 3 0 5, kasus tepat batas 3, semua stok rendah 0 1 2, dan baris kosong. Untuk kasus 3, hasilnya 3 lalu 0. Untuk 0 1 2, hasilnya 3 lalu 3. Jika ada lebih dari dua baris keluaran, periksa posisi print().',
      },
      {
        type: 'text',
        heading: 'Pengembangan berikutnya',
        body: 'Setelah versi dasar benar, coba pisahkan penghitungan stok rendah ke sebuah fungsi. Beri nama yang menjelaskan tugasnya. Ulangi kasus uji sebelumnya dan jelaskan bagaimana kamu tahu hasil fungsi sama dengan hasil versi pertama.',
      },
    ],
    sources: [
      {
        title: 'Pseudocode dan data sederhana dalam Informatika Fase D',
        url: 'https://repositori.kemendikdasmen.go.id/33634/',
      },
      {
        title: 'Perulangan dan percabangan Python',
        url: 'https://docs.python.org/3.12/tutorial/controlflow.html',
      },
      {
        title: 'Memahami pesan kesalahan',
        url: 'https://docs.python.org/3.12/tutorial/errors.html#syntax-errors',
      },
    ],
    title: 'Proyek inventaris kelas',
    goal: 'Memecah masalah menjadi input, perhitungan total, dan penghitungan stok rendah.',
    explanation:
      'Tulis langkah dalam pseudocode sebelum membuat program. BACA daftar stok. ATUR total dan rendah ke 0. UNTUK SETIAP stok, tambahkan ke total. JIKA stok di bawah 3, tambah rendah. Setelah perulangan, TAMPILKAN total dan rendah.',
    example:
      'nilai = [8, 5, 7]\nlewat = 0\nfor angka in nilai:\n    if angka >= 7:\n        lewat = lewat + 1\nprint(lewat)',
    exampleInput: '',
    exampleOutput: '2',
    predict: 'Berapa nilai yang memenuhi kondisi >= 7? Apakah 7 ikut dihitung?',
    investigate:
      'Bandingkan posisi if, penambahan penghitung, dan print. Mengapa tingkat indentasinya berbeda?',
    modify:
      'Ganti kondisi agar hanya menghitung nilai di bawah 7, lalu uji daftar yang berisi tepat 7.',
    challenge:
      'Baca satu baris berisi stok beberapa barang, dipisahkan spasi. Nilainya bilangan bulat nol atau lebih. Cetak jumlah semua stok di baris pertama. Di baris kedua, cetak banyak barang yang stoknya kurang dari 3. Untuk baris kosong, hasilnya 0 di kedua baris.',
    starter:
      'stok = input().split()\ntotal = 0\nrendah = 0\n# Kunjungi setiap stok. Ubah ke int(), lalu hitung total dan stok rendah.\nprint(total)\nprint(rendah)',
    cases: [
      { input: '2 3 0 5', output: '10\n2' },
      { input: '3 8', output: '11\n0' },
      { input: '', output: '0\n0' },
    ],
  },
]
