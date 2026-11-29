export const computerSmpPath = '/komputer-smp'

export const computerModules = [
  {
    legacySlug: 'perangkat-komputer-kelas-5',
    slug: 'komputer-smp-perangkat',
    sources: [
      {
        title: 'Microsoft — cara membaca persyaratan sistem',
        url: 'https://www.microsoft.com/en-us/windows/windows-11-specifications',
      },
      {
        title: 'Kemendikdasmen — komponen dan fungsi komputer di Fase D',
        url: 'https://repositori.kemendikdasmen.go.id/33634/',
      },
    ],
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
      {
        type: 'text',
        heading: 'Alur masukan, proses, dan keluaran',
        body: 'Saat membuka laporan, klik tetikus adalah masukan. Sistem operasi meneruskan perintah ke aplikasi. Data dibaca dari SSD ke RAM, CPU menjalankan instruksi, dan layar menampilkan laporan. Saat perubahan disimpan, aplikasi meminta sistem operasi menuliskannya kembali ke penyimpanan.',
      },
      {
        type: 'text',
        heading: 'Apa yang terlihat saat sumber daya hampir habis?',
        body: 'Ruang kosong yang sedikit dapat membatasi penyimpanan berkas atau pemasangan pembaruan. RAM yang terbatas dapat memperlambat kerja saat banyak aplikasi dibuka. Mulai diagnosis dengan mencatat apa yang sedang dilakukan, lalu periksa penggunaan RAM dan sisa ruang secara terpisah.',
      },
      {
        type: 'text',
        heading: 'Cara membaca lembar spesifikasi',
        body: 'Catat prosesor, RAM, kapasitas penyimpanan, ruang kosong, sistem operasi, serta kebutuhan aplikasi. Kapasitas SSD 256 GB adalah ukuran seluruh penyimpanan, sementara ruang kosong adalah bagian yang tersisa. Bandingkan angka dengan kebutuhan tugas dan periksa juga kompatibilitas aplikasi, port, dan kondisi baterai.',
      },
      {
        type: 'text',
        heading: 'Latihan tambahan',
        body: 'Sebuah aplikasi membutuhkan 8 GB RAM dan 20 GB ruang kosong. Laptop C punya 16 GB RAM dan 12 GB ruang kosong. Tentukan syarat yang belum terpenuhi dan apa yang bisa diperiksa dahulu. C memenuhi syarat RAM, tetapi kurang 8 GB ruang kosong. Periksa apakah ruang dapat dibebaskan dengan aman.',
      },
    ],
    task: 'Pilih laptop dan bandingkan kedua pilihan dalam tabel kecil. Sebutkan syarat mana yang gagal dipenuhi dan satu hal yang masih ingin kamu periksa sebelum membeli.',
    check:
      'Laptop B memenuhi kedua syarat aplikasi dan berada dalam anggaran. Laptop A punya ruang kosong lebih besar, tetapi RAM-nya di bawah syarat. Baterai atau kondisi perangkat masih perlu diperiksa.',
  },
  {
    legacySlug: 'file-dan-folder-kelas-5',
    slug: 'komputer-smp-berkas',
    sources: [
      {
        title: 'Microsoft Support — memulihkan versi berkas OneDrive',
        url: 'https://support.microsoft.com/en-us/onedrive/restore-a-previous-version-of-a-file-stored-in-onedrive',
      },
      {
        title: 'Kemendikdasmen — literasi digital dan pengolahan dokumen',
        url: 'https://repositori.kemendikdasmen.go.id/33634/',
      },
    ],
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
      {
        type: 'text',
        heading: 'Susun folder agar anggota baru bisa menemukan berkas',
        body: 'Pisahkan data sumber, draf, dan hasil terbit dalam folder berbeda. Contoh alamat relatif dari folder proyek adalah data/stok.csv dan terbit/laporan.pdf. Beri nama yang menjelaskan isi dan versi. Untuk catatan bertanggal, pakai format tahun-bulan-tanggal agar urutan nama mengikuti urutan waktu.',
      },
      {
        type: 'text',
        heading: 'Pilih format sesuai tujuan',
        body: 'CSV berguna untuk data tabel sederhana, tetapi tidak menyimpan rumus dan pemformatan lembar kerja sebagaimana berkas lembar kerja. Simpan dokumen yang masih diedit dalam format sumber. Ekspor salinan ke PDF ketika ingin membagikan versi baca. Buka hasil ekspor untuk memastikan halaman dan teks terlihat sesuai.',
      },
      {
        type: 'text',
        heading: 'Gunakan riwayat versi dan cadangan',
        body: 'Riwayat versi pada layanan seperti OneDrive dapat membantu ketika perubahan keliru telah tersimpan. Cadangan terpisah berguna bila akun atau perangkat utama tidak bisa diakses. Latih pemulihan dengan membuat berkas rekaan, menyimpan salinan, mengubah versi kerja, lalu membuka salinan untuk membandingkan isi.',
      },
      {
        type: 'text',
        heading: 'Latihan tambahan',
        body: 'Seorang anggota tim salah menghapus beberapa baris pada laporan bersama. Tentukan langkah memeriksa riwayat, memilih versi yang benar, dan mengecek apakah perubahan anggota lain perlu dipertahankan. Jelaskan kepada tim sebelum memulihkan versi lama supaya revisi yang masih diperlukan bisa disalin terlebih dahulu.',
      },
    ],
    task: 'Rancang folder untuk proyek inventaris. Buat contoh nama satu lembar data, dua versi laporan, dan satu PDF terbit. Tentukan izin untuk anggota tim dan pembaca. Gunakan berkas rekaan.',
    check:
      'Contoh: data/stok.csv, draf/laporan_v01.odt, draf/laporan_v02.odt, dan terbit/laporan.pdf. Anggota tim bisa menyunting draf. Pembaca mendapat izin lihat pada PDF.',
  },
  {
    legacySlug: 'akun-aman-kelas-5',
    slug: 'komputer-smp-keamanan-akun',
    sources: [
      {
        title: 'CISA — kata sandi, MFA, dan pelaporan phishing',
        url: 'https://www.cisa.gov/sites/default/files/2024-09/Secure-Our-World-4-Easy-Ways-Stay-Safe-Online-Tip-Sheet.pdf',
      },
      {
        title: 'FTC — langkah melindungi akun',
        url: 'https://consumer.ftc.gov/consumer-alerts/2024/08/five-ways-keep-scammers-hackers-away',
      },
    ],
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
      {
        type: 'text',
        heading: 'Mengapa satu kata sandi untuk banyak akun berisiko',
        body: 'Jika satu layanan mengalami kebocoran, orang lain dapat mencoba kredensial yang sama pada layanan lain. Gunakan kata sandi panjang dan unik sesuai aturan akun sekolah. Pengelola kata sandi tepercaya dapat membantu menyimpan kata sandi yang berbeda. Pada perangkat bersama, keluar dari akun setelah menggunakannya.',
      },
      {
        type: 'text',
        heading: 'Verifikasi tambahan dan notifikasi masuk',
        body: 'Verifikasi multifaktor memakai bukti tambahan, seperti aplikasi autentikator atau kunci keamanan. Gunakan kode hanya untuk proses yang kamu mulai pada layanan resmi. Jika muncul permintaan persetujuan masuk tanpa kamu mencoba login, tolak dan hubungi pengelola akun lewat jalur resmi.',
      },
      {
        type: 'text',
        heading: 'Memeriksa asal pesan',
        body: 'Nama dan foto profil dapat disalin. Cocokkan permintaan dengan informasi di portal yang kamu buka dari alamat tersimpan. Jika pesan menyebut guru atau petugas sekolah, hubungi lewat nomor yang sudah dipercaya. Desakan waktu, permintaan rahasia, dan alamat baru layak diperiksa bersama.',
      },
      {
        type: 'text',
        heading: 'Jika sudah menanggapi pesan',
        body: 'Segera beri tahu orang dewasa tepercaya dan pengelola akun sekolah. Buka layanan melalui alamat resmi, ikuti prosedur pemulihan, dan minta bantuan memeriksa sesi masuk yang tidak dikenal. Jika kata sandi dipakai ulang, ganti juga pada akun lain dengan kata sandi unik. Catat kronologi tanpa menyalin kode atau kata sandi ke laporan.',
      },
      {
        type: 'text',
        heading: 'Latihan tambahan',
        body: 'Bandingkan pemberitahuan jadwal biasa dari portal resmi dengan pesan pribadi yang meminta persetujuan masuk dalam lima menit. Untuk masing-masing, tulis apa yang bisa diverifikasi dan siapa yang bisa dihubungi. Gunakan contoh rekaan.',
      },
    ],
    task: 'Sebutkan tiga petunjuk pada pesan itu dan urutkan tindakanmu. Jelaskan apa yang kamu lakukan jika kode sudah terlanjur dibagikan. Gunakan situasi rekaan dan jangan tulis kredensial asli.',
    check:
      'Tekanan waktu, permintaan kode, dan nomor baru perlu diperiksa. Abaikan tautan, buka portal resmi, dan laporkan lewat kontak resmi. Jika kode sudah dibagikan, minta bantuan pengelola, amankan akun melalui portal resmi, dan periksa sesi aktif.',
  },
]
