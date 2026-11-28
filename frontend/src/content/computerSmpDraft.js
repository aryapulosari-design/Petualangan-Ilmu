import { computerModules } from './computerSmp.js'

export const computerSubject = {
  id: 'komputer',
  slug: 'komputer',
  name: 'Komputer & Literasi Digital',
  description: 'Pengayaan kelas VII tentang perangkat, pengelolaan berkas, dan keamanan akun.',
  is_active: true,
}

export const computerLessons = computerModules.map((entry, index) => ({
  id: entry.legacySlug,
  subject_id: computerSubject.id,
  slug: entry.slug,
  title: entry.title,
  grade: 7,
  phase: 'D',
  chapter: `Modul ${index + 1}`,
  difficulty: 'dasar',
  duration: 15,
  status: 'draft',
  content: {
    summary: entry.goal,
    video_url: null,
    objectives: [entry.goal],
    blocks: [...entry.blocks, { type: 'text', heading: 'Latihan', body: entry.task }],
    tutor_guide: { goal: entry.goal, demonstration: entry.task, check: entry.check },
    review_status: 'needs_teacher_review',
    editorial_notice: 'Draf pengayaan Fase D untuk kelas VII, menunggu tinjauan guru.',
    source_refs: [
      {
        title: 'Panduan Informatika Fase D',
        url: 'https://repositori.kemendikdasmen.go.id/33634/',
        audience: 'teacher',
      },
    ],
  },
}))

