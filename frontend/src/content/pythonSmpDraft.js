import { pythonModules } from './pythonSmp.js'
import { smpGrades } from '../lib/catalog.js'

export const pythonSubject = {
  id: 'pemrograman-smp',
  slug: 'pemrograman-smp',
  name: 'Pemrograman SMP',
  description:
    'Praktik Python untuk pemula kelas VII–IX. Mulai dari input sampai proyek inventaris.',
  is_active: true,
}

export const pythonLessons = smpGrades.flatMap((grade) =>
  pythonModules.map((module, index) => ({
    id: grade === 7 ? module.slug : `smp-${grade}-${module.slug}`,
    slug: grade === 7 ? module.slug : `smp-${grade}-${module.slug}`,
    subject_id: pythonSubject.id,
    title: module.title,
    grade,
    phase: 'D',
    chapter: `Modul ${index + 1}`,
    difficulty: index === 4 ? 'sedang' : 'dasar',
    status: 'draft',
    duration: 15,
    content: {
      summary: module.goal,
      video_url: null,
      review_status: 'needs_teacher_review',
      editorial_notice: 'Draf pemrograman Fase D, menunggu tinjauan guru.',
      objectives: [module.goal],
      source_refs: module.sources,
      blocks: [
        { type: 'text', body: module.explanation },
        ...module.blocks,
        {
          type: 'tip',
          body: `Pendamping: beri 5 menit untuk menebak keluaran. Jalankan sendiri contohnya di editor, lalu beri waktu murid membaca kode dan menjelaskan alurnya. Pertanyaan awal: ${module.predict}`,
        },
        { type: 'text', body: `Diskusi: ${module.investigate}\nEksperimen: ${module.modify}` },
        { type: 'text', body: `Tantangan: ${module.challenge}` },
        {
          type: 'tip',
          body: 'Saat memberi umpan balik, lihat keluaran program, cara murid menguji, dan penjelasannya. Sebutkan satu hal yang sudah tepat dan satu percobaan yang bisa dilakukan berikutnya.',
        },
      ],
    },
  })),
)

