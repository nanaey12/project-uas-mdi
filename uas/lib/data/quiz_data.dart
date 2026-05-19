// lib/data/quiz_data.dart

class PilihanModel {
  final String huruf;
  final String teks;
  const PilihanModel({required this.huruf, required this.teks});
}

class SoalModel {
  final int id;
  final String kategori; // 'Bahan' atau 'Sejarah'
  final String pertanyaan;
  final String? imagePath; // opsional
  final List<PilihanModel> pilihan;
  final String jawabanBenar; // huruf A/B/C/D
  final String penjelasan;

  const SoalModel({
    required this.id,
    required this.kategori,
    required this.pertanyaan,
    this.imagePath,
    required this.pilihan,
    required this.jawabanBenar,
    required this.penjelasan,
  });
}

final List<SoalModel> daftarSoal = [
  // ── SOAL BAHAN (5 soal) ───────────────────────

  const SoalModel(
    id: 1,
    kategori: 'Bahan',
    pertanyaan: 'Apa bahan utama pembuat Tauco khas Cianjur?',
    imagePath: 'assets/images/tahu_tauco.jpg',
    pilihan: [
      PilihanModel(huruf: 'A', teks: 'Kacang Tanah'),
      PilihanModel(huruf: 'B', teks: 'Kacang Kedelai'),
      PilihanModel(huruf: 'C', teks: 'Kacang Hijau'),
      PilihanModel(huruf: 'D', teks: 'Kacang Merah'),
    ],
    jawabanBenar: 'B',
    penjelasan:
        'Tauco dibuat dari fermentasi kacang kedelai yang menjadi ciri khas bumbu masakan Cianjur.',
  ),

  const SoalModel(
    id: 2,
    kategori: 'Bahan',
    pertanyaan:
        'Daun apa yang digunakan untuk membungkus Pepes Ikan Mas khas Cianjur?',
    imagePath: 'assets/images/pepes_ikan_mas.jpg',
    pilihan: [
      PilihanModel(huruf: 'A', teks: 'Daun Jati'),
      PilihanModel(huruf: 'B', teks: 'Daun Kelapa'),
      PilihanModel(huruf: 'C', teks: 'Daun Pisang'),
      PilihanModel(huruf: 'D', teks: 'Daun Bambu'),
    ],
    jawabanBenar: 'C',
    penjelasan:
        'Pepes menggunakan daun pisang sebagai pembungkus yang memberikan aroma khas saat dikukus dan dibakar.',
  ),

  const SoalModel(
    id: 3,
    kategori: 'Bahan',
    pertanyaan:
        'Bahan dasar Dodol Cianjur yang memberikan tekstur kenyalnya adalah?',
    imagePath: 'assets/images/dodol.jpg',
    pilihan: [
      PilihanModel(huruf: 'A', teks: 'Tepung Terigu'),
      PilihanModel(huruf: 'B', teks: 'Tepung Jagung'),
      PilihanModel(huruf: 'C', teks: 'Tepung Ketan'),
      PilihanModel(huruf: 'D', teks: 'Tepung Singkong'),
    ],
    jawabanBenar: 'C',
    penjelasan:
        'Dodol Cianjur dibuat dari tepung ketan yang dimasak bersama gula merah dan santan hingga kental dan kenyal.',
  ),

  const SoalModel(
    id: 4,
    kategori: 'Bahan',
    pertanyaan: 'Isian utama Kue Mochi khas Cianjur adalah?',
    imagePath: 'assets/images/mochi.jpg',
    pilihan: [
      PilihanModel(huruf: 'A', teks: 'Cokelat'),
      PilihanModel(huruf: 'B', teks: 'Selai Strawberry'),
      PilihanModel(huruf: 'C', teks: 'Kacang Tanah Sangrai'),
      PilihanModel(huruf: 'D', teks: 'Keju'),
    ],
    jawabanBenar: 'C',
    penjelasan:
        'Kue Mochi Cianjur terkenal dengan isian kacang tanah sangrai yang gurih manis, berbeda dari mochi Jepang aslinya.',
  ),

  const SoalModel(
    id: 5,
    kategori: 'Bahan',
    pertanyaan: 'Apa bahan utama pembuatan Opak khas Cianjur?',
    imagePath: 'assets/images/opak.jpg',
    pilihan: [
      PilihanModel(huruf: 'A', teks: 'Beras Ketan'),
      PilihanModel(huruf: 'B', teks: 'Singkong'),
      PilihanModel(huruf: 'C', teks: 'Jagung'),
      PilihanModel(huruf: 'D', teks: 'Ubi Jalar'),
    ],
    jawabanBenar: 'B',
    penjelasan:
        'Opak Cianjur dibuat dari singkong parut yang dibumbui, dipipihkan, dikukus, dijemur, lalu digoreng hingga renyah.',
  ),

  // ── SOAL SEJARAH (5 soal) ─────────────────────

  const SoalModel(
    id: 6,
    kategori: 'Sejarah',
    pertanyaan:
        'Sejak abad ke berapa Tauco Cianjur mulai diproduksi secara turun-temurun?',
    imagePath: 'assets/images/sayur_tauco.jpg',
    pilihan: [
      PilihanModel(huruf: 'A', teks: 'Abad ke-17'),
      PilihanModel(huruf: 'B', teks: 'Abad ke-18'),
      PilihanModel(huruf: 'C', teks: 'Abad ke-19'),
      PilihanModel(huruf: 'D', teks: 'Abad ke-20'),
    ],
    jawabanBenar: 'C',
    penjelasan:
        'Tauco Cianjur telah diproduksi secara turun-temurun sejak abad ke-19 oleh masyarakat Tionghoa yang menetap di Cianjur.',
  ),

  const SoalModel(
    id: 7,
    kategori: 'Sejarah',
    pertanyaan:
        'Roti legendaris Tan Keng Cu di Cianjur berdiri sejak tahun berapa?',
    imagePath: 'assets/images/roti_tan_keng_cu.jpg',
    pilihan: [
      PilihanModel(huruf: 'A', teks: 'Tahun 1900-an'),
      PilihanModel(huruf: 'B', teks: 'Tahun 1930-an'),
      PilihanModel(huruf: 'C', teks: 'Tahun 1950-an'),
      PilihanModel(huruf: 'D', teks: 'Tahun 1970-an'),
    ],
    jawabanBenar: 'B',
    penjelasan:
        'Roti Tan Keng Cu adalah roti legendaris yang telah berdiri sejak tahun 1930-an di Cianjur dan tetap eksis hingga generasi ketiga.',
  ),

  const SoalModel(
    id: 8,
    kategori: 'Sejarah',
    pertanyaan:
        'Nama "Maranggi" pada Sate Maranggi Cianjur berasal dari nama siapa?',
    imagePath: 'assets/images/sate_maranggi.jpg',
    pilihan: [
      PilihanModel(huruf: 'A', teks: 'Mak Anggi'),
      PilihanModel(huruf: 'B', teks: 'Pak Marang'),
      PilihanModel(huruf: 'C', teks: 'Haji Marangi'),
      PilihanModel(huruf: 'D', teks: 'Bu Ranggi'),
    ],
    jawabanBenar: 'A',
    penjelasan:
        'Nama "Maranggi" berasal dari nama seorang pembuat sate bernama Mak Anggi yang pertama kali menciptakan sate dengan bumbu khas ini.',
  ),

  const SoalModel(
    id: 9,
    kategori: 'Sejarah',
    pertanyaan:
        'Di jalan mana pusat penjualan Manisan Cianjur yang terkenal berada?',
    imagePath: 'assets/images/manisan.jpeg',
    pilihan: [
      PilihanModel(huruf: 'A', teks: 'Jalan Sudirman'),
      PilihanModel(huruf: 'B', teks: 'Jalan Slamet Riyadi'),
      PilihanModel(huruf: 'C', teks: 'Jalan Diponegoro'),
      PilihanModel(huruf: 'D', teks: 'Jalan Ahmad Yani'),
    ],
    jawabanBenar: 'B',
    penjelasan:
        'Kawasan Jalan Slamet Riyadi di Cianjur hingga kini menjadi sentra penjualan manisan yang sudah ada sejak zaman Belanda.',
  ),

  const SoalModel(
    id: 10,
    kategori: 'Sejarah',
    pertanyaan:
        'Bubur Ayam Cianjur terkenal hingga ke mana, bahkan banyak pedagang di kota lain yang mengklaim berasal dari Cianjur?',
    imagePath: 'assets/images/bubur_ayam.jpg',
    pilihan: [
      PilihanModel(huruf: 'A', teks: 'Bandung'),
      PilihanModel(huruf: 'B', teks: 'Surabaya'),
      PilihanModel(huruf: 'C', teks: 'Jakarta'),
      PilihanModel(huruf: 'D', teks: 'Yogyakarta'),
    ],
    jawabanBenar: 'C',
    penjelasan:
        'Bubur Ayam Cianjur terkenal hingga ke seluruh Indonesia, terutama Jakarta, di mana banyak pedagang bubur ayam mengklaim berasal dari Cianjur.',
  ),
];