const bank = [
  [
    [
      'Laptop harus punya minimal 8 GB RAM. Apa arti laptop 4 GB RAM dengan SSD besar?',
      [
        'Tetap memenuhi minimum RAM',
        'Belum memenuhi minimum RAM',
        'RAM akan otomatis bertambah',
        'Semua aplikasi pasti berhenti',
      ],
      1,
      'Ruang SSD dan RAM adalah sumber daya berbeda.',
    ],
    [
      'Apa peran sistem operasi?',
      [
        'Mengatur perangkat dan menyediakan layanan untuk aplikasi',
        'Menggantikan baterai',
        'Menghapus semua file saat mati',
        'Menambah kapasitas fisik SSD',
      ],
      0,
      'Sistem operasi menjadi perantara aplikasi dan perangkat.',
    ],
    [
      'Di mana berkas laporan biasanya tetap tersimpan setelah laptop dimatikan?',
      ['RAM biasa', 'CPU', 'Tampilan', 'SSD'],
      3,
      'SSD adalah penyimpanan yang mempertahankan data tanpa daya.',
    ],
    [
      'Apa langkah awal saat memilih laptop untuk tugas tertentu?',
      [
        'Pilih warna yang sama dengan milik teman',
        'Cari SSD terbesar saja',
        'Catat kebutuhan aplikasi dan anggaran',
        'Pilih layar paling terang',
      ],
      2,
      'Persyaratan aplikasi dan anggaran menyaring pilihan.',
    ],
    [
      'Mengapa status pembaruan sistem operasi perlu dicek?',
      [
        'Pembaruan memperbaiki sebagian masalah kompatibilitas dan keamanan',
        'Pembaruan menambah jumlah port USB',
        'Tanpa pembaruan perangkat tidak bisa menampilkan teks',
        'Pembaruan akan selalu memperbesar SSD',
      ],
      0,
      'Produsen dapat mengirim perbaikan sistem melalui pembaruan.',
    ],
  ],
  [
    [
      'Tim perlu membedakan revisi pertama dan kedua. Nama mana paling jelas?',
      [
        'a.odt dan b.odt',
        'laporan_v01.odt dan laporan_v02.odt',
        'laporan.odt dan laporan_baru_lagi.odt',
        'selesai.odt dan selesai2a.odt',
      ],
      1,
      'Nama berkas konsisten dan nomor versi memudahkan pencarian.',
    ],
    [
      'Apa yang terjadi jika laporan.odt hanya diganti namanya menjadi laporan.pdf?',
      [
        'Isi berubah menjadi PDF',
        'Laporan diterbitkan',
        'Format isi tetap sama',
        'Izin membaca berubah',
      ],
      2,
      'Perubahan ekstensi tidak mengonversi format isi berkas.',
    ],
    [
      'Izin apa yang sesuai bagi pembaca yang hanya perlu membuka laporan?',
      ['Pemilik', 'Hapus', 'Sunting', 'Lihat'],
      3,
      'Izin lihat mencukupi untuk membuka laporan.',
    ],
    [
      'Penghapusan terlanjur tersinkron. Apa yang bisa membantu pemulihan?',
      [
        'Cadangan yang terpisah dan bisa dipulihkan',
        'Nama folder yang lebih panjang',
        'Tautan publik',
        'Pengaturan kecerahan layar',
      ],
      0,
      'Cadangan yang terpisah dapat menyediakan salinan saat perubahan tersebar.',
    ],
    [
      'Di mana paling tepat menyimpan laporan final yang dibagikan?',
      [
        'Di folder draf bersama semua revisi',
        'Di folder terbit dengan akses yang diperiksa',
        'Di dalam folder sementara data mentah',
        'Di tempat tanpa nama proyek',
      ],
      1,
      'Folder terbit memisahkan keluaran final dari draf.',
    ],
  ],
  [
    [
      'Pesan dari nomor baru meminta kode verifikasi. Apa langkah awal yang tepat?',
      [
        'Balas dengan kode',
        'Teruskan kode ke teman',
        'Buka portal resmi sendiri dan cek lewat kontak resmi',
        'Ikuti tautan supaya lebih cepat',
      ],
      2,
      'Saluran independen mengurangi risiko mengikuti arahan pengirim palsu.',
    ],
    [
      'Mengapa gunakan kata sandi berbeda untuk setiap akun?',
      [
        'Agar satu kebocoran tidak langsung membuka akun lain',
        'Agar semua akun bisa masuk tanpa kata sandi',
        'Agar kode verifikasi tidak diperlukan',
        'Agar portal sekolah lebih cepat',
      ],
      0,
      'Penggunaan ulang membuat kebocoran satu layanan berdampak lebih luas.',
    ],
    [
      'Kapan memasukkan kode sekali pakai?',
      [
        'Saat diminta lewat pesan pribadi',
        'Di formulir acak yang mendesak',
        'Saat teman menawarkan bantuan lewat chat',
        'Pada layanan resmi untuk proses yang kamu mulai',
      ],
      3,
      'Masukkan kode hanya untuk proses yang kamu kenali pada layanan yang benar.',
    ],
    [
      'Apa yang perlu dilakukan jika kode sudah dibagikan?',
      [
        'Tunggu sampai besok',
        'Hubungi pengelola lewat jalur resmi, amankan akun, dan tinjau sesi aktif',
        'Kirim kode kedua untuk membatalkan kode pertama',
        'Hapus aplikasi pesan saja',
      ],
      1,
      'Penanganan cepat dapat membantu mengamankan akun dan menutup akses yang tidak dikenal.',
    ],
    [
      'Petunjuk mana yang paling perlu diverifikasi?',
      [
        'Portal resmi memberi jadwal kelas biasa',
        'Tutor menyebut topik latihan di kelas',
        'Pesan mendesak meminta kode dan memakai alamat baru',
        'Panduan sekolah menjelaskan cara membuat berkas',
      ],
      2,
      'Gabungan desakan, permintaan kode, dan alamat asing perlu diperiksa secara independen.',
    ],
  ],
]

export const computerQuestions = bank.flatMap((questions, moduleIndex) =>
  questions.map(([prompt, options, correct_option, explanation], index) => {
    const lessonId = computerLessons[moduleIndex].id
    return {
      id: `${lessonId}-q${index + 1}`,
      lesson_id: lessonId,
      prompt,
      options,
      correct_option,
      explanation,
      difficulty: 'dasar',
    }
  }),
)
