export const pythonModules = [
  {
    slug: 'python-kasir-sederhana',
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

export const pythonLabPath = '/pemrograman-smp'
