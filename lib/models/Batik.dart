class Batik {
  final int id;
  final String nama, daerah, asal, filosofi;
  final bool populer;
  final String? gambar; // contoh: 'assets/parang.jpg'

  const Batik(this.id, this.nama, this.daerah, this.asal, this.filosofi,
      {this.populer = false, this.gambar});

  List<String> get teknik => const ['Tulis', 'Cap', 'Printing'];
}

const daftarDaerah = ['Jawa', 'Sumatera', 'Kalimantan', 'Sulawesi', 'Papua'];

const daftarBatik = [
  Batik(1, 'Parang', 'Jawa', 'Yogyakarta & Surakarta',
      'Garis miring seperti ombak tak putus, melambangkan semangat pantang menyerah.', populer: true),
  Batik(2, 'Mega Mendung', 'Jawa', 'Cirebon',
      'Awan berlapis melambangkan kesabaran dan kesejukan hati.', populer: true),
  Batik(3, 'Kawung', 'Jawa', 'Yogyakarta',
      'Terinspirasi buah aren, melambangkan kesucian dan pengendalian diri.', populer: true),
  Batik(4, 'Sekar Jagad', 'Jawa', 'Surakarta & Yogyakarta',
      'Melambangkan keindahan dan keberagaman dunia.', populer: true),
  Batik(5, 'Truntum', 'Jawa', 'Surakarta',
      'Bunga kecil bak bintang, melambangkan cinta yang tumbuh kembali.'),
  Batik(6, 'Sidomukti', 'Jawa', 'Surakarta',
      'Harapan akan kemakmuran dan kebahagiaan, lazim dipakai pengantin.'),
  Batik(7, 'Besurek', 'Sumatera', 'Bengkulu',
      'Menyerupai kaligrafi Arab, mencerminkan pengaruh budaya Islam.', populer: true),
  Batik(8, 'Pintu Aceh', 'Sumatera', 'Aceh',
      'Melambangkan kerendahan hati dan keterbukaan.'),
  Batik(9, 'Angso Duo', 'Sumatera', 'Jambi',
      'Sepasang angsa dari legenda Jambi, melambangkan kebersamaan.'),
  Batik(10, 'Batang Garing', 'Kalimantan', 'Kalimantan Tengah',
      'Pohon kehidupan suku Dayak, melambangkan keseimbangan alam.'),
  Batik(11, "Pa'tedong", 'Sulawesi', 'Toraja',
      'Dari ukiran kepala kerbau, melambangkan kemakmuran dan kerja keras.'),
  Batik(12, 'Cendrawasih', 'Papua', 'Papua',
      'Burung cendrawasih melambangkan keindahan alam Papua.', populer: true), 
];
