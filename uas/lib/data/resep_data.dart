class BahanModel {
  final String nama;
  final String jumlah;
  const BahanModel({required this.nama, required this.jumlah});
}

class LangkahModel {
  final int nomor;
  final String judul;
  final String deskripsi;
  const LangkahModel({
    required this.nomor,
    required this.judul,
    required this.deskripsi,
  });
}

class ResepModel {
  final int kulinerID;
  final String waktuMasak;
  final String porsi;
  final List<BahanModel> bahan;
  final List<LangkahModel> langkah;
  const ResepModel({
    required this.kulinerID,
    required this.waktuMasak,
    required this.porsi,
    required this.bahan,
    required this.langkah,
  });
}

final List<ResepModel> daftarResep = [

  // ── ID 4: Geco (Toge & Tauco) ─────────────────
  const ResepModel(
    kulinerID: 4,
    waktuMasak: '20 Menit',
    porsi: '2 Porsi',
    bahan: [
      BahanModel(nama: 'Tauge', jumlah: '300 gr'),
      BahanModel(nama: 'Tauco', jumlah: '3 sdm'),
      BahanModel(nama: 'Bawang Merah', jumlah: '3 Siung'),
      BahanModel(nama: 'Bawang Putih', jumlah: '3 Siung'),
      BahanModel(nama: 'Cabe Hijau', jumlah: '2 Buah'),
      BahanModel(nama: 'Cabe Merah', jumlah: '2 Buah'),
      BahanModel(nama: 'Daun Bawang', jumlah: '1 Batang'),
      BahanModel(nama: 'Gula Pasir', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Minyak Goreng', jumlah: 'Secukupnya'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Persiapan Bahan',
        deskripsi:
            'Cuci bersih tauge dan semua bumbu. Cincang halus bawang merah dan bawang putih. Potong serong cabe merah, cabe hijau, dan daun bawang. Sisihkan.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Menumis Bumbu',
        deskripsi:
            'Panaskan minyak dalam wajan. Tumis bawang merah dan bawang putih hingga harum. Masukkan cabe merah dan cabe hijau, aduk rata. Tambahkan tauco, aduk rata.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Memasak Tauge',
        deskripsi:
            'Tambahkan air dan gula pasir, aduk rata. Masukkan tauge dan daun bawang. Masak dengan api kecil hingga matang. Koreksi rasa.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Penyajian',
        deskripsi:
            'Angkat Geco Cianjur dan letakkan di piring saji. Bisa dinikmati dengan atau tanpa nasi. Selamat mencoba!',
      ),
    ],
  ),

  // ── ID 3: Ikan Masak Tauco ────────────────────
  const ResepModel(
    kulinerID: 3,
    waktuMasak: '45 Menit',
    porsi: '4 Porsi',
    bahan: [
      BahanModel(nama: 'Ikan (Selar/Ikan pilihan)', jumlah: '1 Kg'),
      BahanModel(nama: 'Bawang Merah (iris)', jumlah: '10 Buah'),
      BahanModel(nama: 'Bawang Putih (iris)', jumlah: '6 Buah'),
      BahanModel(nama: 'Tomat Hijau (iris)', jumlah: '2 Buah'),
      BahanModel(nama: 'Tomat Merah (iris)', jumlah: '2 Buah'),
      BahanModel(nama: 'Lengkuas (geprek)', jumlah: '3 Ruas'),
      BahanModel(nama: 'Jahe (geprek)', jumlah: '2 Ruas'),
      BahanModel(nama: 'Serai (geprek)', jumlah: '2 Batang'),
      BahanModel(nama: 'Tauco', jumlah: '3 Bungkus'),
      BahanModel(nama: 'Daun Salam', jumlah: '3 Lembar'),
      BahanModel(nama: 'Daun Jeruk', jumlah: '3 Lembar'),
      BahanModel(nama: 'Kecap Manis', jumlah: '3 sdm'),
      BahanModel(nama: 'Gula & Penyedap', jumlah: 'Secukupnya'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Persiapan Ikan',
        deskripsi:
            'Siapkan semua bahan, cuci bersih dan iris sesuai petunjuk. Goreng ikan terlebih dahulu hingga matang kecoklatan, sisihkan.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Menumis Bumbu',
        deskripsi:
            'Panaskan minyak sisa menggoreng ikan. Masukkan bawang merah, bawang putih, daun salam, daun jeruk, lengkuas, jahe, dan serai. Tumis hingga harum dan wangi.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Memasak Bumbu',
        deskripsi:
            'Masukkan tauco, kecap manis, penyedap rasa, dan gula putih. Aduk rata. Ingat jangan terlalu banyak penyedap karena tauco sudah asin.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Memasak Ikan',
        deskripsi:
            'Masukkan ikan goreng ke dalam bumbu, aduk perlahan agar bumbu meresap dan tercampur rata dengan ikan.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Penyajian',
        deskripsi:
            'Angkat dan sajikan ikan masak tauco bersama nasi putih hangat. Nikmati selagi panas!',
      ),
    ],
  ),

  // ── ID 5: Bubur Ayam Cianjur ──────────────────
  const ResepModel(
    kulinerID: 5,
    waktuMasak: '1 Jam',
    porsi: '3 Porsi',
    bahan: [
      BahanModel(nama: 'Nasi (bisa nasi sisa)', jumlah: '2 Piring'),
      BahanModel(nama: 'Paha Ayam', jumlah: '2 Buah'),
      BahanModel(nama: 'Daun Salam', jumlah: '2 Lembar'),
      BahanModel(nama: 'Lengkuas', jumlah: '2 Ruas'),
      BahanModel(nama: 'Ati Ampela', jumlah: '5 Pasang'),
      BahanModel(nama: 'Bawang Merah', jumlah: '4 Siung'),
      BahanModel(nama: 'Bawang Putih', jumlah: '3 Siung'),
      BahanModel(nama: 'Kemiri', jumlah: '2 Butir'),
      BahanModel(nama: 'Kunyit', jumlah: '2 Ruas'),
      BahanModel(nama: 'Jahe', jumlah: '1 Ruas'),
      BahanModel(nama: 'Serai', jumlah: '1 Batang'),
      BahanModel(nama: 'Daun Bawang', jumlah: '5 Batang'),
      BahanModel(nama: 'Kerupuk, Seledri, Telur Rebus', jumlah: 'Pelengkap'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Membuat Bubur',
        deskripsi:
            'Rebus air bersama daun salam dan lengkuas. Masukkan garam dan ayam, masak dengan api sedang hingga ayam matang dan mengeluarkan kaldu.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Menyuwir Ayam',
        deskripsi:
            'Angkat ayam, pisahkan daging dari tulang. Kembalikan tulang ke air rebusan untuk menambah kaldu. Suwir-suwir daging ayam, sisihkan.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Memasak Bubur',
        deskripsi:
            'Masukkan nasi ke dalam panci berisi kaldu. Masak sambil sesekali diaduk dengan api kecil hingga menjadi bubur. Tambahkan air jika terlalu kental. Bumbui dengan garam dan kaldu bubuk.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Membuat Kuah Kuning',
        deskripsi:
            'Haluskan bawang merah, bawang putih, dan kemiri. Tumis bersama jahe, lengkuas, dan daun salam hingga harum. Tuang air, beri bumbu, masukkan ati ampela. Masak hingga matang, matikan api dan masukkan daun bawang.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Penyajian',
        deskripsi:
            'Sajikan bubur dengan kuah kuning, ayam suwir, kerupuk aci, seledri iris, bawang goreng, sambal rebus, dan telur rebus. Nikmati selagi hangat!',
      ),
    ],
  ),

  // ── ID 6: Sate Maranggi Cianjur ───────────────
  const ResepModel(
    kulinerID: 6,
    waktuMasak: '45 Menit',
    porsi: '4 Porsi',
    bahan: [
      BahanModel(nama: 'Daging Sapi Has Dalam', jumlah: '500 gr'),
      BahanModel(nama: 'Kecap Manis', jumlah: '4 sdm'),
      BahanModel(nama: 'Air Asam Jawa', jumlah: '2 sdm'),
      BahanModel(nama: 'Bawang Merah (bumbu halus)', jumlah: '10 Butir'),
      BahanModel(nama: 'Bawang Putih (bumbu halus)', jumlah: '5 Siung'),
      BahanModel(nama: 'Lengkuas Muda (bumbu halus)', jumlah: '2 Ruas'),
      BahanModel(nama: 'Jahe (bumbu halus)', jumlah: '1 Ruas'),
      BahanModel(nama: 'Ketumbar Sangrai', jumlah: '1 sdm'),
      BahanModel(nama: 'Jinten Sangrai', jumlah: '1/2 sdt'),
      BahanModel(nama: 'Gula Merah', jumlah: '1 sdm'),
      BahanModel(nama: 'Mentega/Margarin (olesan)', jumlah: '2 sdm'),
      BahanModel(nama: 'Garam & Lada Bubuk', jumlah: 'Secukupnya'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Persiapan Daging',
        deskripsi:
            'Keringkan daging dengan tisu dapur. Potong daging miring agak melebar membelah serat agar cepat empuk. Jangan terlalu tipis agar tidak kering saat dibakar. Masukkan dalam wadah.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Marinasi',
        deskripsi:
            'Tambahkan bumbu halus (bawang merah, bawang putih, lengkuas, jahe, ketumbar, jinten, gula merah), garam, lada bubuk, air asam jawa, dan kecap manis. Aduk rata, marinasi dalam kulkas minimal 1 jam agar bumbu meresap.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Menusuk Sate',
        deskripsi:
            'Setelah 1 jam, tusuk daging dengan tusuk sate. Jika membakar di atas bara api, rendam tusuk sate dalam air terlebih dahulu agar tidak cepat terbakar.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Membakar Sate',
        deskripsi:
            'Bakar sate di atas bara api atau grill pan. Ketika setengah matang, olesi dengan campuran mentega leleh, kecap manis, lada, dan perasan jeruk limau. Bakar kedua sisi hingga matang.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Membuat Sambal',
        deskripsi:
            'Sambal tomat: ulek kasar cabe rawit, bawang merah, dan tomat, bumbui gula, garam, dan perasan jeruk limau. Sambal kecap: campur cabe rawit iris, bawang merah, bawang putih cincang, tomat dadu, kecap manis, dan perasan jeruk limau.',
      ),
      LangkahModel(
        nomor: 6,
        judul: 'Penyajian',
        deskripsi:
            'Sajikan sate maranggi dengan lontong atau nasi putih hangat, sambal tomat, sambal kecap, dan acar. Nikmati selagi hangat!',
      ),
    ],
  ),

  // ── ID 8: Ikan Bakar Cianjur ──────────────────
  const ResepModel(
    kulinerID: 8,
    waktuMasak: '4 Jam',
    porsi: '2 Porsi',
    bahan: [
      BahanModel(nama: 'Ikan Gurame', jumlah: '1 Kg'),
      BahanModel(nama: 'Jeruk Nipis', jumlah: '1 Buah'),
      BahanModel(nama: 'Serai', jumlah: '1 Batang'),
      BahanModel(nama: 'Bawang Merah', jumlah: '7 Siung'),
      BahanModel(nama: 'Bawang Putih', jumlah: '4 Siung'),
      BahanModel(nama: 'Cabe Merah Keriting', jumlah: '9 Buah'),
      BahanModel(nama: 'Cabe Rawit Merah', jumlah: '10 Buah'),
      BahanModel(nama: 'Ketumbar', jumlah: '2 sdt'),
      BahanModel(nama: 'Jahe (bakar sebentar)', jumlah: '3 cm'),
      BahanModel(nama: 'Air Asam Jawa', jumlah: '3 sdm'),
      BahanModel(nama: 'Garam', jumlah: '1 sdt'),
      BahanModel(nama: 'Kecap Manis', jumlah: '6-7 sdm'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Persiapan Ikan',
        deskripsi:
            'Cuci bersih ikan Gurame, belah menjadi 2 bagian tapi tidak terputus. Kucuri dengan perasan jeruk nipis, diamkan 15 menit lalu bilas kembali hingga bersih.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Menumis Bumbu',
        deskripsi:
            'Tumis bumbu halus (bawang merah, bawang putih, cabai, jahe, ketumbar) bersama serai hingga wangi dan matang sempurna.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Membuat Bumbu Oles',
        deskripsi:
            'Tambahkan air asam jawa ke dalam tumisan bumbu, aduk rata dan masak sebentar. Matikan api, tambahkan garam dan kecap manis, aduk rata.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Marinasi Ikan',
        deskripsi:
            'Oleskan bumbu secara merata ke seluruh bagian ikan, depan dan belakang. Diamkan agar bumbu meresap.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Membakar Ikan',
        deskripsi:
            'Bakar ikan di atas bara api sambil dibolak-balik. Oles bumbu sebanyak 3 kali agar bumbu semakin meresap dan harum.',
      ),
      LangkahModel(
        nomor: 6,
        judul: 'Penyajian',
        deskripsi:
            'Angkat ikan yang sudah matang, sajikan dengan lalapan segar dan sambal kecap. Selamat menikmati!',
      ),
    ],
  ),

  // ── ID 12: Nasi Liwet Khas Cianjur ────────────
  const ResepModel(
    kulinerID: 12,
    waktuMasak: '1 Jam',
    porsi: '6 Porsi',
    bahan: [
      BahanModel(nama: 'Beras', jumlah: '500 gr'),
      BahanModel(nama: 'Santan Kental', jumlah: '400 ml'),
      BahanModel(nama: 'Serai', jumlah: '2 Batang'),
      BahanModel(nama: 'Daun Salam', jumlah: '3 Lembar'),
      BahanModel(nama: 'Bawang Merah', jumlah: '5 Siung'),
      BahanModel(nama: 'Bawang Putih', jumlah: '3 Siung'),
      BahanModel(nama: 'Daun Pandan', jumlah: '2 Lembar'),
      BahanModel(nama: 'Garam', jumlah: '1.5 sdt'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Cuci Beras',
        deskripsi:
            'Cuci beras hingga bersih dan tiriskan. Iris tipis bawang merah dan bawang putih.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Tumis Bumbu',
        deskripsi:
            'Tumis bawang merah dan bawang putih hingga harum. Masukkan serai yang sudah dimemarkan, daun salam, dan daun pandan.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Masak Nasi',
        deskripsi:
            'Masukkan beras, tuangkan santan dan air secukupnya. Tambahkan garam, aduk rata. Masak hingga santan terserap sempurna.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Kukus Nasi',
        deskripsi:
            'Pindahkan ke dandang atau rice cooker, kukus selama 30 menit hingga nasi matang sempurna dan wangi.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Penyajian',
        deskripsi:
            'Sajikan nasi liwet dengan lauk seperti ayam goreng, tahu, tempe, dan sambal. Nikmati bersama keluarga.',
      ),
    ],
  ),

  // ── ID 9: Pepes Ikan Mas ──────────────────────
  const ResepModel(
    kulinerID: 9,
    waktuMasak: '1 Jam',
    porsi: '2 Porsi',
    bahan: [
      BahanModel(nama: 'Ikan Mas', jumlah: '2 Ekor'),
      BahanModel(nama: 'Kemangi', jumlah: '1 Genggam'),
      BahanModel(nama: 'Serai', jumlah: '2 Batang'),
      BahanModel(nama: 'Daun Salam', jumlah: '1 Genggam'),
      BahanModel(nama: 'Tomat Cherry Kuning', jumlah: '8 Buah'),
      BahanModel(nama: 'Cabe Rawit', jumlah: '10 Buah'),
      BahanModel(nama: 'Bawang Merah (bumbu halus)', jumlah: '10 Siung'),
      BahanModel(nama: 'Bawang Putih (bumbu halus)', jumlah: '5 Siung'),
      BahanModel(nama: 'Kemiri (bumbu halus)', jumlah: '5 Biji'),
      BahanModel(nama: 'Jahe (bumbu halus)', jumlah: '1 Ruas'),
      BahanModel(nama: 'Kunyit (bumbu halus)', jumlah: '1 Ruas'),
      BahanModel(nama: 'Cabe Keriting Merah', jumlah: '6 Buah'),
      BahanModel(nama: 'Daun Pisang', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Garam', jumlah: '1 sdm'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Membuat Bumbu Halus',
        deskripsi:
            'Siapkan semua bahan. Haluskan bawang merah, bawang putih, kunyit, jahe, kemiri, cabe keriting, cabe rawit, dan garam hingga benar-benar halus.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Marinasi & Membungkus',
        deskripsi:
            'Marinasi ikan mas dengan bumbu halus hingga rata. Siapkan daun pisang untuk membungkus. Letakkan ikan di atas daun, tambahkan kemangi, serai, daun salam, tomat cherry, dan cabe rawit. Bungkus rapat.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Mengukus',
        deskripsi:
            'Kukus pepes dengan api kecil hingga matang. Kukus hingga 3 jam agar tulang ikan menjadi lunak dan bumbu benar-benar meresap.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Membakar & Penyajian',
        deskripsi:
            'Angkat dari kukusan lalu bakar sebentar di atas teflon atau bara api hingga daun pisang gosong ringan dan harum. Angkat dan sajikan.',
      ),
    ],
  ),

  // ── ID 14: Pesmol Ikan Khas Cianjur ──────────
  const ResepModel(
    kulinerID: 14,
    waktuMasak: '40 Menit',
    porsi: '3 Porsi',
    bahan: [
      BahanModel(nama: 'Ikan Gurame (±800gr)', jumlah: '1 Ekor'),
      BahanModel(nama: 'Minyak Goreng', jumlah: '500 ml'),
      BahanModel(nama: 'Jeruk Nipis', jumlah: '1 Buah'),
      BahanModel(nama: 'Air', jumlah: '300 ml'),
      BahanModel(nama: 'Lengkuas (geprek)', jumlah: '3 cm'),
      BahanModel(nama: 'Serai (geprek)', jumlah: '1 Batang'),
      BahanModel(nama: 'Daun Salam', jumlah: '2 Lembar'),
      BahanModel(nama: 'Cabe Rawit Merah', jumlah: '6 Buah'),
      BahanModel(nama: 'Tomat', jumlah: '1 Buah'),
      BahanModel(nama: 'Bawang Merah (bumbu halus)', jumlah: '6 Buah'),
      BahanModel(nama: 'Bawang Putih (bumbu halus)', jumlah: '3 Buah'),
      BahanModel(nama: 'Kemiri Sangrai (bumbu halus)', jumlah: '4 Buah'),
      BahanModel(nama: 'Kunyit Bakar (bumbu halus)', jumlah: '1 Ruas'),
      BahanModel(nama: 'Jahe (bumbu halus)', jumlah: '3 cm'),
      BahanModel(nama: 'Ketumbar', jumlah: '1 sdt'),
      BahanModel(nama: 'Garam & Gula', jumlah: 'Secukupnya'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Persiapan Ikan',
        deskripsi:
            'Cuci bersih gurame lalu kucuri dengan air jeruk nipis dan sedikit garam. Diamkan 10 menit lalu cuci kembali hingga bersih.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Menggoreng Ikan',
        deskripsi:
            'Potong ikan menjadi 4 bagian. Goreng dalam minyak panas hingga matang kecoklatan. Angkat dan tiriskan.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Menumis Bumbu',
        deskripsi:
            'Tumis bumbu halus bersama lengkuas, serai, dan daun salam hingga kuning keemasan dan harum. Tuang air ±300ml, biarkan hingga mendidih.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Memasak Pesmol',
        deskripsi:
            'Setelah mendidih, masukkan ikan goreng, aduk rata. Masukkan tomat dan cabe rawit merah, aduk sebentar. Koreksi rasa dengan garam dan gula.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Penyajian',
        deskripsi:
            'Pesmol gurame siap dinikmati bersama nasi putih hangat.',
      ),
    ],
  ),

  // ── ID 10: Sambel Hejo ────────────────────────
  const ResepModel(
    kulinerID: 10,
    waktuMasak: '20 Menit',
    porsi: '1 Toples',
    bahan: [
      BahanModel(nama: 'Cabe Hijau Keriting', jumlah: '150 gr'),
      BahanModel(nama: 'Tomat Hijau (kecil)', jumlah: '5 Buah'),
      BahanModel(nama: 'Bawang Merah', jumlah: '5 Siung'),
      BahanModel(nama: 'Minyak Sayur Panas', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Garam', jumlah: 'Secukupnya'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Merebus Bahan',
        deskripsi:
            'Cuci bersih cabai hijau, bawang merah, dan tomat hijau. Rebus semua bahan kurang lebih 15 menit hingga lunak.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Menggiling Sambal',
        deskripsi:
            'Tiriskan bahan yang sudah direbus. Giling atau ulek halus, tambahkan garam secukupnya sesuai selera.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Penyajian',
        deskripsi:
            'Setelah halus, siram sambal dengan minyak sayur panas. Aduk rata. Simpan dalam toples sebagai stok. Sambel hejo siap disajikan bersama nasi liwet dan lauk.',
      ),
    ],
  ),

  // ── ID 13: Mie Ayam Coet ──────────────────────
  const ResepModel(
    kulinerID: 13,
    waktuMasak: '45 Menit',
    porsi: '2 Porsi',
    bahan: [
      BahanModel(nama: 'Mie Telur Basah/Keriting', jumlah: '200 gr'),
      BahanModel(nama: 'Dada Ayam (potong dadu)', jumlah: '200 gr'),
      BahanModel(nama: 'Daun Pisang (alas coet)', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Minyak Bawang', jumlah: '2 sdm'),
      BahanModel(nama: 'Bawang Merah (bumbu halus)', jumlah: '6 Siung'),
      BahanModel(nama: 'Bawang Putih (bumbu halus)', jumlah: '4 Siung'),
      BahanModel(nama: 'Kemiri Sangrai', jumlah: '3 Butir'),
      BahanModel(nama: 'Jahe & Kunyit', jumlah: '1 Ruas'),
      BahanModel(nama: 'Serai, Daun Jeruk, Daun Salam', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Kecap Manis & Saus Tiram', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Gula Jawa, Garam, Kaldu Jamur', jumlah: 'Secukupnya'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Menumis Bumbu',
        deskripsi:
            'Tumis bumbu halus (bawang merah, bawang putih, kemiri, jahe, kunyit) bersama serai, daun jeruk, dan daun salam hingga harum dan matang.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Memasak Ayam',
        deskripsi:
            'Masukkan potongan ayam, aduk hingga berubah warna. Tambahkan kecap manis, saus tiram, gula jawa, garam, dan kaldu jamur. Aduk rata.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Mengungkep Ayam',
        deskripsi:
            'Tambahkan sedikit air, masak hingga ayam empuk dan bumbu meresap serta menyusut. Koreksi rasa.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Menyiapkan Coet',
        deskripsi:
            'Panaskan cobek (coet) di atas kompor. Lapisi dengan daun pisang yang sudah diolesi sedikit minyak. Tuang minyak bawang dan kecap asin ke dalam coet.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Penyajian',
        deskripsi:
            'Rebus mie sebentar lalu masukkan ke dalam coet. Tambahkan topping ayam di atasnya. Panggang sebentar di atas coet hingga beraroma harum. Sajikan langsung dalam coet.',
      ),
    ],
  ),

  // ── ID 11: Kupat Tahu Kadupandak ─────────────
  const ResepModel(
    kulinerID: 11,
    waktuMasak: '30 Menit',
    porsi: '4 Porsi',
    bahan: [
      BahanModel(nama: 'Ketupat', jumlah: '4-5 Buah'),
      BahanModel(nama: 'Tahu Kuning/Putih', jumlah: '4-6 Buah'),
      BahanModel(nama: 'Tauge', jumlah: '100 gr'),
      BahanModel(nama: 'Kol (iris halus)', jumlah: '100 gr'),
      BahanModel(nama: 'Mentimun (iris)', jumlah: '1 Buah'),
      BahanModel(nama: 'Kacang Tanah Goreng', jumlah: '100 gr'),
      BahanModel(nama: 'Bawang Putih', jumlah: '2-3 Siung'),
      BahanModel(nama: 'Cabe Rawit', jumlah: 'Sesuai Selera'),
      BahanModel(nama: 'Gula Merah', jumlah: '50-70 gr'),
      BahanModel(nama: 'Air Asam Jawa', jumlah: '1-2 sdm'),
      BahanModel(nama: 'Kecap Manis', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Kerupuk & Bawang Goreng', jumlah: 'Pelengkap'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Membuat Bumbu Kacang',
        deskripsi:
            'Haluskan kacang tanah goreng, bawang putih goreng, cabai, dan gula merah menggunakan blender atau ulekan. Tambahkan air asam jawa, garam, dan air hangat sedikit demi sedikit hingga kekentalan yang diinginkan.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Menggoreng Tahu',
        deskripsi:
            'Goreng tahu hingga berkulit kuning keemasan. Angkat, tiriskan, dan potong dadu.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Menyiapkan Pelengkap',
        deskripsi:
            'Blansir tauge dengan air panas sebentar. Iris kol halus dan mentimun tipis. Potong-potong ketupat sesuai selera.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Penyajian',
        deskripsi:
            'Susun ketupat, tahu goreng, tauge, kol, dan mentimun di piring saji. Siram dengan bumbu kacang kental. Tambahkan kecap manis, taburi bawang goreng, dan sajikan dengan kerupuk.',
      ),
    ],
  ),

  // ── ID 18: Kue Ali (Kue Cincin) ──────────────
  const ResepModel(
    kulinerID: 18,
    waktuMasak: '1 Jam',
    porsi: '15 pcs',
    bahan: [
      BahanModel(nama: 'Tepung Beras', jumlah: '125 gr'),
      BahanModel(nama: 'Gula Pasir Halus', jumlah: '40 gr'),
      BahanModel(nama: 'Kelapa Sangrai', jumlah: '25 gr'),
      BahanModel(nama: 'Garam', jumlah: '1/4 sdt'),
      BahanModel(nama: 'Gula Merah', jumlah: '50 gr'),
      BahanModel(nama: 'Air', jumlah: '125 ml'),
      BahanModel(nama: 'Daun Pandan', jumlah: '1 Lembar'),
      BahanModel(nama: 'Minyak Goreng', jumlah: 'Secukupnya'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Membuat Larutan Gula',
        deskripsi:
            'Rebus gula merah, air, dan daun pandan hingga gula larut dan agak mengental. Saring larutan gula merah.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Membuat Adonan',
        deskripsi:
            'Campur tepung beras, gula pasir halus, kelapa sangrai, dan garam. Aduk rata. Tuang larutan gula merah panas-panas ke dalam tepung, aduk rata hingga tercampur.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Mengistirahatkan Adonan',
        deskripsi:
            'Tutup adonan dengan plastik wrap dan diamkan semalaman agar tekstur lebih baik saat digoreng.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Menggoreng',
        deskripsi:
            'Panaskan minyak dengan api sedang. Olesi tangan dengan minyak agar tidak lengket. Bentuk adonan bulat dan lubangi bagian tengahnya. Goreng hingga matang kecoklatan.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Penyajian',
        deskripsi:
            'Angkat dan tiriskan kue ali/kue cincin. Sajikan selagi hangat atau simpan dalam wadah tertutup.',
      ),
    ],
  ),

  // ── ID 17: Marici Putu Mayang ─────────────────
  const ResepModel(
    kulinerID: 17,
    waktuMasak: '45 Menit',
    porsi: '15 pcs',
    bahan: [
      BahanModel(nama: 'Tepung Beras', jumlah: '150 gr'),
      BahanModel(nama: 'Tepung Tapioka', jumlah: '50 gr'),
      BahanModel(nama: 'Santan (+ air)', jumlah: '400 ml'),
      BahanModel(nama: 'Gula Pasir', jumlah: '1 sdm'),
      BahanModel(nama: 'Garam', jumlah: '1/4 sdt'),
      BahanModel(nama: 'Minyak', jumlah: '1 sdm'),
      BahanModel(nama: 'Pewarna Orange & Hijau', jumlah: '2 Tetes'),
      BahanModel(nama: 'Santan Kinca', jumlah: '300 ml'),
      BahanModel(nama: 'Gula Pasir (kinca)', jumlah: '50 gr'),
      BahanModel(nama: 'Gula Merah (kinca)', jumlah: '50 gr'),
      BahanModel(nama: 'Daun Pandan', jumlah: '1 Lembar'),
      BahanModel(nama: 'Daun Pisang', jumlah: 'Secukupnya'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Membuat Adonan',
        deskripsi:
            'Campurkan tepung beras, gula pasir, garam, dan santan. Masak dengan api kecil sambil terus diaduk hingga adonan matang, mengental, dan mengkilap.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Menambah Tapioka',
        deskripsi:
            'Tambahkan tepung tapioka ke dalam adonan panas, aduk rata. Tambahkan minyak, aduk hingga adonan cukup lentur dan mudah dibentuk.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Memberi Warna',
        deskripsi:
            'Bagi adonan menjadi 3 bagian. Beri pewarna orange pada satu bagian, hijau pada bagian kedua, dan biarkan satu bagian putih. Masukkan masing-masing ke dalam piping bag.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Mencetak Putu Mayang',
        deskripsi:
            'Siapkan potongan daun pisang, olesi tipis dengan minyak. Cetak adonan di atas daun pisang dengan gerakan melingkar membentuk jaring. Lakukan hingga adonan habis.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Membuat Kuah Kinca',
        deskripsi:
            'Campur santan, gula pasir, gula merah, dan daun pandan. Masak hingga gula larut dan kuah matang. Sajikan putu mayang dalam mangkok dan siram dengan kuah kinca.',
      ),
    ],
  ),

  // ── ID 1: Sayur Tauco ─────────────────────────
  const ResepModel(
    kulinerID: 1,
    waktuMasak: '30 Menit',
    porsi: '4 Porsi',
    bahan: [
      BahanModel(nama: 'Tauco Cianjur', jumlah: '3 sdm'),
      BahanModel(nama: 'Udang Kupas', jumlah: '100 gr'),
      BahanModel(nama: 'Tempe (potong dadu, goreng)', jumlah: '1 Papan'),
      BahanModel(nama: 'Tahu Putih/Kuning (goreng)', jumlah: '2 Buah'),
      BahanModel(nama: 'Cabai Hijau Keriting (iris)', jumlah: '5-10 Buah'),
      BahanModel(nama: 'Bawang Merah (iris)', jumlah: '5 Siung'),
      BahanModel(nama: 'Bawang Putih (iris)', jumlah: '3 Siung'),
      BahanModel(nama: 'Tomat Hijau', jumlah: '3 Buah'),
      BahanModel(nama: 'Daun Jeruk', jumlah: '3 Lembar'),
      BahanModel(nama: 'Lengkuas (geprek)', jumlah: '1 Ruas'),
      BahanModel(nama: 'Gula Merah/Pasir', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Air/Santan Encer', jumlah: 'Secukupnya'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Menumis Bumbu',
        deskripsi:
            'Panaskan minyak, tumis bawang merah, bawang putih, lengkuas, dan daun jeruk hingga harum dan layu.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Masukkan Tauco',
        deskripsi:
            'Masukkan tauco Cianjur dan cabai hijau. Tumis hingga tauco matang dan aromanya keluar.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Masukkan Bahan Utama',
        deskripsi:
            'Masukkan udang, tumis hingga berubah warna. Tambahkan tahu dan tempe yang sudah digoreng. Aduk rata.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Tambah Cairan & Bumbu',
        deskripsi:
            'Tuang air atau santan encer secukupnya. Masukkan tomat hijau. Tambahkan gula merah, koreksi rasa. Masak dengan api sedang hingga bumbu meresap.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Penyajian',
        deskripsi:
            'Angkat dan sajikan sayur tauco hangat bersama nasi liwet. Catatan: tauco sudah asin, jadi tambahkan garam hanya jika kurang asin.',
      ),
    ],
  ),

  // ── ID 2: Tahu Tauco ──────────────────────────
  const ResepModel(
    kulinerID: 2,
    waktuMasak: '25 Menit',
    porsi: '3 Porsi',
    bahan: [
      BahanModel(nama: 'Tahu Putih/Kuning', jumlah: '5-10 Buah'),
      BahanModel(nama: 'Tauco Cianjur', jumlah: '2-3 sdm'),
      BahanModel(nama: 'Bawang Merah (iris)', jumlah: '5 Siung'),
      BahanModel(nama: 'Bawang Putih (iris)', jumlah: '3 Siung'),
      BahanModel(nama: 'Cabai Hijau & Merah (iris)', jumlah: '3-5 Buah'),
      BahanModel(nama: 'Tomat', jumlah: '1 Buah'),
      BahanModel(nama: 'Daun Salam & Serai', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Lengkuas (geprek)', jumlah: '1 Ruas'),
      BahanModel(nama: 'Kecap Manis', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Gula Pasir', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Air', jumlah: '100 ml'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Menggoreng Tahu',
        deskripsi:
            'Potong tahu dadu atau segitiga lalu goreng hingga berkulit keemasan. Angkat dan tiriskan.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Menumis Bumbu',
        deskripsi:
            'Panaskan sedikit minyak, tumis bawang merah dan bawang putih hingga harum. Masukkan cabai, tomat, daun salam, serai, dan lengkuas. Aduk hingga layu.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Masukkan Tauco',
        deskripsi:
            'Tambahkan tauco ke dalam tumisan, aduk sebentar agar aromanya keluar dan matang.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Memasak',
        deskripsi:
            'Tuangkan air, bumbui dengan gula dan kecap manis. Koreksi rasa. Masukkan tahu goreng, masak hingga bumbu meresap dan air sedikit menyusut.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Penyajian',
        deskripsi:
            'Sajikan tahu tauco selagi hangat. Tauco sudah asin, tambahkan garam hanya jika diperlukan.',
      ),
    ],
  ),

  // ── ID 7: Laksa Cianjur ───────────────────────
  const ResepModel(
    kulinerID: 7,
    waktuMasak: '1 Jam',
    porsi: '4 Porsi',
    bahan: [
      BahanModel(nama: 'Lontong/Ketupat', jumlah: '4 Buah'),
      BahanModel(nama: 'Oncom', jumlah: '5 Potong'),
      BahanModel(nama: 'Tauge', jumlah: '500 gr'),
      BahanModel(nama: 'Bihun Jagung', jumlah: '4 Keping'),
      BahanModel(nama: 'Kemangi', jumlah: '2 Genggam'),
      BahanModel(nama: 'Ayam Goreng', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Bawang Merah (bumbu)', jumlah: '13 Siung'),
      BahanModel(nama: 'Bawang Putih (bumbu)', jumlah: '5 Siung'),
      BahanModel(nama: 'Kemiri (bumbu)', jumlah: '10 Butir'),
      BahanModel(nama: 'Santan Instan', jumlah: '2 Kotak'),
      BahanModel(nama: 'Serai', jumlah: '2 Batang'),
      BahanModel(nama: 'Kunyit Bubuk', jumlah: '2 Sachet'),
      BahanModel(nama: 'Daun Salam', jumlah: '5 Lembar'),
      BahanModel(nama: 'Lengkuas', jumlah: '3 Ruas'),
      BahanModel(nama: 'Garam, Gula, Kaldu Ayam', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Air', jumlah: '3 Liter'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Menumis Bumbu',
        deskripsi:
            'Tumis bawang merah, bawang putih, dan kemiri hingga wangi. Tambahkan kunyit bubuk, aduk rata. Masukkan lengkuas, daun salam, dan serai, tumis hingga benar-benar matang.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Mendidihkan Kuah',
        deskripsi:
            'Didihkan air sebanyak 3 liter, masukkan bumbu tumis. Tambahkan kaldu ayam, vetsin, gula pasir, dan garam sesuai selera.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Memasak Santan',
        deskripsi:
            'Masukkan santan kotak ke dalam kuah. Masak dengan api sedang sambil selalu diaduk agar santan tidak pecah hingga kuah matang dan harum.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Menyiapkan Pelengkap',
        deskripsi:
            'Rendam bihun jagung hingga lunak. Blansir tauge sebentar dengan air panas. Goreng oncom dan ayam hingga matang.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Penyajian',
        deskripsi:
            'Susun lontong, bihun, tauge, oncom, dan kemangi dalam piring. Siram dengan kuah laksa panas. Tambahkan ayam goreng dan kerupuk. Laksa Cianjur siap dihidangkan!',
      ),
    ],
  ),

  // ── ID 15: Manisan Cianjur ────────────────────
  const ResepModel(
    kulinerID: 15,
    waktuMasak: '2 Jam',
    porsi: '4 Porsi',
    bahan: [
      BahanModel(nama: 'Mangga Muda', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Gula Pasir', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Kapur Sirih', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Garam', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Vanili', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Cabe Merah (pewarna/hiasan)', jumlah: 'Secukupnya'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Persiapan Mangga',
        deskripsi:
            'Kupas mangga muda hingga bersih, lalu potong-potong sesuai selera.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Menghilangkan Getah',
        deskripsi:
            'Sebelum dicuci, aduk mangga dengan garam untuk menghilangkan getahnya.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Merendam',
        deskripsi:
            'Rendam mangga dalam larutan kapur sirih dan garam selama 1 jam agar tekstur mangga menjadi renyah.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Mencuci & Meniriskan',
        deskripsi:
            'Cuci mangga yang sudah direndam hingga bersih dari kapur sirih. Tiriskan.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Membuat Larutan Gula',
        deskripsi:
            'Masak air, masukkan gula pasir, vanili, garam, dan cabe merah sebagai pewarna/hiasan. Masak hingga mendidih dan gula larut. Tuangkan ke dalam mangga. Tunggu dingin lalu masukkan ke kulkas.',
      ),
    ],
  ),

  // ── ID 16: Roti Tan Keng Cu ───────────────────
  const ResepModel(
    kulinerID: 16,
    waktuMasak: '5 Jam',
    porsi: '10 Buah',
    bahan: [
      BahanModel(nama: 'Tepung Terigu Protein Tinggi', jumlah: '500 gr'),
      BahanModel(nama: 'Mentega/Margarin', jumlah: '80 gr'),
      BahanModel(nama: 'Gula Pasir', jumlah: '75 gr'),
      BahanModel(nama: 'Ragi Instan', jumlah: '7 gr'),
      BahanModel(nama: 'Susu Cair/Bubuk', jumlah: '250 ml'),
      BahanModel(nama: 'Telur', jumlah: '1 Butir'),
      BahanModel(nama: 'Garam', jumlah: '1 sdt'),
      BahanModel(nama: 'Isian (coklat/keju/selai)', jumlah: 'Secukupnya'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Mencampur Adonan',
        deskripsi:
            'Campur tepung, gula, ragi, dan bahan kering lainnya. Tambahkan susu dan telur. Uleni hingga setengah kalis.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Menambah Lemak',
        deskripsi:
            'Masukkan mentega dan garam, uleni terus hingga adonan kalis dan elastis.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Fermentasi Pertama',
        deskripsi:
            'Diamkan adonan selama 3-6 jam (fermentasi lama meningkatkan aroma khas roti jadul) hingga mengembang dua kali lipat.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Membentuk Roti',
        deskripsi:
            'Tonjok adonan untuk mengeluarkan udara. Bagi adonan, isi dengan cokelat, keju, atau selai, lalu bulatkan. Diamkan kembali hingga mengembang (fermentasi kedua).',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Memanggang',
        deskripsi:
            'Panggang dalam oven 180°C hingga coklat keemasan. Roti tanpa pengawet, hanya bertahan 2-3 hari namun tetap lembut jika resep tepat.',
      ),
    ],
  ),

  // ── ID 19: Dodol Cianjur ──────────────────────
  const ResepModel(
    kulinerID: 19,
    waktuMasak: '3 Jam',
    porsi: '20 Potong',
    bahan: [
      BahanModel(nama: 'Tepung Ketan Putih', jumlah: '500 gr'),
      BahanModel(nama: 'Gula Merah/Aren (sisir)', jumlah: '300 gr'),
      BahanModel(nama: 'Gula Pasir', jumlah: '200 gr'),
      BahanModel(nama: 'Santan Kental (kelapa tua)', jumlah: '1 Liter'),
      BahanModel(nama: 'Daun Pandan', jumlah: '2-3 Lembar'),
      BahanModel(nama: 'Garam', jumlah: '1/2 sdt'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Memasak Santan',
        deskripsi:
            'Campurkan gula merah, gula pasir, santan, garam, dan daun pandan ke dalam wajan besar. Masak dengan api sedang hingga gula larut dan santan mendidih.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Mencampur Tepung',
        deskripsi:
            'Kecilkan api. Masukkan tepung ketan putih sedikit demi sedikit sambil disaring agar tidak menggumpal. Aduk rata.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Mengaduk Dodol',
        deskripsi:
            'Masak adonan dengan api kecil sambil terus diaduk secara konsisten hingga kental, berat, dan berminyak. Proses ini memakan waktu lama, aduk terus agar tidak gosong.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Mematangkan',
        deskripsi:
            'Pastikan adonan matang sempurna, kental, dan licin. Untuk versi rumahan, masak hingga adonan kalis dan tidak lengket di wajan.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Mencetak & Penyajian',
        deskripsi:
            'Tuang adonan ke dalam loyang yang sudah diolesi minyak. Ratakan dan tekan agar padat. Biarkan dingin semalaman hingga mengeras, lalu potong-potong sesuai selera.',
      ),
    ],
  ),

  // ── ID 20: Rengginang Cianjur ─────────────────
  const ResepModel(
    kulinerID: 20,
    waktuMasak: '2 Jam',
    porsi: '10 Porsi',
    bahan: [
      BahanModel(nama: 'Beras Ketan', jumlah: '2 Kg'),
      BahanModel(nama: 'Bawang Putih', jumlah: '4 Siung'),
      BahanModel(nama: 'Garam', jumlah: '2 sdm'),
      BahanModel(nama: 'Terasi', jumlah: '2 Bungkus'),
      BahanModel(nama: 'Air Panas', jumlah: '200 ml'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Merebus Ketan',
        deskripsi:
            'Cuci beras ketan hingga bersih. Rebus beras ketan selama 30 menit hingga setengah matang.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Membuat Bumbu',
        deskripsi:
            'Haluskan bawang putih, terasi, dan garam hingga benar-benar halus.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Mencampur & Mengukus',
        deskripsi:
            'Angkat ketan yang sudah setengah matang, campurkan dengan bumbu halus. Tambahkan air panas agar mudah diaduk. Setelah tercampur rata, kukus kembali selama 30 menit hingga matang sempurna.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Membentuk & Menjemur',
        deskripsi:
            'Ambil sedikit ketan, bentuk bulat pipih dengan bantuan tusuk sate untuk meratakannya. Lakukan hingga habis. Jemur di bawah sinar matahari hingga benar-benar kering.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Menggoreng',
        deskripsi:
            'Setelah kering, goreng rengginang dalam minyak panas hingga mengembang dan renyah. Tiriskan dan sajikan.',
      ),
    ],
  ),

  // ── ID 21: Opak Cianjur ───────────────────────
  const ResepModel(
    kulinerID: 21,
    waktuMasak: '1 Jam',
    porsi: '120 Keping',
    bahan: [
      BahanModel(nama: 'Singkong Parut', jumlah: '3 Kg'),
      BahanModel(nama: 'Tepung Tapioka', jumlah: '300 gr'),
      BahanModel(nama: 'Daun Kucai', jumlah: '20 Batang'),
      BahanModel(nama: 'Bawang Putih Bubuk', jumlah: '1 sdm'),
      BahanModel(nama: 'Ketumbar Bubuk', jumlah: '1 sdm'),
      BahanModel(nama: 'Kencur Bubuk', jumlah: '1 sdm'),
      BahanModel(nama: 'Garam', jumlah: '1 sdm'),
      BahanModel(nama: 'Kaldu Bubuk', jumlah: '2 sdt'),
      BahanModel(nama: 'Daun Pisang', jumlah: 'Secukupnya'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Persiapan Bahan',
        deskripsi:
            'Parut singkong dan tiriskan airnya (tidak perlu diperas). Potong-potong daun kucai.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Membuat Adonan',
        deskripsi:
            'Campur singkong parut dengan bawang putih bubuk, kencur bubuk, ketumbar bubuk, kaldu bubuk, dan garam hingga rata. Tambahkan daun kucai dan tepung tapioka, aduk rata.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Mencetak & Mengukus',
        deskripsi:
            'Ambil sedikit adonan, pipihkan tipis di atas daun pisang untuk aroma khas. Kukus adonan yang sudah dipipihkan selama 10 menit hingga matang.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Menjemur',
        deskripsi:
            'Angkat opak dari kukusan, jemur di bawah sinar matahari hingga benar-benar kering.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Menggoreng/Menyimpan',
        deskripsi:
            'Opak kering bisa langsung digoreng hingga renyah atau disimpan sebagai stok. Sajikan sebagai camilan atau pelengkap makan.',
      ),
    ],
  ),

  // ── ID 22: Kue Mochi Cianjur ──────────────────
  const ResepModel(
    kulinerID: 22,
    waktuMasak: '1 Jam',
    porsi: '20 Buah',
    bahan: [
      BahanModel(nama: 'Tepung Ketan (kulit)', jumlah: '300 gr'),
      BahanModel(nama: 'Gula Pasir (kulit)', jumlah: '100 gr'),
      BahanModel(nama: 'Santan Kental (kulit)', jumlah: '450 ml'),
      BahanModel(nama: 'Jus Pandan/Pewarna', jumlah: '4 sdm'),
      BahanModel(nama: 'Minyak Goreng', jumlah: '4 sdm'),
      BahanModel(nama: 'Kacang Tanah Sangrai (isian)', jumlah: '200 gr'),
      BahanModel(nama: 'Gula Pasir (isian)', jumlah: '3 sdm'),
      BahanModel(nama: 'Garam (isian)', jumlah: '1/4 sdt'),
      BahanModel(nama: 'Tepung Maizena/Tapioka (pelapis)', jumlah: '100 gr'),
      BahanModel(nama: 'Daun Pandan (pelapis)', jumlah: '2 Lembar'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Membuat Isian',
        deskripsi:
            'Blender kasar kacang tanah sangrai dengan gula dan garam. Tambahkan air panas, aduk rata. Bulatkan kecil-kecil (±10 gr per bola) dan simpan di kulkas.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Membuat Adonan Kulit',
        deskripsi:
            'Campur tepung ketan, gula, garam, dan santan hingga rata. Saring adonan. Tambahkan jus pandan dan minyak goreng, aduk rata.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Memasak Kulit',
        deskripsi:
            'Masak adonan di atas api kecil sambil diaduk hingga kental dan kalis, atau kukus selama 25 menit. Uleni adonan kulit selagi hangat hingga elastis.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Membungkus Isian',
        deskripsi:
            'Ambil adonan kulit, pipihkan, beri isian kacang di tengah, dan bulatkan kembali hingga isian tertutup rapat.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Finishing',
        deskripsi:
            'Sangrai tepung maizena bersama daun pandan hingga harum. Gulingkan mochi ke dalam tepung pelapis hingga rata agar tidak lengket. Mochi Cianjur siap disajikan!',
      ),
    ],
  ),

  // ── ID 23: Keripik Singkong Cianjur ──────────
  const ResepModel(
    kulinerID: 23,
    waktuMasak: '30 Menit',
    porsi: '1 Toples',
    bahan: [
      BahanModel(nama: 'Singkong', jumlah: '500 gr'),
      BahanModel(nama: 'Garam', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Minyak Goreng', jumlah: 'Secukupnya'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Menyiapkan Singkong',
        deskripsi:
            'Kupas kulit singkong lalu cuci bersih. Iris tipis menggunakan parutan slicer atau pisau. Rendam irisan singkong dalam air garam hingga semua bagian terendam.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Menggoreng',
        deskripsi:
            'Tiriskan singkong dari rendaman. Goreng dalam minyak panas hingga keemasan dan renyah. Jangan sampai gosong.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Penyajian',
        deskripsi:
            'Angkat dan tiriskan keripik singkong. Keripik singkong homemade siap disajikan. Bisa ditambah bumbu balado atau keju sesuai selera.',
      ),
    ],
  ),

  // ── ID 24: Sale Pisang Khas Cianjur ──────────
  const ResepModel(
    kulinerID: 24,
    waktuMasak: '30 Menit',
    porsi: '20 Buah',
    bahan: [
      BahanModel(nama: 'Sale Pisang Basah', jumlah: '6 Buah'),
      BahanModel(nama: 'Minyak Goreng', jumlah: '500 ml'),
      BahanModel(nama: 'Tepung Beras', jumlah: '10 sdm'),
      BahanModel(nama: 'Tepung Tapioka', jumlah: '3 sdm'),
      BahanModel(nama: 'Tepung Terigu', jumlah: '3 sdm'),
      BahanModel(nama: 'Gula Pasir', jumlah: '3 sdm'),
      BahanModel(nama: 'Air', jumlah: '150 ml'),
      BahanModel(nama: 'Garam', jumlah: 'Sejumput'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Menyiapkan Sale Pisang',
        deskripsi:
            'Iris tipis sale pisang basah memanjang. Ketebalan sesuai selera.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Membuat Adonan Tepung',
        deskripsi:
            'Campur tepung beras, tepung tapioka, tepung terigu, gula pasir, garam, dan air hingga menjadi adonan yang kental.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Menggoreng',
        deskripsi:
            'Celupkan irisan sale pisang satu per satu ke dalam adonan tepung. Panaskan minyak, goreng sale pisang hingga kuning keemasan dan renyah.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Penyajian',
        deskripsi:
            'Angkat dan tiriskan. Sajikan hangat. Gunakan pisang raja yang matang untuk rasa lebih manis dan nikmati selagi hangat.',
      ),
    ],
  ),


  const ResepModel(
    kulinerID: 1,
    waktuMasak: '30 Menit',
    porsi: '4 Porsi',
    bahan: [
      BahanModel(nama: 'Tauco Cianjur', jumlah: '3 sdm'),
      BahanModel(nama: 'Udang Kupas', jumlah: '100 gr'),
      BahanModel(nama: 'Tempe (goreng setengah matang)', jumlah: '1 Papan'),
      BahanModel(nama: 'Tahu Putih/Kuning', jumlah: '2 Buah'),
      BahanModel(nama: 'Cabai Hijau Keriting', jumlah: '5-10 Buah'),
      BahanModel(nama: 'Bawang Merah (iris)', jumlah: '5 Siung'),
      BahanModel(nama: 'Bawang Putih (iris)', jumlah: '3 Siung'),
      BahanModel(nama: 'Tomat Hijau', jumlah: '3 Buah'),
      BahanModel(nama: 'Daun Jeruk', jumlah: '3 Lembar'),
      BahanModel(nama: 'Lengkuas (geprek)', jumlah: '1 Ruas'),
      BahanModel(nama: 'Gula Merah/Pasir', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Air/Santan Encer', jumlah: 'Secukupnya'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Menumis Bumbu',
        deskripsi:
            'Panaskan minyak, tumis bawang merah, bawang putih, lengkuas, dan daun jeruk hingga harum dan layu.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Masukkan Tauco',
        deskripsi:
            'Masukkan tauco Cianjur dan cabai hijau. Tumis hingga tauco matang dan aromanya keluar. Masukkan udang, tumis hingga berubah warna.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Masukkan Bahan Utama',
        deskripsi:
            'Tambahkan tahu dan tempe yang sudah digoreng. Aduk rata. Tuang air atau santan encer secukupnya. Tambahkan tomat hijau.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Membumbui',
        deskripsi:
            'Tambahkan gula merah atau gula pasir. Koreksi rasa — tauco sudah asin, jadi tambahkan garam hanya jika kurang. Masak dengan api sedang hingga bumbu meresap.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Penyajian',
        deskripsi:
            'Angkat dan sajikan sayur tauco hangat bersama nasi putih.',
      ),
    ],
  ),

  // ── ID 2: Tahu Tauco ──────────────────────────
  const ResepModel(
    kulinerID: 2,
    waktuMasak: '25 Menit',
    porsi: '3 Porsi',
    bahan: [
      BahanModel(nama: 'Tahu Putih/Kuning', jumlah: '5-10 Buah'),
      BahanModel(nama: 'Tauco Cianjur', jumlah: '2-3 sdm'),
      BahanModel(nama: 'Bawang Merah (iris)', jumlah: '5 Siung'),
      BahanModel(nama: 'Bawang Putih (iris)', jumlah: '3 Siung'),
      BahanModel(nama: 'Cabai Hijau & Merah', jumlah: '3-5 Buah'),
      BahanModel(nama: 'Tomat', jumlah: '1 Buah'),
      BahanModel(nama: 'Daun Salam & Serai', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Lengkuas (geprek)', jumlah: '1 Ruas'),
      BahanModel(nama: 'Kecap Manis', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Air', jumlah: '100 ml'),
      BahanModel(nama: 'Gula Pasir', jumlah: 'Secukupnya'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Menggoreng Tahu',
        deskripsi:
            'Potong tahu dadu atau segitiga. Goreng hingga berkulit setengah matang. Angkat dan tiriskan.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Menumis Bumbu',
        deskripsi:
            'Panaskan sedikit minyak, tumis bawang merah dan bawang putih hingga harum. Masukkan cabai, tomat, daun salam, serai, dan lengkuas. Aduk hingga layu.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Masukkan Tauco',
        deskripsi:
            'Tambahkan tauco ke dalam tumisan. Aduk sebentar agar aromanya keluar. Tuangkan air, bumbui dengan gula dan kecap manis. Koreksi rasa.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Memasak Tahu',
        deskripsi:
            'Masukkan tahu goreng. Masak hingga bumbu meresap dan air sedikit menyusut. Tauco sudah asin, tambahkan garam hanya jika perlu.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Penyajian',
        deskripsi:
            'Sajikan tahu tauco selagi hangat bersama nasi putih.',
      ),
    ],
  ),

  // ── ID 7: Laksa Cianjur ───────────────────────
  const ResepModel(
    kulinerID: 7,
    waktuMasak: '1 Jam',
    porsi: '6 Porsi',
    bahan: [
      BahanModel(nama: 'Lontong/Ketupat', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Oncom', jumlah: '5 Potong'),
      BahanModel(nama: 'Tauge', jumlah: '500 gr'),
      BahanModel(nama: 'Bihun Jagung', jumlah: '4 Keping'),
      BahanModel(nama: 'Kemangi', jumlah: '2 Genggam'),
      BahanModel(nama: 'Ayam Goreng', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Bawang Merah', jumlah: '13 Siung'),
      BahanModel(nama: 'Bawang Putih', jumlah: '5 Siung'),
      BahanModel(nama: 'Kemiri', jumlah: '10 Butir'),
      BahanModel(nama: 'Santan Instan', jumlah: '2 Kotak'),
      BahanModel(nama: 'Serai', jumlah: '2 Batang'),
      BahanModel(nama: 'Kunyit Bubuk', jumlah: '2 Sachet'),
      BahanModel(nama: 'Daun Salam', jumlah: '5 Lembar'),
      BahanModel(nama: 'Lengkuas', jumlah: '3 Ruas'),
      BahanModel(nama: 'Garam, Gula, Kaldu Ayam', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Air', jumlah: '3 Liter'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Menumis Bumbu',
        deskripsi:
            'Tumis bawang merah, bawang putih, dan kemiri hingga wangi. Tambahkan kunyit bubuk, lengkuas, daun salam, dan serai. Tumis hingga benar-benar matang.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Membuat Kuah',
        deskripsi:
            'Didihkan 3 liter air. Masukkan tumisan bumbu ke dalam air mendidih. Tambahkan kaldu ayam, gula pasir, dan garam sesuai selera.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Memasak Santan',
        deskripsi:
            'Masukkan santan kotak ke dalam kuah. Masak dengan api sedang sambil terus diaduk agar santan tidak pecah hingga kuah matang sempurna.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Menyiapkan Pelengkap',
        deskripsi:
            'Rendam bihun jagung dengan air panas hingga lunak. Blansir tauge sebentar. Siapkan oncom, kemangi, lontong, dan ayam goreng.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Penyajian',
        deskripsi:
            'Sajikan dalam mangkok: lontong, tauge, oncom, bihun, dan kemangi. Siram dengan kuah laksa panas. Tambahkan ayam goreng dan kerupuk. Laksa Cianjur siap dihidangkan!',
      ),
    ],
  ),

  // ── ID 15: Manisan Cianjur ────────────────────
  const ResepModel(
    kulinerID: 15,
    waktuMasak: '1 Jam',
    porsi: '1 Toples',
    bahan: [
      BahanModel(nama: 'Mangga Muda', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Gula Pasir', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Kapur Sirih', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Garam', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Vanili', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Cabe Merah (hiasan)', jumlah: 'Secukupnya'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Persiapan Mangga',
        deskripsi:
            'Kupas mangga muda hingga bersih, potong-potong sesuai selera. Aduk dengan garam untuk menghilangkan getahnya.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Merendam',
        deskripsi:
            'Rendam potongan mangga dengan larutan kapur sirih dan garam selama 1 jam agar teksturnya renyah.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Mencuci',
        deskripsi:
            'Cuci mangga yang sudah direndam sampai bersih dan tiriskan.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Membuat Larutan Gula',
        deskripsi:
            'Masak air, masukkan gula pasir, vanili, garam, dan cabe merah sebagai pewarna dan hiasan. Masak hingga mendidih dan gula larut.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Penyajian',
        deskripsi:
            'Tuangkan larutan gula panas ke dalam wadah berisi mangga. Tunggu hingga dingin lalu masukkan ke dalam kulkas. Manisan siap disajikan.',
      ),
    ],
  ),

  // ── ID 16: Roti Tan Keng Cu ───────────────────
  const ResepModel(
    kulinerID: 16,
    waktuMasak: '4 Jam',
    porsi: '12 Buah',
    bahan: [
      BahanModel(nama: 'Tepung Terigu Protein Tinggi', jumlah: '500 gr'),
      BahanModel(nama: 'Gula Pasir', jumlah: '75 gr'),
      BahanModel(nama: 'Ragi Instan', jumlah: '7 gr'),
      BahanModel(nama: 'Susu Cair/Bubuk', jumlah: '200 ml'),
      BahanModel(nama: 'Telur', jumlah: '2 Butir'),
      BahanModel(nama: 'Mentega Kualitas Baik', jumlah: '75 gr'),
      BahanModel(nama: 'Garam', jumlah: '1 sdt'),
      BahanModel(nama: 'Isian (coklat/keju/selai)', jumlah: 'Secukupnya'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Mencampur Bahan',
        deskripsi:
            'Campur tepung, gula, ragi, dan bahan kering lainnya. Tambahkan susu dan telur. Uleni hingga setengah kalis.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Menambah Mentega',
        deskripsi:
            'Masukkan mentega dan garam. Uleni terus hingga adonan kalis elastis dan tidak lengket.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Fermentasi Pertama',
        deskripsi:
            'Diamkan adonan selama 3-6 jam hingga mengembang dua kali lipat. Fermentasi lama meningkatkan aroma khas roti jadul.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Membentuk Roti',
        deskripsi:
            'Kempiskan adonan. Bagi, isi dengan cokelat, keju, atau selai, lalu bulatkan. Diamkan kembali hingga mengembang (fermentasi kedua).',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Memanggang',
        deskripsi:
            'Panggang dalam oven suhu 180°C hingga coklat keemasan. Roti tanpa pengawet ini hanya bertahan 2-3 hari namun teksturnya tetap lembut.',
      ),
    ],
  ),

  // ── ID 19: Dodol Cianjur ──────────────────────
  const ResepModel(
    kulinerID: 19,
    waktuMasak: '3 Jam',
    porsi: '1 Loyang',
    bahan: [
      BahanModel(nama: 'Tepung Ketan Putih', jumlah: '500 gr'),
      BahanModel(nama: 'Gula Merah/Aren (sisir)', jumlah: '300 gr'),
      BahanModel(nama: 'Gula Pasir', jumlah: '200 gr'),
      BahanModel(nama: 'Santan Kental (kelapa tua)', jumlah: '1 Liter'),
      BahanModel(nama: 'Daun Pandan', jumlah: '2-3 Lembar'),
      BahanModel(nama: 'Garam', jumlah: '1/2 sdt'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Memasak Cairan',
        deskripsi:
            'Campurkan gula merah, gula pasir, santan, garam, dan daun pandan ke dalam wajan besar. Masak dengan api sedang hingga gula larut dan santan mendidih.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Mencampur Tepung',
        deskripsi:
            'Kecilkan api. Masukkan tepung ketan sedikit demi sedikit sambil disaring agar tidak menggumpal. Aduk rata terus-menerus.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Mengaduk Dodol',
        deskripsi:
            'Masak adonan dengan api kecil sambil terus diaduk tanpa henti hingga kental, berat, dan berminyak. Gunakan gula aren yang pekat untuk warna coklat tua yang cantik.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Mematangkan',
        deskripsi:
            'Pastikan adonan matang sempurna, kental, dan licin. Angkat saat dodol tidak lagi lengket di wajan.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Mencetak & Penyajian',
        deskripsi:
            'Tuang adonan ke loyang yang sudah diolesi minyak. Ratakan dan tekan agar padat. Biarkan dingin semalaman lalu potong-potong sesuai selera.',
      ),
    ],
  ),

  // ── ID 20: Rengginang Cianjur ─────────────────
  const ResepModel(
    kulinerID: 20,
    waktuMasak: '2 Jam',
    porsi: '10 Porsi',
    bahan: [
      BahanModel(nama: 'Beras Ketan', jumlah: '2 Kg'),
      BahanModel(nama: 'Bawang Putih', jumlah: '4 Siung'),
      BahanModel(nama: 'Terasi', jumlah: '2 Bungkus'),
      BahanModel(nama: 'Garam', jumlah: '2 sdm'),
      BahanModel(nama: 'Angkak', jumlah: '2 sdm'),
      BahanModel(nama: 'Air Panas', jumlah: '200 ml'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Merebus Beras Ketan',
        deskripsi:
            'Cuci beras ketan hingga bersih. Rebus beras ketan selama 30 menit hingga setengah matang.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Membuat Bumbu',
        deskripsi:
            'Haluskan bawang putih, terasi, angkak, dan garam hingga benar-benar halus.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Mencampur & Mengukus',
        deskripsi:
            'Angkat beras ketan yang sudah direbus. Campurkan dengan bumbu halus dan tambahkan air panas agar mudah diaduk. Setelah tercampur rata, kukus kembali selama 30 menit hingga matang.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Membentuk & Menjemur',
        deskripsi:
            'Ambil sedikit demi sedikit nasi ketan, bentuk bulat pipih menggunakan tusuk sate untuk meratakannya. Jemur di bawah sinar matahari hingga benar-benar kering.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Menggoreng',
        deskripsi:
            'Setelah kering, goreng rengginang dalam minyak panas hingga mengembang dan renyah. Tiriskan dan sajikan.',
      ),
    ],
  ),

  // ── ID 21: Opak Cianjur ───────────────────────
  const ResepModel(
    kulinerID: 21,
    waktuMasak: '1 Jam',
    porsi: '120 Keping',
    bahan: [
      BahanModel(nama: 'Singkong Parut', jumlah: '3 Kg'),
      BahanModel(nama: 'Tepung Tapioka', jumlah: '300 gr'),
      BahanModel(nama: 'Daun Kucai', jumlah: '20 Batang'),
      BahanModel(nama: 'Bawang Putih Bubuk', jumlah: '1 sdm'),
      BahanModel(nama: 'Ketumbar Bubuk', jumlah: '1 sdm'),
      BahanModel(nama: 'Kencur Bubuk', jumlah: '1 sdm'),
      BahanModel(nama: 'Garam', jumlah: '1 sdm'),
      BahanModel(nama: 'Kaldu Bubuk', jumlah: '2 sdt'),
      BahanModel(nama: 'Daun Pisang', jumlah: 'Secukupnya'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Persiapan Bahan',
        deskripsi:
            'Parut singkong dan tiriskan airnya (tidak perlu diperas). Potong-potong daun kucai.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Membuat Adonan',
        deskripsi:
            'Campur singkong parut dengan bawang putih bubuk, kencur bubuk, ketumbar bubuk, kaldu bubuk, dan garam hingga rata. Tambahkan daun kucai dan tapioka, aduk rata.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Mencetak & Mengukus',
        deskripsi:
            'Ambil sedikit adonan, pipihkan tipis di atas daun pisang. Kukus adonan yang sudah dipipihkan selama 10 menit hingga matang.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Menjemur',
        deskripsi:
            'Angkat dari kukusan, lalu jemur opak di bawah sinar matahari hingga benar-benar kering. Pipihkan di atas daun pisang untuk aroma yang lebih khas.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Penyajian',
        deskripsi:
            'Opak kering siap digoreng atau dipanggang sesuai selera. Simpan di tempat kering untuk ketahanan lebih lama.',
      ),
    ],
  ),

  // ── ID 22: Kue Mochi Cianjur ──────────────────
  const ResepModel(
    kulinerID: 22,
    waktuMasak: '1 Jam',
    porsi: '20 Buah',
    bahan: [
      BahanModel(nama: 'Tepung Ketan', jumlah: '300 gr'),
      BahanModel(nama: 'Gula Pasir', jumlah: '100 gr'),
      BahanModel(nama: 'Santan Kental', jumlah: '450 ml'),
      BahanModel(nama: 'Susu Bubuk', jumlah: '5 gr'),
      BahanModel(nama: 'Garam', jumlah: '1/4 sdt'),
      BahanModel(nama: 'Minyak Goreng', jumlah: '4 sdm'),
      BahanModel(nama: 'Jus Pandan/Pewarna', jumlah: '4 sdm'),
      BahanModel(nama: 'Kacang Tanah Sangrai', jumlah: '200 gr'),
      BahanModel(nama: 'Gula Pasir (isian)', jumlah: '3 sdm'),
      BahanModel(nama: 'Tepung Maizena (pelapis)', jumlah: '100 gr'),
      BahanModel(nama: 'Daun Pandan', jumlah: '2 Lembar'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Membuat Isian',
        deskripsi:
            'Blender kasar kacang tanah sangrai dengan gula pasir dan garam. Tambahkan air panas, aduk rata. Bulatkan kecil-kecil sekitar 10 gr per buah. Simpan di kulkas.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Membuat Kulit',
        deskripsi:
            'Campur tepung ketan, gula, garam, susu bubuk, dan santan hingga rata. Saring adonan. Tambahkan jus pandan dan minyak goreng, aduk rata.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Memasak Adonan',
        deskripsi:
            'Masak adonan kulit di atas api kecil sambil diaduk hingga kental dan kalis, atau kukus selama 25 menit hingga matang.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Membungkus Isian',
        deskripsi:
            'Uleni adonan kulit selagi hangat hingga elastis. Ambil adonan, pipihkan, beri isian kacang, dan bulatkan kembali hingga isian tertutup rapat.',
      ),
      LangkahModel(
        nomor: 5,
        judul: 'Finishing',
        deskripsi:
            'Sangrai tepung maizena bersama daun pandan hingga harum. Gulingkan mochi ke dalam tepung pelapis hingga rata agar tidak lengket. Mochi Cianjur siap disajikan!',
      ),
    ],
  ),

  // ── ID 23: Keripik Singkong Cianjur ──────────
  const ResepModel(
    kulinerID: 23,
    waktuMasak: '30 Menit',
    porsi: '1 Toples',
    bahan: [
      BahanModel(nama: 'Singkong', jumlah: '500 gr'),
      BahanModel(nama: 'Garam', jumlah: 'Secukupnya'),
      BahanModel(nama: 'Minyak Goreng', jumlah: 'Secukupnya'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Persiapan Singkong',
        deskripsi:
            'Kupas kulit singkong lalu cuci bersih. Iris tipis menggunakan mandolin slicer agar ketebalan merata.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Merendam',
        deskripsi:
            'Rendam irisan singkong dalam air garam. Pastikan semua bagian terendam. Diamkan beberapa menit agar keripik lebih gurih.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Menggoreng',
        deskripsi:
            'Tiriskan singkong dari rendaman. Goreng dalam minyak panas sedang hingga keemasan dan renyah. Jangan sampai gosong.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Penyajian',
        deskripsi:
            'Angkat dan tiriskan keripik singkong. Bisa ditambahkan bumbu balado atau rasa lain sesuai selera. Simpan dalam toples kedap udara.',
      ),
    ],
  ),

  // ── ID 24: Sale Pisang Khas Cianjur ──────────
  const ResepModel(
    kulinerID: 24,
    waktuMasak: '30 Menit',
    porsi: '20 Buah',
    bahan: [
      BahanModel(nama: 'Sale Pisang Basah', jumlah: '6 Buah'),
      BahanModel(nama: 'Minyak Goreng', jumlah: '500 ml'),
      BahanModel(nama: 'Tepung Beras', jumlah: '10 sdm'),
      BahanModel(nama: 'Tepung Tapioka', jumlah: '3 sdm'),
      BahanModel(nama: 'Tepung Terigu', jumlah: '3 sdm'),
      BahanModel(nama: 'Gula Pasir', jumlah: '3 sdm'),
      BahanModel(nama: 'Air', jumlah: '150 ml'),
      BahanModel(nama: 'Garam', jumlah: '1 Sejumput'),
    ],
    langkah: [
      LangkahModel(
        nomor: 1,
        judul: 'Memotong Sale',
        deskripsi:
            'Siapkan sale pisang basah. Iris tipis sale pisang memanjang sesuai ketebalan selera.',
      ),
      LangkahModel(
        nomor: 2,
        judul: 'Membuat Adonan Tepung',
        deskripsi:
            'Campur tepung beras, tepung tapioka, tepung terigu, gula pasir, garam, dan air hingga menjadi adonan kental yang pas.',
      ),
      LangkahModel(
        nomor: 3,
        judul: 'Menggoreng',
        deskripsi:
            'Celupkan irisan sale pisang satu per satu ke dalam adonan tepung. Panaskan minyak lalu goreng hingga kuning keemasan dan renyah.',
      ),
      LangkahModel(
        nomor: 4,
        judul: 'Penyajian',
        deskripsi:
            'Angkat dan tiriskan. Gunakan pisang raja yang matang untuk rasa lebih manis. Sajikan hangat.',
      ),
    ],
  ),

];

// Helper: cari resep berdasarkan kuliner ID
ResepModel? getResepByKulinerID(int id) {
  try {
    return daftarResep.firstWhere((r) => r.kulinerID == id);
  } catch (_) {
    return null;
  }
}