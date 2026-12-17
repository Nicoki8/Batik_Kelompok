class Article {
  final String judul, isi;
  final String? gambar;

  const Article(this.judul, this.isi, {this.gambar});

  String get imagePath => gambar ?? 'assets/images/kawung.jpg';
  String get ringkasan => isi;
}

const daftarArtikel = [
  Article(
    'Apa itu Batik? Warisan Budaya Dunia dari Indonesia',
    'Batik bukan sekadar kain bermotif indah, melainkan karya seni rupa tradisional yang memadukan keterampilan tangan, kesabaran, dan filosofi hidup masyarakat Nusantara. Kata batik berasal dari gabungan kata bahasa Jawa "amba" (menulis) dan "titik", yang merujuk pada proses melukiskan titik-titik malam (lilin cair) di atas kain.\n\n'
        'Teknik perintang warna menggunakan malam inilah yang menjadi ciri khas utama batik. Pada 2 Oktober 2009, UNESCO secara resmi menetapkan Batik Indonesia sebagai Warisan Budaya Takbenda Kemanusiaan, yang kini diperingati setiap tahun sebagai Hari Batik Nasional.',
    gambar: 'assets/images/parang.jpg',
  ),
  Article(
    'Mengenal Perbedaan Batik Tulis, Cap, dan Printing',
    'Batik Tulis adalah kasta tertinggi karena seluruh polanya digambar manual menggunakan canting berisi malam panas, sehingga prosesnya memakan waktu berminggu-minggu dan tiap helainya unik. Sementara itu, Batik Cap menggunakan stempel tembaga bermotif yang dicelupkan ke malam agar produksi lebih cepat.\n\n'
        'Berbeda dari keduanya, Batik Printing dicetak menggunakan mesin sablon atau printer tekstil tanpa menggunakan malam sama sekali, sehingga secara pakem dikategorikan sebagai tekstil bermotif batik.',
    gambar: 'assets/images/kawung.jpg',
  ),
  Article(
    'Panduan Merawat Kain Batik agar Awet Puluhan Tahun',
    'Gunakan sabun khusus batik seperti lerak atau sabun berbahan lembut tanpa pemutih saat mencuci. Kucek secara perlahan dengan tangan dan hindari menyikat permukaan kain atau memerasnya terlalu keras.\n\n'
        'Saat menjemur, cukup angin-anginkan batik di tempat teduh yang terhindar dari sinar matahari langsung agar pigmen warnanya tidak cepat memudar.',
    gambar: 'assets/images/megamendung.jpg',
  ),
];