const bank = [
  [
    [
      'Jika pengguna mengetik 5, tipe hasil input() apa?',
      ['Bilangan bulat', 'Teks', 'Daftar', 'Boolean'],
      1,
      'input() membaca teks. int() mengubah teks angka menjadi bilangan bulat.',
    ],
    [
      'Jika harga = 2000 dan jumlah = 3, apa hasil harga * jumlah?',
      ['2003', '600', '6000', '200020002000'],
      2,
      'Perkalian dua bilangan bulat menghasilkan 6000.',
    ],
    [
      'Apa yang ditampilkan print(int("7") + 2)?',
      ['9', '72', '7', 'Kesalahan'],
      0,
      'int("7") menghasilkan bilangan 7, lalu ditambah 2.',
    ],
    [
      'Nama variabel mana paling jelas untuk menyimpan harga satu buku?',
      ['x', 'hasil_akhir', 'nomor', 'harga_satuan'],
      3,
      'harga_satuan menjelaskan isi variabel.',
    ],
    [
      'Mengapa mencoba jumlah 0 saat menguji kasir?',
      [
        'Agar hasilnya selalu 1',
        'Untuk memeriksa bahwa pembelian kosong totalnya 0',
        'Untuk mengubah harga satuan',
        'Agar input menjadi daftar',
      ],
      1,
      'Nol adalah nilai yang sah dan total pembelian harus nol.',
    ],
  ],
  [
    [
      'Jika syaratnya stok < 3, apa hasil perbandingan saat stok = 3?',
      ['Benar', 'Tidak dapat dihitung', 'Salah', '3'],
      2,
      'Nilai 3 sama dengan batas, sehingga tidak kurang dari 3.',
    ],
    [
      'Kapan blok else dijalankan?',
      [
        'Saat kondisi if salah',
        'Setiap kali sebelum if',
        'Saat kondisi if benar',
        'Hanya saat input kosong',
      ],
      0,
      'else adalah tindakan alternatif ketika kondisi if salah.',
    ],
    [
      'Apa arti stok >= 3?',
      ['Stok kurang dari 3', 'Stok berbeda dari 3', 'Stok tepat 3 saja', 'Stok minimal 3'],
      3,
      'Operator >= mencakup nilai yang sama dengan batas maupun lebih besar.',
    ],
    [
      'Bagaimana menulis baris yang ada di dalam blok if pada latihan ini?',
      [
        'Sejajar dengan if',
        'Menjorok empat spasi',
        'Dimulai dengan tanda pagar',
        'Ditaruh sebelum if',
      ],
      1,
      'Python memakai indentasi untuk menentukan baris mana yang termasuk blok.',
    ],
    [
      'Masukan mana yang paling tepat untuk memeriksa pergantian cabang stok < 3?',
      ['0 dan 1', '5 dan 6', '2 dan 3', '4 dan 5'],
      2,
      'Nilai 2 dan 3 berada langsung di kedua sisi pergantian cabang.',
    ],
  ],
  [
    [
      'Berapa kali blok for berjalan untuk daftar [2, 4, 3]?',
      ['3', '2', '4', '9'],
      0,
      'Ada tiga elemen, jadi badan for berjalan tiga kali.',
    ],
    [
      'Apa hasil "2  5".split()?',
      ['[2, 5]', '"25"', '["2  5"]', '["2", "5"]'],
      3,
      'split() memisahkan teks pada rangkaian spasi dan menghasilkan daftar teks.',
    ],
    [
      'Untuk mencetak total satu kali setelah semua nilai dijumlah, di mana tempat print?',
      [
        'Di awal blok for',
        'Di luar blok for setelah perulangan',
        'Sebelum total dibuat',
        'Pada baris if',
      ],
      1,
      'Baris setelah for menunggu semua elemen selesai diproses.',
    ],
    [
      'Apa hasil penjumlahan daftar kosong jika total dimulai dari 0?',
      ['1', 'Kesalahan', '0', 'Elemen terakhir'],
      2,
      'Perulangan atas daftar kosong tidak mengubah nilai awal total.',
    ],
    [
      'Jika total saat ini 4 dan elemen berikutnya 6, berapa total sesudah total = total + elemen?',
      ['10', '4', '6', '46'],
      0,
      'Nilai baru dihitung dari 4 + 6 ketika elemen sudah berupa bilangan.',
    ],
  ],
  [
    [
      'Apa yang dilakukan return pada fungsi biaya?',
      [
        'Mencetak nilai',
        'Membaca input berikutnya',
        'Mengulang fungsi',
        'Mengirimkan hasil ke pemanggil',
      ],
      3,
      'return mengembalikan nilai agar dapat disimpan atau dipakai oleh pemanggil.',
    ],
    [
      'Di def luas(panjang, lebar):, mana parameternya?',
      ['luas', 'panjang dan lebar', 'def', 'panjang saja'],
      1,
      'Kedua nama dalam kurung menerima nilai saat fungsi dipanggil.',
    ],
    [
      'Jika biaya(jumlah, harga) mengembalikan jumlah * harga, apa hasil biaya(2, 3500)?',
      ['7000', '3502', '3500', '2'],
      0,
      'Nilai parameter saat pemanggilan adalah 2 dan 3500, sehingga produknya 7000.',
    ],
    [
      'Baris mana yang memanggil fungsi luas dan menyimpan hasilnya?',
      ['def luas(p, l):', 'return p * l', 'hasil = luas(4, 3)', 'print("luas")'],
      2,
      'Pemanggilan luas(4, 3) menghasilkan nilai yang dapat disimpan di hasil.',
    ],
    [
      'Jika fungsi hanya menjalankan print(5) tanpa return, apa nilai yang diterima pemanggil?',
      ['5', '"5"', '0', 'None'],
      3,
      'Tanpa return dengan nilai, hasil fungsi adalah None meski konsol menampilkan 5.',
    ],
  ],
  [
    [
      'Untuk stok 2, 3, 0, 5, berapa barang yang stoknya kurang dari 3?',
      ['1', '2', '3', '4'],
      1,
      'Stok 2 dan 0 kurang dari 3. Stok 3 tepat pada batas.',
    ],
    [
      'Variabel mana yang harus ditambah untuk setiap barang, berapa pun stoknya?',
      ['Penghitung stok rendah', 'Batas stok', 'Total stok', 'Nama barang'],
      2,
      'Total stok menjumlahkan seluruh nilai, termasuk saat stok sama dengan batas.',
    ],
    [
      'Masukan mana paling tepat untuk menguji daftar tanpa barang?',
      ['3 3', '2', '0 5', 'Baris kosong'],
      3,
      'Baris kosong mewakili daftar tanpa elemen. Keduanya seharusnya menghasilkan 0.',
    ],
    [
      'Jika daftar hanya berisi 3 dan 8, apa yang dicetak di baris kedua?',
      ['0', '2', '8', '11'],
      0,
      'Baris kedua menghitung stok di bawah 3. Kedua nilai tidak memenuhi.',
    ],
    [
      'Apa refleksi yang membantu tutor mengerti prosesmu?',
      [
        '“Program selesai.”',
        '“Untuk input 3 dan 2, hanya 2 yang dihitung karena syaratnya < 3.”',
        '“Kodeku panjang.”',
        '“Aku sudah membuka editor.”',
      ],
      1,
      'Refleksi yang baik menghubungkan kondisi, masukan yang diuji, dan hasilnya.',
    ],
  ],
]

export const pythonQuestions = pythonLessons.flatMap((lesson, index) =>
  bank[index % bank.length].map(
    ([prompt, options, correct_option, explanation], questionIndex) => ({
      id: `${lesson.id}-soal-${questionIndex + 1}`,
      lesson_id: lesson.id,
      prompt,
      options,
      correct_option,
      explanation,
      difficulty: 'dasar',
      status: 'draft',
    }),
  ),
)
