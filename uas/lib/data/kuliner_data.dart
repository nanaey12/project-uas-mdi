// ── Nutrisi model ────────────────────────────────
class NutrisiModel {
  final int kalori;
  final int protein;
  final int karbo;
  final int lemak;
  final int serat;

  const NutrisiModel({
    required this.kalori,
    required this.protein,
    required this.karbo,
    required this.lemak,
    required this.serat,
  });
}

// ── Kuliner model ────────────────────────────────
class KulinerModel {
  final int id;
  final String nama;
  final String kategori;
  final String deskripsi;
  final String sejarah;
  final String imagePath;
  final double rating;
  final NutrisiModel nutrisi;
  bool isFavorite;

  KulinerModel({
    required this.id,
    required this.nama,
    required this.kategori,
    required this.deskripsi,
    required this.sejarah,
    required this.imagePath,
    required this.rating,
    required this.nutrisi,
    this.isFavorite = false,
  });
}

// ── Kategori filter ──────────────────────────────
const List<String> kategoriList = [
  'Semua',
  'Tauco',
  'Makanan Utama',
  'Camilan',
  'Oleh-oleh',
];

// ── 24 Kuliner khas Cianjur ──────────────────────
final List<KulinerModel> daftarKuliner = [
  // ── TAUCO ──────────────────────────────────────
  KulinerModel(
    id: 1,
    nama: 'Sayur Tauco',
    kategori: 'Tauco',
    deskripsi:
        'Sayuran segar dimasak dengan tauco khas Cianjur, gurih dan kaya cita rasa fermentasi.',
    sejarah:
        'Sayur Tauco merupakan masakan tradisional Cianjur yang memanfaatkan tauco sebagai bumbu utama. Tauco Cianjur telah diproduksi secara turun-temurun sejak abad ke-19 oleh masyarakat Tionghoa yang menetap di Cianjur. Perpaduan sayuran segar dengan tauco menghasilkan cita rasa unik yang menjadi ciri khas masakan Sunda-Cianjur.',
    imagePath: 'assets/images/sayur_tauco.jpg',
    rating: 4.7,
    nutrisi:
        const NutrisiModel(kalori: 120, protein: 5, karbo: 14, lemak: 6, serat: 3),
  ),
  KulinerModel(
    id: 2,
    nama: 'Tahu Tauco',
    kategori: 'Tauco',
    deskripsi:
        'Tahu goreng disajikan dengan saus tauco Cianjur, perpaduan tekstur renyah dan bumbu kaya.',
    sejarah:
        'Tahu Tauco adalah perpaduan kuliner Tionghoa dan Sunda yang lahir di Cianjur. Tahu yang digoreng renyah disiram dengan saus tauco yang gurih asin, menciptakan harmoni rasa yang khas. Hidangan ini populer sebagai lauk sehari-hari maupun menu warung makan tradisional di seluruh Cianjur.',
    imagePath: 'assets/images/tahu_tauco.jpg',
    rating: 4.6,
    nutrisi:
        const NutrisiModel(kalori: 180, protein: 10, karbo: 8, lemak: 12, serat: 2),
  ),
  KulinerModel(
    id: 3,
    nama: 'Ikan Masak Tauco',
    kategori: 'Tauco',
    deskripsi:
        'Ikan segar dimasak dengan tauco pilihan Cianjur, menghasilkan hidangan gurih yang menggugah selera.',
    sejarah:
        'Ikan Masak Tauco merupakan salah satu hidangan paling ikonik dari Cianjur. Menggunakan ikan mas atau nila segar dari kolam-kolam di sekitar Cianjur, dimasak bersama tauco asli produksi lokal. Resep ini telah ada sejak zaman kolonial dan terus diwariskan hingga kini.',
    imagePath: 'assets/images/ikan_masak_tauco.png',
    rating: 4.8,
    nutrisi:
        const NutrisiModel(kalori: 220, protein: 24, karbo: 6, lemak: 11, serat: 1),
  ),
  KulinerModel(
    id: 4,
    nama: 'Geco (Toge & Tauco)',
    kategori: 'Tauco',
    deskripsi:
        'Toge segar disiram saus tauco khas Cianjur, hidangan sederhana namun penuh cita rasa.',
    sejarah:
        'Geco adalah singkatan dari "Toge" dan "Tauco", hidangan sederhana namun sangat khas Cianjur. Berasal dari pengaruh kuliner Tionghoa-Sunda, Geco biasa disajikan sebagai sarapan atau makan siang ringan. Meski terlihat sederhana, perpaduan toge rebus dengan tauco dan bumbu pelengkapnya menciptakan rasa yang tak terlupakan.',
    imagePath: 'assets/images/geco.jpg',
    rating: 4.5,
    nutrisi:
        const NutrisiModel(kalori: 95, protein: 6, karbo: 10, lemak: 4, serat: 3),
  ),

  // ── MAKANAN UTAMA ───────────────────────────────
  KulinerModel(
    id: 5,
    nama: 'Bubur Ayam Cianjur',
    kategori: 'Makanan Utama',
    deskripsi:
        'Bubur lembut dengan topping ayam suwir, cakwe, dan kerupuk — sarapan favorit warga Cianjur.',
    sejarah:
        'Bubur Ayam Cianjur terkenal hingga ke seluruh Indonesia, bahkan banyak pedagang bubur ayam di Jakarta yang mengklaim berasal dari Cianjur. Keistimewaannya terletak pada tekstur bubur yang sangat lembut dan kuah kaldu ayam yang kaya rasa. Tradisi makan bubur ayam pagi hari sudah menjadi bagian tak terpisahkan dari budaya Cianjur.',
    imagePath: 'assets/images/bubur_ayam.jpg',
    rating: 4.9,
    nutrisi:
        const NutrisiModel(kalori: 280, protein: 18, karbo: 35, lemak: 8, serat: 2),
  ),
  KulinerModel(
    id: 6,
    nama: 'Sate Maranggi Cianjur',
    kategori: 'Makanan Utama',
    deskripsi:
        'Sate sapi atau kambing dengan bumbu rempah meresap, dibakar hingga harum dan sempurna.',
    sejarah:
        'Sate Maranggi berasal dari daerah Plered dan Purwakarta, namun versi Cianjur memiliki kekhasan tersendiri. Nama "Maranggi" berasal dari nama seorang pembuat sate bernama Mak Anggi. Bumbu khas yang meresap sempurna ke dalam daging dan cara pembakaran tradisional menjadikan sate ini berbeda dari sate lainnya.',
    imagePath: 'assets/images/sate_maranggi.jpg',
    rating: 4.9,
    nutrisi:
        const NutrisiModel(kalori: 380, protein: 32, karbo: 12, lemak: 24, serat: 1),
  ),
  KulinerModel(
    id: 7,
    nama: 'Laksa Cianjur',
    kategori: 'Makanan Utama',
    deskripsi:
        'Laksa berkuah santan kental dengan mie beras, topping ayam dan telur — cita rasa khas Cianjur.',
    sejarah:
        'Laksa Cianjur berbeda dengan laksa dari daerah lain di Indonesia. Menggunakan mie beras lokal dan kuah santan yang kaya rempah, laksa Cianjur mencerminkan perpaduan budaya Sunda dan pengaruh kuliner peranakan. Hidangan ini biasa disajikan pada acara-acara adat dan hari besar masyarakat Cianjur.',
    imagePath: 'assets/images/laksa.jpg',
    rating: 4.7,
    nutrisi:
        const NutrisiModel(kalori: 320, protein: 15, karbo: 42, lemak: 11, serat: 2),
  ),
  KulinerModel(
    id: 8,
    nama: 'Ikan Bakar Cianjur',
    kategori: 'Makanan Utama',
    deskripsi:
        'Ikan segar dibakar dengan bumbu khas Cianjur, disajikan bersama sambal dan lalapan segar.',
    sejarah:
        'Ikan Bakar Cianjur memanfaatkan ikan mas dan nila segar dari empang-empang yang melimpah di Cianjur. Bumbu bakarnya yang khas menggunakan rempah lokal termasuk kencur dan daun kemangi, menghasilkan aroma yang menggugah selera. Tradisi membakar ikan dengan cara ini sudah ada sejak ratusan tahun lalu.',
    imagePath: 'assets/images/ikan_bakar.jpg',
    rating: 4.8,
    nutrisi:
        const NutrisiModel(kalori: 260, protein: 28, karbo: 4, lemak: 14, serat: 1),
  ),
  KulinerModel(
    id: 9,
    nama: 'Pepes Ikan Mas',
    kategori: 'Makanan Utama',
    deskripsi:
        'Ikan mas berbumbu rempah dibungkus daun pisang lalu dikukus dan dibakar, khas masakan Sunda.',
    sejarah:
        'Pepes adalah teknik memasak tradisional Sunda yang membungkus bahan makanan dalam daun pisang sebelum dikukus atau dibakar. Pepes Ikan Mas Cianjur menggunakan ikan mas segar dari kolam setempat dengan bumbu lengkap termasuk kemangi, cabai, dan rempah pilihan. Cara memasak ini menghasilkan hidangan yang harum dan lezat.',
    imagePath: 'assets/images/pepes_ikan_mas.jpg',
    rating: 4.6,
    nutrisi:
        const NutrisiModel(kalori: 230, protein: 26, karbo: 5, lemak: 12, serat: 2),
  ),
  KulinerModel(
    id: 10,
    nama: 'Sambel Hejo',
    kategori: 'Makanan Utama',
    deskripsi:
        'Sambal hijau segar dan pedas dari cabai hijau dengan bumbu tradisional khas Cianjur.',
    sejarah:
        'Sambel Hejo atau Sambal Hijau adalah condiment wajib dalam masakan Sunda-Cianjur. Dibuat dari cabai hijau yang diuleg kasar dengan tomat hijau, bawang, dan garam, sambal ini memiliki kesegaran yang berbeda dari sambal merah biasa. Di Cianjur, Sambel Hejo selalu hadir mendampingi nasi liwet dan lauk-pauk tradisional.',
    imagePath: 'assets/images/sambel_hejo.jpg',
    rating: 4.5,
    nutrisi: const NutrisiModel(kalori: 45, protein: 1, karbo: 8, lemak: 2, serat: 2),
  ),
  KulinerModel(
    id: 11,
    nama: 'Kupat Tahu Kadupandak',
    kategori: 'Makanan Utama',
    deskripsi:
        'Ketupat dan tahu disiram saus kacang khas Kadupandak Cianjur, lengkap dengan tauge dan kerupuk.',
    sejarah:
        'Kupat Tahu Kadupandak berasal dari kecamatan Kadupandak di Cianjur Selatan. Berbeda dengan kupat tahu dari daerah lain, versi Kadupandak memiliki saus kacang yang lebih encer namun kaya rasa dengan tambahan petis yang memberikan aroma khas. Hidangan ini menjadi kebanggaan kuliner Cianjur bagian selatan.',
    imagePath: 'assets/images/kupat_tahu.jpeg',
    rating: 4.7,
    nutrisi:
        const NutrisiModel(kalori: 340, protein: 14, karbo: 48, lemak: 12, serat: 3),
  ),
  KulinerModel(
    id: 12,
    nama: 'Nasi Liwet Khas Cianjur',
    kategori: 'Makanan Utama',
    deskripsi:
        'Nasi dimasak dengan santan dan rempah pilihan, hidangan utama ikonik dari tanah Cianjur.',
    sejarah:
        'Nasi Liwet Cianjur adalah salah satu kuliner paling terkenal dari Jawa Barat. Dimasak dalam periuk tanah liat dengan santan, serai, daun salam, dan rempah pilihan, menghasilkan nasi yang wangi dan gurih. Tradisi memasak nasi liwet untuk acara keluarga dan pesta sudah berlangsung ratusan tahun di Cianjur.',
    imagePath: 'assets/images/nasi_liwet.jpg',
    rating: 4.9,
    nutrisi:
        const NutrisiModel(kalori: 350, protein: 6, karbo: 65, lemak: 9, serat: 1),
  ),
  KulinerModel(
    id: 13,
    nama: 'Mie Ayam Coet',
    kategori: 'Makanan Utama',
    deskripsi:
        'Mie ayam disajikan dalam cobek (coet) dengan kuah kaldu gurih khas Cianjur yang otentik.',
    sejarah:
        'Mie Ayam Coet adalah inovasi kuliner unik dari Cianjur yang menyajikan mie ayam dalam cobek batu tradisional. Penyajian dalam coet (cobek dalam bahasa Sunda) menjaga mie tetap hangat lebih lama. Warung Mie Ayam Coet pertama berdiri di pusat kota Cianjur dan kini menjadi kuliner yang banyak dicari wisatawan.',
    imagePath: 'assets/images/mie_ayam_coet.jpg',
    rating: 4.6,
    nutrisi:
        const NutrisiModel(kalori: 390, protein: 20, karbo: 52, lemak: 13, serat: 2),
  ),
  KulinerModel(
    id: 14,
    nama: 'Pesmol Ikan Khas Cianjur',
    kategori: 'Makanan Utama',
    deskripsi:
        'Ikan dimasak bumbu pesmol kuning cerah, kaya rempah dengan cita rasa khas Cianjur.',
    sejarah:
        'Pesmol adalah masakan khas Sunda yang menggunakan bumbu kuning dari kunyit, jahe, dan berbagai rempah. Di Cianjur, Pesmol Ikan biasanya menggunakan ikan mas atau gurame segar dari kolam lokal. Warna kuning cerimnya yang khas dan aroma rempah yang kuat menjadikan Pesmol sebagai hidangan istimewa dalam berbagai acara adat.',
    imagePath: 'assets/images/pesmol.jpg',
    rating: 4.7,
    nutrisi:
        const NutrisiModel(kalori: 245, protein: 25, karbo: 8, lemak: 13, serat: 2),
  ),

  // ── CAMILAN ─────────────────────────────────────
  KulinerModel(
    id: 15,
    nama: 'Manisan Cianjur',
    kategori: 'Camilan',
    deskripsi:
        'Aneka buah dimaniskan dengan gula, camilan legendaris dan oleh-oleh ikonik dari Cianjur.',
    sejarah:
        'Manisan Cianjur sudah ada sejak zaman Belanda dan merupakan salah satu produk kuliner tertua dari kota ini. Awalnya dibuat dari buah-buahan lokal seperti carica, kolang-kaling, dan pepaya yang direndam dalam larutan gula. Kawasan Jalan Slamet Riyadi di Cianjur hingga kini menjadi sentra penjualan manisan yang terkenal.',
    imagePath: 'assets/images/manisan.jpeg',
    rating: 4.6,
    nutrisi:
        const NutrisiModel(kalori: 160, protein: 1, karbo: 40, lemak: 0, serat: 2),
  ),
  KulinerModel(
    id: 16,
    nama: 'Roti Tan Keng Cu',
    kategori: 'Camilan',
    deskripsi:
        'Roti jadul legendaris Cianjur yang sudah ada sejak puluhan tahun, lembut dan khas.',
    sejarah:
        'Roti Tan Keng Cu adalah roti legendaris yang telah berdiri sejak tahun 1930-an di Cianjur. Didirikan oleh seorang warga Tionghoa bernama Tan Keng Cu, toko roti ini telah melewati berbagai era sejarah Indonesia. Resep aslinya yang tidak pernah berubah menjadikan roti ini tetap memiliki penggemar setia hingga generasi ketiga.',
    imagePath: 'assets/images/roti_tan_keng_cu.jpg',
    rating: 4.8,
    nutrisi:
        const NutrisiModel(kalori: 240, protein: 7, karbo: 38, lemak: 8, serat: 1),
  ),
  KulinerModel(
    id: 17,
    nama: 'Marici Putu Mayang',
    kategori: 'Camilan',
    deskripsi:
        'Kue tradisional berbentuk jaring dari tepung beras dengan saus kinca gula merah manis legit.',
    sejarah:
        'Putu Mayang adalah kue tradisional yang populer di Cianjur dan sekitarnya. Dibuat dari tepung beras yang dicetak berbentuk jaring atau mawar, kemudian disajikan dengan kinca yaitu saus gula merah yang kental. Di Cianjur, Putu Mayang sering hadir dalam acara syukuran dan upacara adat sebagai simbol kebersamaan.',
    imagePath: 'assets/images/putu_mayang.jpg',
    rating: 4.5,
    nutrisi:
        const NutrisiModel(kalori: 200, protein: 3, karbo: 44, lemak: 2, serat: 1),
  ),
  KulinerModel(
    id: 18,
    nama: 'Kue Ali',
    kategori: 'Camilan',
    deskripsi:
        'Kue tradisional khas Cianjur dengan tekstur unik dan rasa manis, warisan kuliner daerah.',
    sejarah:
        'Kue Ali adalah kue tradisional yang unik dari Cianjur, konon dinamai dari nama pembuatnya yang pertama. Dibuat dari bahan-bahan lokal dengan teknik pembuatan yang diwariskan turun-temurun. Teksturnya yang khas dan rasanya yang autentik menjadikan Kue Ali sebagai salah satu warisan kuliner yang terus dilestarikan.',
    imagePath: 'assets/images/kue_ali.jpg',
    rating: 4.4,
    nutrisi:
        const NutrisiModel(kalori: 185, protein: 3, karbo: 36, lemak: 4, serat: 1),
  ),

  // ── OLEH-OLEH ───────────────────────────────────
  KulinerModel(
    id: 19,
    nama: 'Dodol Cianjur',
    kategori: 'Oleh-oleh',
    deskripsi:
        'Kue kenyal manis dari beras ketan dan gula merah, oleh-oleh khas Cianjur paling dicari.',
    sejarah:
        'Dodol Cianjur telah menjadi oleh-oleh wajib dari Cianjur sejak ratusan tahun lalu. Proses pembuatannya yang memakan waktu berjam-jam dengan pengadukan terus-menerus di atas tungku kayu bakar menghasilkan dodol dengan tekstur yang sempurna. Industri dodol di Cianjur telah menjadi penopang ekonomi banyak keluarga pengrajin.',
    imagePath: 'assets/images/dodol.jpg',
    rating: 4.7,
    nutrisi:
        const NutrisiModel(kalori: 320, protein: 3, karbo: 72, lemak: 6, serat: 1),
  ),
  KulinerModel(
    id: 20,
    nama: 'Rengginang Cianjur',
    kategori: 'Oleh-oleh',
    deskripsi:
        'Kerupuk beras ketan bundar yang renyah dan gurih, oleh-oleh legendaris dari Cianjur.',
    sejarah:
        'Rengginang adalah kerupuk tradisional dari beras ketan yang telah menjadi bagian dari budaya kuliner Cianjur. Proses pembuatannya melibatkan pengeringan nasi ketan di bawah sinar matahari sebelum digoreng. Rengginang Cianjur dikenal memiliki cita rasa gurih yang khas dan tekstur yang renyah sempurna.',
    imagePath: 'assets/images/rengginang.jpg',
    rating: 4.6,
    nutrisi:
        const NutrisiModel(kalori: 380, protein: 5, karbo: 82, lemak: 4, serat: 1),
  ),
  KulinerModel(
    id: 21,
    nama: 'Opak Cianjur',
    kategori: 'Oleh-oleh',
    deskripsi:
        'Kerupuk tipis dari singkong yang renyah, camilan tradisional sekaligus oleh-oleh khas Cianjur.',
    sejarah:
        'Opak adalah kerupuk tradisional berbahan singkong yang tipis dan renyah. Di Cianjur, opak dibuat dengan cara tradisional yaitu adonan singkong yang dibumbui kemudian dijemur dan dipanggang di atas bara api. Proses pembuatan yang masih manual ini menghasilkan opak dengan cita rasa autentik yang sulit ditiru produksi mesin.',
    imagePath: 'assets/images/opak.jpg',
    rating: 4.5,
    nutrisi:
        const NutrisiModel(kalori: 350, protein: 2, karbo: 78, lemak: 3, serat: 2),
  ),
  KulinerModel(
    id: 22,
    nama: 'Kue Mochi Cianjur',
    kategori: 'Oleh-oleh',
    deskripsi:
        'Kue mochi kenyal berisi kacang tanah sangrai, oleh-oleh favorit yang wajib dibawa dari Cianjur.',
    sejarah:
        'Mochi Cianjur terinspirasi dari mochi Jepang namun telah mengalami adaptasi lokal dengan isian kacang tanah sangrai yang gurih manis. Industri mochi di Cianjur berkembang pesat dan kini terdapat puluhan produsen mochi di kota ini. Teksturnya yang kenyal dan isian yang melimpah menjadikan Mochi Cianjur berbeda dari mochi daerah lain.',
    imagePath: 'assets/images/mochi.jpg',
    rating: 4.8,
    nutrisi:
        const NutrisiModel(kalori: 290, protein: 6, karbo: 48, lemak: 9, serat: 2),
  ),
  KulinerModel(
    id: 23,
    nama: 'Keripik Singkong Cianjur',
    kategori: 'Oleh-oleh',
    deskripsi:
        'Keripik singkong tipis dan renyah berbagai rasa, produksi rumahan khas Cianjur.',
    sejarah:
        'Keripik Singkong Cianjur memanfaatkan hasil pertanian singkong yang melimpah di daerah ini. Dibuat secara rumahan oleh para pengrajin dengan cara mengiris tipis singkong segar lalu menggorengnya hingga renyah. Berbagai varian rasa dari original, pedas, hingga keju menjadikan keripik ini oleh-oleh populer bagi wisatawan.',
    imagePath: 'assets/images/keripik_singkong.png',
    rating: 4.5,
    nutrisi:
        const NutrisiModel(kalori: 420, protein: 3, karbo: 68, lemak: 16, serat: 3),
  ),
  KulinerModel(
    id: 24,
    nama: 'Sale Pisang Khas Cianjur',
    kategori: 'Oleh-oleh',
    deskripsi:
        'Pisang dikeringkan cara tradisional menghasilkan camilan manis legit khas Cianjur.',
    sejarah:
        'Sale Pisang Cianjur dibuat dari pisang ambon atau pisang raja yang dikeringkan dengan cara tradisional di bawah sinar matahari selama beberapa hari. Proses pengeringan alami ini menghasilkan sale dengan rasa yang lebih manis dan aroma yang lebih harum dibanding yang dibuat dengan pengering mesin. Sale Pisang menjadi salah satu produk unggulan agrowisata Cianjur.',
    imagePath: 'assets/images/sale_pisang.jpg',
    rating: 4.5,
    nutrisi:
        const NutrisiModel(kalori: 280, protein: 2, karbo: 72, lemak: 1, serat: 4),
  ),
];
