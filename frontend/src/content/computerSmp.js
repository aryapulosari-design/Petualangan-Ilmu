export const computerSmpPath = '/komputer-smp'

export const computerModules = [
  {
    legacySlug: 'perangkat-komputer-kelas-5',
    slug: 'komputer-smp-perangkat',
    title: 'Perangkat, sistem operasi, dan spesifikasi',
    goal: 'Membandingkan perangkat berdasarkan kebutuhan, anggaran, dan batasannya.',
    blocks: [
      {
        type: 'text',
        heading: 'CPU, RAM, dan penyimpanan',
        body: 'CPU menjalankan instruksi. RAM menampung data yang sedang digunakan dan biasanya kehilangan isinya saat daya dimatikan. SSD menyimpan aplikasi dan berkas setelah perangkat mati. Kapasitas RAM dan ruang SSD mengukur hal yang berbeda.',
      },
      {
        type: 'text',
        heading: 'Sistem operasi dan aplikasi',
        body: 'Sistem operasi mengatur perangkat dan menyediakan layanan bagi aplikasi. Pastikan aplikasi yang dibutuhkan dapat dijalankan di sistem operasi yang tersedia. Saat menilai spesifikasi, cek juga baterai, port, dan apakah perangkat masih menerima pembaruan.',
      },
      {
        type: 'text',
        heading: 'Studi kasus',
        body: 'Tim dokumentasi punya batas anggaran Rp4,5 juta. Aplikasi yang dipakai menetapkan minimum 8 GB RAM dan 20 GB ruang kosong. Laptop A seharga Rp4 juta memiliki 4 GB RAM dan 80 GB ruang kosong. Laptop B seharga Rp4,4 juta memiliki 8 GB RAM dan 30 GB ruang kosong. Keduanya mendukung aplikasi dan memakai sistem operasi yang masih diperbarui.',
      },
    ],
    task: 'Pilih laptop dan bandingkan kedua pilihan dalam tabel kecil. Sebutkan syarat mana yang gagal dipenuhi dan satu hal yang masih ingin kamu periksa sebelum membeli.',
    check:
      'Laptop B memenuhi kedua syarat aplikasi dan berada dalam anggaran. Laptop A punya ruang kosong lebih besar, tetapi RAM-nya di bawah syarat. Baterai atau kondisi perangkat masih perlu diperiksa.',
  },
  {
    legacySlug: 'file-dan-folder-kelas-5',
    slug: 'komputer-smp-berkas',
    title: 'Pengelolaan berkas dan kolaborasi',
    goal: 'Membuat struktur folder, membedakan versi, dan memberi akses sesuai kebutuhan.',
    blocks: [
      {
        type: 'text',
        heading: 'Struktur dan nama',
        body: 'Buat folder berdasarkan fungsi, misalnya riset, draf, dan terbit. Gunakan pola nama yang konsisten seperti laporan_inventaris_v02.odt. Ekstensi membantu mengenali format. Mengganti .odt menjadi .pdf pada nama file tidak mengonversi isinya.',
      },
      {
        type: 'text',
        heading: 'Salin, sinkron, dan cadangkan',
        body: 'Salinan dapat menjadi versi terpisah. Sinkronisasi menyamakan perubahan dan pada layanan tertentu ikut menyebarkan penghapusan. Untuk pekerjaan penting, siapkan cadangan yang dapat dipulihkan dan terpisah dari berkas kerja.',
      },
      {
        type: 'text',
        heading: 'Hak akses',
        body: 'Berikan hak sunting kepada orang yang mengerjakan draf. Beri hak lihat kepada pembaca bila laporan hanya perlu dibaca. Periksa siapa saja yang masih punya akses dan hindari tautan publik untuk berkas yang memuat data pribadi.',
      },
    ],
    task: 'Rancang folder untuk proyek inventaris. Buat contoh nama satu lembar data, dua versi laporan, dan satu PDF terbit. Tentukan izin untuk anggota tim dan pembaca. Gunakan berkas rekaan.',
    check:
      'Contoh: data/stok.csv, draf/laporan_v01.odt, draf/laporan_v02.odt, dan terbit/laporan.pdf. Anggota tim bisa menyunting draf. Pembaca mendapat izin lihat pada PDF.',
  },
  {
    legacySlug: 'akun-aman-kelas-5',
    slug: 'komputer-smp-keamanan-akun',
    title: 'Keamanan akun dan keputusan digital',
    goal: 'Menilai permintaan mencurigakan dan menentukan tindakan yang melindungi akun.',
    blocks: [
      {
        type: 'text',
        heading: 'Masuk dan verifikasi',
        body: 'Gunakan kata sandi panjang dan unik untuk setiap akun. Aktifkan verifikasi tambahan jika tersedia. Kode sekali pakai digunakan pada layanan yang kamu buka sendiri, dan hanya untuk proses yang memang kamu mulai.',
      },
      {
        type: 'text',
        heading: 'Kenali permintaan mencurigakan',
        body: 'Nama pengirim dapat ditiru. Waspadai pesan yang menggunakan tekanan waktu, meminta kode verifikasi, atau mengarahkan ke alamat yang berbeda dari layanan sekolah. Buka aplikasi atau alamat resmi yang sudah kamu kenal dan cek kabar melalui saluran terpisah.',
      },
      {
        type: 'text',
        heading: 'Studi kasus',
        body: 'Sebuah pesan mengaku dari pengurus kelas. Katanya akunmu akan ditutup dalam 10 menit dan kamu harus mengirim kode verifikasi. Nomor itu belum pernah dipakai pengurus. Kamu masih dapat membuka portal sekolah dari alamat yang biasa dipakai.',
      },
    ],
    task: 'Sebutkan tiga petunjuk pada pesan itu dan urutkan tindakanmu. Jelaskan apa yang kamu lakukan jika kode sudah terlanjur dibagikan. Gunakan situasi rekaan dan jangan tulis kredensial asli.',
    check:
      'Tekanan waktu, permintaan kode, dan nomor baru perlu diperiksa. Abaikan tautan, buka portal resmi, dan laporkan lewat kontak resmi. Jika kode sudah dibagikan, minta bantuan pengelola, amankan akun melalui portal resmi, dan periksa sesi aktif.',
  },
]
