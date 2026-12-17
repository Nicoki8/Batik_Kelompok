class Batik {
  final int id;
  final String nama, daerah, asal, filosofi;
  final bool populer;
  final String? gambar;

  const Batik(
      this.id,
      this.nama,
      this.daerah,
      this.asal,
      this.filosofi, {
        this.populer = false,
        this.gambar,
      });

  List<String> get teknik => const ['Tulis', 'Cap', 'Printing'];

  String get imagePath => gambar ?? 'assets/images/parang.jpg';
  String get asalDaerah => asal;
}

const daftarDaerah = ['Jawa', 'Sumatera', 'Kalimantan', 'Sulawesi', 'Papua'];

const daftarBatik = [
  Batik(
    1,
    'Parang',
    'Jawa',
    'Yogyakarta & Surakarta',
    'Batik Parang merupakan salah satu motif tertua dan paling sakral di tanah Jawa yang lahir di lingkungan Keraton Mataram pada masa Panembahan Senopati. Pola garis diagonal berbentuk huruf "S" yang saling bertautan ini terinspirasi dari gulungan ombak samudra selatan yang menghantam tebing karang tanpa henti.\n\n'
        'Rangkaian garis yang tidak pernah terputus melambangkan kesinambungan, perjuangan hidup yang konsisten, serta tekad pantang menyerah dalam memperbaiki diri. Arah garis miringnya juga mencerminkan ketegasan, wibawa, dan ketangkasan seorang ksatria dalam menghadapi rintangan.\n\n'
        'Pada masa kerajaan dahulu, varian tertentu seperti Parang Rusak Barong merupakan motif larangan yang hanya boleh dikenakan oleh raja dan keluarga inti keraton sebagai simbol tanggung jawab besar dalam menjaga ketenteraman rakyat.',
    populer: true,
    gambar: 'assets/images/parang.jpg',
  ),
  Batik(
    2,
    'Mega Mendung',
    'Jawa',
    'Cirebon',
    'Berasal dari pesisir utara Jawa Barat, Batik Mega Mendung mudah dikenali lewat visual awan berarak dengan gradasi tujuh lapisan warna yang tegas. Motif ini menjadi bukti harmonisnya akulturasi budaya antara tradisi lokal Nusantara, nilai-nilai tasawuf Islam, dan estetika seni lukis Tiongkok.\n\n'
        'Bentuk awan melambangkan dunia atas yang luas, bebas, dan menyejukkan. Filosofi utamanya mengajarkan bahwa setiap manusia—terutama seorang pemimpin—harus mampu meredam amarah, menjaga ketenangan batin, serta memberi keteduhan bagi orang-orang di sekitarnya layaknya mendung yang membawa hujan penyubur bumi.\n\n'
        'Secara tradisional, gradasi warna biru tua hingga biru muda menjadi ciri khas paling ikonik karena merepresentasikan langit cerah hingga awan penghujan yang menenangkan jiwa.',
    populer: true,
    gambar: 'assets/images/megamendung.jpg',
  ),
  Batik(
    3,
    'Kawung',
    'Jawa',
    'Yogyakarta',
    'Batik Kawung memiliki pola geometris berupa empat bulatan lonjong yang tersusun simetris mengelilingi satu titik pusat. Bentuk ini terinspirasi dari irisan buah pohon aren (kolang-kaling) yang terbelah sempurna, sekaligus menyerupai kelopak bunga teratai yang mekar.\n\n'
        'Dalam kosmologi Jawa, empat lingkaran yang mengelilingi satu inti melambangkan konsep "Sedulur Papat Limo Pancer"—empat unsur nafsu dan energi alam manusia yang harus dikendalikan oleh pusat hati nurani. Motif ini menjadi pengingat agar manusia selalu menjaga kesucian hati, bersikap adil, dan tidak mudah tergoda keserakahan duniawi.\n\n'
        'Sama seperti Parang, Kawung dahulu termasuk motif larangan keraton yang dikenakan kalangan bangsawan sebagai lambang kebijaksanaan dan pengendalian diri yang matang.',
    populer: true,
    gambar: 'assets/images/kawung.jpg',
  ),
  Batik(
    4,
    'Sekar Jagad',
    'Jawa',
    'Surakarta & Yogyakarta',
    'Nama Sekar Jagad berasal dari dua kata, yakni "sekar" (bahasa Jawa yang berarti bunga) dan "jagad" (dunia), yang juga berkaitan dengan kata "kar" dalam bahasa Belanda yang berarti peta. Tampilannya menyerupai kumpulan pulau-pulau atau kelopak bunga beraneka corak yang tersusun rapat seperti mozaik.\n\n'
        'Setiap petak di dalam kain Sekar Jagad diisi dengan isen-isen dan motif klasik yang berbeda-beda, namun menyatu harmonis dalam satu kesatuan bidang. Filosofinya melambangkan keindahan keberagaman suku, budaya, dan karakter manusia di dunia yang saling melengkapi.\n\n'
        'Karena maknanya yang penuh kehangatan dan pesona, motif ini kerap dikenakan dalam upacara pernikahan maupun penyambutan tamu kehormatan sebagai doa agar pemakainya memancarkan aura kebaikan.',
    populer: true,
    gambar: 'assets/images/sekarjagad.jpg',
  ),
  Batik(
    5,
    'Truntum',
    'Jawa',
    'Surakarta',
    'Di balik taburan motif bunga kecil menyerupai bintang di langit malam, Batik Truntum menyimpan kisah romantis dari Keraton Kasunanan Surakarta. Motif ini diciptakan oleh Kanjeng Ratu Kencana (permaisuri Sunan Pakubuwana III) saat melewati masa kesepian karena perhatian sang raja teralihkan.\n\n'
        'Dengan penuh kesabaran, sang permaisuri membatik titik-titik bunga melati di atas kain gelap sembari memandangi bintang pada malam hari. Ketulusan dan ketekunan itu akhirnya meluluhkan hati sang raja sehingga cinta mereka bersemi kembali. Kata "truntum" berasal dari bahasa Jawa "tumaruntum" yang berarti tumbuh kembali.\n\n'
        'Hingga kini, Batik Truntum wajib dikenakan oleh orang tua pengantin dalam prosesi pernikahan adat Jawa sebagai simbol harapan agar mereka mampu menuntun kedua mempelai menuju kehidupan rumah tangga yang harmonis.',
    gambar: 'assets/images/truntum.jpg',
  ),
  Batik(
    6,
    'Sidomukti',
    'Jawa',
    'Surakarta',
    'Dalam tradisi batik Surakarta, awalan kata "sido" berarti menjadi atau terlaksana, sedangkan "mukti" bermakna mulia, sejahtera, dan berkecukupan. Batik Sidomukti merupakan doa visual yang dituangkan ke dalam pola geometris belah ketupat dengan ornamen kupu-kupu, singgasana, dan flora yang anggun.\n\n'
        'Dominasi warna soga (cokelat keemasan) pada Sidomukti melambangkan kedewasaan, kehangatan, serta harapan agar pemakainya memperoleh kebahagiaan lahir maupun batin. Ornamen kupu-kupu di dalamnya menyimbolkan cita-cita tinggi dan transformasi menuju kehidupan yang lebih baik.\n\n'
        'Oleh karena filosofinya yang sarat berkah, kain Sidomukti menjadi busana utama yang dikenakan mempelai pengantin Jawa saat prosesi akad nikah dan panggih.',
    gambar: 'assets/images/sidomukti.jpg',
  ),
  Batik(
    7,
    'Besurek',
    'Sumatera',
    'Bengkulu',
    'Batik Besurek merupakan kebanggaan masyarakat Bengkulu yang namanya berarti "bersurat" atau memiliki tulisan. Ciri khas paling mencolok dari motif ini adalah perpaduan indah antara kaligrafi huruf Arab dengan ornamen flora khas Sumatera, terutama bunga Rafflesia Arnoldii.\n\n'
        'Tradisi membatik ini berkembang sejak masuknya pengaruh Islam ke pesisir barat Sumatera dan diperkenalkan oleh keturunan Sentot Alibasyah di Bengkulu. Pada masa lampau, kain Besurek digunakan dalam berbagai upacara adat penting, mulai dari pernikahan, prosesi kelahiran bayi, hingga penghormatan pada upacara kematian.\n\n'
        'Untuk menjaga kesakralan ayat suci, pengrajin modern memodifikasi guratan kaligrafinya menjadi huruf Arab gundul tidak bermakna harfiah agar kain tetap pantas dikenakan sebagai busana sehari-hari.',
    populer: true,
    gambar: 'assets/images/besurek.jpg',
  ),
  Batik(
    8,
    'Pintu Aceh',
    'Sumatera',
    'Aceh',
    'Terinspirasi dari arsitektur pintu rumah tradisional Aceh (Rumoh Aceh), Batik Pintu Aceh menampilkan pola vertikal ramping dengan ukiran sulur bunga yang simetris dan elegan. Pada rumah adat Aceh, ukuran pintu sengaja dibuat rendah sehingga siapa pun yang masuk harus menundukkan kepala.\n\n'
        'Filosofi tersebut diterjemahkan ke dalam motif batik sebagai pengingat akan pentingnya sikap rendah hati, saling menghormati, dan menjunjung tinggi tata krama. Meskipun tampil sederhana dari luar, masyarakat Aceh dikenal sangat terbuka, ramah, dan memuliakan tamu yang datang dengan niat baik.\n\n'
        'Perpaduan warna tegas seperti merah marun, hitam, kuning emas, dan hijau membuat Batik Pintu Aceh terlihat berkarakter kuat sekaligus anggun saat dikenakan.',
    gambar: 'assets/images/pintuaceh.jpg',
  ),
  Batik(
    9,
    'Angso Duo',
    'Sumatera',
    'Jambi',
    'Batik Angso Duo mengangkat kisah rakyat paling legendaris dari Provinsi Jambi tentang sepasang angsa suci yang menuntun Orang Kayo Hitam dan Putri Mayang Mangurai mencari lokasi terbaik untuk mendirikan pusat kerajaan baru di tepi Sungai Batanghari.\n\n'
        'Visual sepasang angsa yang saling berhadapan dalam motif ini melambangkan kesetiaan, keharmonisan, kesucian niat, serta kerja sama dalam membangun peradaban. Bagi masyarakat Jambi, angsa juga dimaknai sebagai simbol ketekunan dan kewaspadaan dalam menjaga keseimbangan hidup.\n\n'
        'Motif Angso Duo biasanya dipadukan dengan ornamen flora lokal seperti tampuk manggis dan durian pecah, menciptakan komposisi yang kaya warna dan penuh identitas daerah Melayu Jambi.',
    gambar: 'assets/images/angsoduo.jpg',
  ),
  Batik(
    10,
    'Batang Garing',
    'Kalimantan',
    'Kalimantan Tengah',
    'Dari jantung Pulau Kalimantan, hadir Batik Batang Garing yang terinspirasi dari mitologi Pohon Kehidupan dalam kepercayaan Kaharingan suku Dayak. Bentuknya menyerupai tombak atau pohon tegak dengan cabang-cabang daun dan buah yang mengarah ke atas serta ke bawah.\n\n'
        'Setiap bagian Batang Garing memiliki makna kosmologis yang dalam: bagian atas melambangkan Ranying Hatalla Langit (Sang Pencipta), bagian bawah melambangkan dunia manusia dan alam semesta, sementara batang tengahnya menjadi penghubung keselarasan di antara keduanya.\n\n'
        'Motif ini mengajarkan pentingnya hidup berdampingan secara damai dengan sesama manusia, menghormati leluhur, dan menjaga kelestarian hutan sebagai sumber kehidupan.',
    gambar: 'assets/images/batanggaring.jpg',
  ),
  Batik(
    11,
    "Pa'tedong",
    'Sulawesi',
    'Toraja',
    'Batik Pa\'tedong mengadaptasi salah satu ukiran tradisional paling terhormat milik masyarakat Toraja, Sulawesi Selatan. Dalam bahasa Toraja, "tedong" berarti kerbau—hewan yang menempati posisi sentral dalam struktur sosial, ekonomi, dan ritual adat Rambu Solo\' maupun Rambu Tuka\'.\n\n'
        'Motif ini menampilkan stilasi kepala dan tanduk kerbau yang tersusun berulang dalam pola geometris tegas dengan perpaduan warna hitam, putih, merah, dan kuning tanah khas Toraja. Bagi masyarakat setempat, Pa\'tedong melambangkan kemakmuran, kerja keras, gotong royong, dan kesejahteraan keluarga.\n\n'
        'Kehadiran motif Pa\'tedong dalam medium batik menjadi jembatan pelestarian seni ukir Tongkonan agar lebih mudah dikenal dan dikenakan oleh generasi muda di seluruh Nusantara.',
    gambar: "assets/images/pa'tedong.jpg",
  ),
  Batik(
    12,
    'Cendrawasih',
    'Papua',
    'Papua',
    'Batik Cendrawasih merupakan ikon kebanggaan budaya Papua yang mengangkat keanggunan burung Cendrawasih—satwa endemik yang dijuluki sebagai burung surga karena keindahan bulu-bulunya yang memukau.\n\n'
        'Dalam motif ini, siluet burung Cendrawasih yang sedang menari digambarkan berdampingan dengan ornamen khas Papua seperti alat musik Tifa, ukiran Asmat, maupun flora tropis pegunungan Jayawijaya. Filosofinya melambangkan keindahan alam Papua yang luar biasa, kebebasan jiwa, dan kebanggaan atas jati diri masyarakat Timur Indonesia.\n\n'
        'Warna-warna cerah dan berani seperti kuning keemasan, merah terakota, cokelat tanah, dan hijau hutan membuat Batik Cendrawasih tampil sangat hidup dan ekspresif.',
    populer: true,
    gambar: 'assets/images/cendrawasih.jpg',
  ),
];