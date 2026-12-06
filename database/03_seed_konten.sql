-- =====================================================================
-- 03_seed_konten.sql
-- Seed data konten aplikasi Finova (bahasa Indonesia)
-- Urutan INSERT: tabel induk dulu (materi, kuis) lalu tabel anak
-- (topik_kuis, soal). Tidak menyertakan data users maupun transaksi.
-- Jalankan setelah 01_schema.sql dan 02_user_grants.sql.
-- =====================================================================

USE db_finova;

-- ---------------------------------------------------------------------
-- 1. Tabel materi (6 materi, satu per kategori ENUM)
-- ---------------------------------------------------------------------
INSERT INTO materi (
  materi_id, judul, kategori, ringkasan, konten,
  penulis, tanggal_terbit, waktu_baca, urutan, is_unggulan
) VALUES
(
  1,
  'Cara Membuat Anggaran 50/30/20',
  'Anggaran',
  'Panduan praktis membagi penghasilan bulanan ke pos kebutuhan, keinginan, dan tabungan dengan metode 50/30/20.',
  'Mengelola keuangan pribadi sering terasa rumit ketika kita tidak tahu ke mana uang pergi setiap bulan. Salah satu metode paling sederhana dan efektif bagi pemula adalah aturan anggaran 50/30/20 yang dipopulerkan oleh Elizabeth Warren. Metode ini membagi penghasilan bersih bulanan (setelah pajak dan potongan wajib) ke dalam tiga pos utama agar pengeluaran tetap seimbang tanpa harus mencatat puluhan pos yang memusingkan.

Pos pertama adalah 50% untuk kebutuhan pokok (needs). Yang termasuk kebutuhan adalah pengeluaran yang wajib dipenuhi agar Anda dapat hidup dan bekerja dengan layak, seperti sewa atau cicilan tempat tinggal, bahan makanan sehari-hari, tagihan listrik dan air, transportasi kerja, paket internet dasar, serta iuran BPJS atau asuransi kesehatan dasar. Jika total kebutuhan Anda saat ini masih di atas 50%, jangan langsung berkecil hati. Anda bisa mulai mengevaluasi pos mana yang masih bisa ditekan, misalnya memasak sendiri dibandingkan membeli makan di luar setiap hari.

Pos kedua adalah 30% untuk keinginan (wants). Keinginan mencakup pengeluaran yang sifatnya meningkatkan kenyamanan atau gaya hidup, tetapi sebenarnya tidak wajib ada untuk bertahan hidup. Contohnya adalah nongkrong di kafe, langganan layanan streaming hiburan, belanja pakaian non-primer, hobi, dan liburan akhir pekan. Menyediakan porsi khusus untuk keinginan sangat penting agar Anda tidak merasa terlalu terkekang saat berhemat. Selama masih dalam batas 30%, Anda tetap bisa menikmati hasil kerja keras tanpa rasa bersalah.

Pos ketiga adalah 20% untuk tabungan dan investasi (savings). Porsi ini digunakan untuk membangun dana darurat, menabung tujuan jangka pendek, melunasi utang berbunga tinggi lebih cepat, serta berinvestasi untuk masa depan. Kunci keberhasilan metode 50/30/20 adalah menyisihkan 20% ini di awal bulan begitu menerima gaji atau uang saku, bukan menunggu sisa uang di akhir bulan.

Sebagai langkah awal, catat seluruh pemasukan dan pengeluaran Anda selama satu bulan penuh. Bandingkan persentase pengeluaran saat ini dengan patokan 50/30/20. Jika belum sesuai, lakukan penyesuaian bertahap setiap bulan. Anggaran yang baik bukanlah aturan yang kaku, melainkan kompas keuangan yang membantu Anda mengambil keputusan belanja dengan lebih sadar dan terarah.',
  'Tim Finova',
  '2026-09-01',
  10,
  1,
  1
),
(
  2,
  'Membangun Dana Darurat dari Nol',
  'Menabung',
  'Langkah realistis menyiapkan dana darurat sebagai jaring pengaman keuangan saat menghadapi kondisi tak terduga.',
  'Hidup penuh dengan ketidakpastian. Kehilangan pekerjaan, kerusakan kendaraan mendadak, perbaikan rumah yang mendesak, atau kebutuhan berobat keluarga bisa datang kapan saja tanpa memberi peringatan. Di sinilah dana darurat berperan sebagai jaring pengaman keuangan. Dana darurat adalah uang simpanan khusus yang hanya digunakan untuk kondisi darurat yang benar-benar mendesak dan tidak terduga, bukan untuk belanja diskon atau liburan.

Berapa jumlah dana darurat yang ideal? Patokan umum yang sering digunakan adalah berdasarkan jumlah tanggungan. Bagi Anda yang masih lajang dan belum memiliki tanggungan, target idealnya adalah 3 hingga 6 kali pengeluaran bulanan. Jika Anda sudah menikah tanpa anak, targetnya meningkat menjadi 6 hingga 9 kali pengeluaran bulanan. Sementara bagi yang sudah memiliki anak atau tanggungan lain, sebaiknya siapkan 9 hingga 12 kali pengeluaran bulanan. Perlu diingat bahwa patokannya adalah total pengeluaran rutin bulanan, bukan total gaji.

Membayangkan angka jutaan hingga puluhan juta rupiah dari nol memang sering membuat pemula ragu untuk memulai. Cara terbaik adalah memecah target besar menjadi target kecil yang realistis. Mulailah dengan target pertama sebesar satu juta rupiah atau satu bulan pengeluaran. Sisihkan nominal tetap setiap kali menerima pendapatan, misalnya 10% hingga 20% dari gaji, menggunakan fitur transfer otomatis ke rekening terpisah. Memisahkan rekening dana darurat dari rekening transaksi harian sangat penting agar dana tersebut tidak ikut terpakai untuk kebutuhan sehari-hari.

Di mana sebaiknya dana darurat disimpan? Karena sifatnya harus siap dipakai kapan saja, pilihlah instrumen yang aman, likuid (mudah dicairkan), dan risikonya sangat rendah. Tabungan bank tanpa kartu ATM atau rekening terpisah cocok untuk porsi awal yang perlu diakses instan. Setelah jumlahnya bertambah besar, sebagian dana darurat dapat ditempatkan di reksa dana pasar uang atau deposito jangka pendek agar nilainya tetap bertumbuh melampaui bunga tabungan biasa.

Jangan gunakan dana darurat untuk kebutuhan konsumtif. Namun jika suatu saat Anda terpaksa memakainya untuk kondisi darurat yang nyata, fokuslah mengisi kembali saldo tersebut sebelum mengalokasikan dana ke tujuan lain.',
  'Tim Finova',
  '2026-09-03',
  8,
  2,
  1
),
(
  3,
  'Mengenal Reksa Dana untuk Pemula',
  'Investasi',
  'Penjelasan mudah tentang cara kerja reksa dana, jenis-jenisnya, konsep diversifikasi, dan cara memilih produk untuk pemula.',
  'Banyak orang menunda berinvestasi karena menganggap investasi membutuhkan modal besar dan pengetahuan pasar modal yang rumit. Padahal, ada instrumen yang dirancang khusus agar pemula bisa mulai berinvestasi dengan modal terjangkau dan dikelola oleh tenaga profesional, yaitu reksa dana. Reksa dana adalah wadah yang menghimpun dana dari banyak investor untuk kemudian diinvestasikan ke dalam berbagai instrumen pasar uang, obligasi, atau saham oleh Manajer Investasi yang berizin resmi dari OJK.

Salah satu keunggulan utama reksa dana adalah diversifikasi otomatis. Jika Anda membeli satu unit reksa dana, uang Anda langsung tersebar ke puluhan aset sekaligus. Dengan cara ini, risiko kerugian akibat penurunan satu aset tertentu dapat ditekan. Selain itu, modal awalnya sangat ramah pemula; banyak platform resmi memungkinkan Anda mulai berinvestasi hanya dengan sepuluh ribu hingga seratus ribu rupiah.

Secara umum, ada empat jenis reksa dana yang perlu Anda kenal. Pertama, reksa dana pasar uang (RDPU) yang menempatkan dana pada deposito dan surat utang jatuh tempo di bawah satu tahun. Risikonya paling rendah dan cocok untuk tujuan jangka pendek di bawah satu tahun atau sebagai tempat parkir dana darurat. Kedua, reksa dana pendapatan tetap (RDPT) yang mayoritas dananya berada di obligasi. Fluktuasinya sedang dan cocok untuk tujuan jangka menengah 1 hingga 3 tahun.

Ketiga, reksa dana campuran yang mengombinasikan saham, obligasi, dan pasar uang untuk target 3 hingga 5 tahun. Keempat, reksa dana saham (RDS) yang minimal 80% portofolionya berada di saham. Potensi imbal hasilnya paling tinggi dalam jangka panjang (di atas 5 tahun), tetapi fluktuasinya juga paling besar dalam jangka pendek.

Dalam berinvestasi reksa dana, efek bunga majemuk (compounding) bekerja optimal bila Anda konsisten berinvestasi secara rutin setiap bulan dan tidak terburu-buru mencairkan saat pasar bergejolak. Sebelum membeli, selalu periksa legalitas platform di OJK, baca prospektus dan fund fact sheet, serta sesuaikan jenis reksa dana dengan profil risiko dan jangka waktu tujuan keuangan Anda.',
  'Tim Finova',
  '2026-09-05',
  12,
  3,
  1
),
(
  4,
  'Utang Produktif vs Konsumtif',
  'Utang',
  'Memahami perbedaan utang produktif dan konsumtif, batas rasio cicilan sehat, serta strategi melunasi utang secara terstruktur.',
  'Utang sering dianggap sebagai sesuatu yang sepenuhnya buruk dalam keuangan pribadi. Kenyataannya, utang hanyalah alat keuangan yang dampaknya bergantung pada bagaimana kita menggunakannya. Memahami perbedaan antara utang produktif dan utang konsumtif akan membantu Anda menjaga kesehatan finansial sekaligus menghindari jebakan cicilan yang mencekik arus kas bulanan.

Utang produktif adalah utang yang digunakan untuk membiayai hal-hal yang nilainya berpotensi meningkat di masa depan atau menghasilkan arus kas tambahan. Contohnya adalah pinjaman modal usaha yang jelas perhitungannya, kredit kepemilikan rumah (KPR) dengan cicilan yang sesuai kemampuan, atau pinjaman pendidikan yang meningkatkan keterampilan dan potensi penghasilan Anda. Meski disebut produktif, utang jenis ini tetap memiliki risiko jika perhitungannya meleset atau bunganya terlalu tinggi.

Sebaliknya, utang konsumtif adalah utang yang dipakai untuk membeli barang atau gaya hidup yang nilainya langsung menyusut dan tidak menghasilkan pemasukan. Contoh yang sering ditemui adalah cicilan ponsel terbaru demi gengsi, paylater untuk belanja impulsif, atau utang kartu kredit untuk liburan yang di luar kemampuan bayar. Utang konsumtif membebani penghasilan masa depan Anda dengan bunga tanpa memberikan nilai tambah finansial.

Agar keuangan tetap sehat, perhatikan rasio cicilan utang terhadap penghasilan bulanan. Batas aman maksimal total seluruh cicilan utang adalah 30% dari penghasilan bersih bulanan. Jika penghasilan Anda Rp5.000.000 per bulan, maka total seluruh cicilan sebaiknya tidak melebihi Rp1.500.000. Melebihi batas ini akan mempersempit ruang untuk kebutuhan pokok dan tabungan.

Jika saat ini Anda memiliki beberapa utang sekaligus, ada dua strategi pelunasan yang populer. Pertama, metode snowball, yaitu melunasi utang dengan saldo terkecil lebih dulu untuk membangun motivasi psikologis. Kedua, metode avalanche, yaitu memprioritaskan utang dengan suku bunga tertinggi agar total bunga yang dibayar menjadi lebih hemat. Pada kedua metode tersebut, Anda tetap wajib membayar cicilan minimum utang lainnya tepat waktu agar tidak terkena denda keterlambatan dan menjaga riwayat kredit tetap bersih. Pilihlah metode yang paling membuat Anda konsisten hingga seluruh utang lunas.',
  'Tim Finova',
  '2026-09-08',
  7,
  4,
  0
),
(
  5,
  'Mengenal Asuransi untuk Pemula',
  'Proteksi',
  'Mengapa proteksi asuransi penting sebelum berinvestasi, jenis-jenis asuransi dasar, serta cara memahami premi dan polis.',
  'Banyak pemula bersemangat mengumpulkan tabungan dan investasi, tetapi lupa melindungi kekayaan yang sudah susah payah dibangun. Padahal, satu kejadian sakit berat atau kecelakaan dapat menghabiskan tabungan bertahun-tahun dalam hitungan hari. Di sinilah fungsi utama asuransi berperan, yaitu mengalihkan risiko keuangan dari diri Anda atau keluarga kepada perusahaan asuransi. Asuransi bukan sarana mencari untung atau investasi cepat, melainkan bentuk perlindungan finansial.

Dalam sistem asuransi, Anda membayar sejumlah uang secara rutin yang disebut premi. Sebagai gantinya, perusahaan asuransi menerbitkan polis, yaitu kontrak tertulis yang menjelaskan hak, kewajiban, manfaat pertanggungan, serta pengecualian klaim. Jika risiko yang dipertanggungkan terjadi sesuai ketentuan polis, perusahaan asuransi akan membayarkan manfaat atau uang pertanggungan.

Ada beberapa jenis asuransi dasar yang paling relevan bagi pemula. Pertama adalah asuransi kesehatan, yang menanggung biaya rawat inap, operasi, atau pengobatan sesuai batas manfaat. Di Indonesia, langkah paling dasar adalah memastikan kepesertaan aktif BPJS Kesehatan sebelum mempertimbangkan asuransi kesehatan swasta sebagai pelengkap. Kedua adalah asuransi jiwa, yang memberikan uang pertanggungan kepada ahli waris apabila tertanggung meninggal dunia. Asuransi jiwa sangat penting bagi tulang punggung keluarga yang memiliki tanggungan finansial, tetapi belum mendesak jika Anda belum memiliki tanggungan siapa pun.

Ketiga adalah asuransi kerugian atau aset, seperti asuransi kendaraan atau asuransi rumah, yang melindungi aset bernilai besar dari risiko pencurian, kebakaran, atau kecelakaan. Bagi pemula, sebaiknya dahulukan produk asuransi murni daripada produk yang menggabungkan asuransi dan investasi (unit link) apabila Anda belum memahami struktur biayanya secara menyeluruh.

Sebelum membeli polis asuransi, pastikan perusahaan asuransi tersebut berizin dan diawasi oleh OJK. Baca dengan teliti masa tunggu (waiting period), batas plafon tahunan, mekanisme cashless atau reimbursement, serta daftar pengecualian agar tidak terjadi kesalahpahaman saat mengajukan klaim di kemudian hari. Sesuaikan besar premi dengan kemampuan anggaran bulanan Anda agar proteksi tetap berjalan lancar tanpa mengganggu pos kebutuhan pokok maupun tabungan rutin.',
  'Tim Finova',
  '2026-09-10',
  8,
  5,
  0
),
(
  6,
  'Merencanakan Tujuan Keuangan',
  'Perencanaan',
  'Cara menyusun tujuan keuangan jangka pendek, menengah, dan panjang dengan metode SMART serta memperhitungkan dampak inflasi.',
  'Menabung dan berinvestasi tanpa tujuan yang jelas sering membuat kita mudah menyerah di tengah jalan. Merencanakan tujuan keuangan membantu memberi arah pada setiap rupiah yang Anda sisihkan. Dengan rencana yang terstruktur, Anda dapat menentukan berapa besar dana yang perlu disiapkan, berapa lama waktunya, dan instrumen apa yang paling tepat digunakan.

Langkah pertama adalah mengelompokkan tujuan berdasarkan jangka waktu. Tujuan jangka pendek (kurang dari 1 tahun) misalnya menyiapkan dana darurat awal, membeli perlengkapan kerja, atau dana mudik. Tujuan jangka menengah (1 hingga 5 tahun) misalnya dana pernikahan, uang muka rumah, atau biaya pendidikan lanjutan. Sedangkan tujuan jangka panjang (lebih dari 5 tahun) mencakup dana pensiun atau kemandirian finansial.

Agar tujuan tidak sekadar menjadi angan-angan, gunakan prinsip SMART: Specific (spesifik), Measurable (terukur), Achievable (dapat dicapai), Relevant (relevan dengan kondisi Anda), dan Time-bound (memiliki batas waktu). Sebagai contoh, alih-alih berkata ingin punya banyak tabungan, ubahlah menjadi target mengumpulkan Rp12.000.000 dalam 12 bulan dengan menyisihkan Rp1.000.000 setiap bulan untuk dana darurat.

Dalam menyusun rencana jangka menengah dan panjang, Anda wajib memperhitungkan inflasi. Inflasi adalah kenaikan harga barang dan jasa secara umum dari waktu ke waktu yang menyebabkan daya beli uang tunai menurun. Jika uang hanya disimpan dalam bentuk tunai atau tabungan berbunga sangat rendah selama bertahun-tahun, nilainya akan tergerus oleh inflasi. Karena itu, tujuan jangka pendek sebaiknya ditempatkan pada instrumen aman dan likuid, sementara tujuan jangka panjang ditempatkan pada instrumen investasi yang imbal hasilnya berpotensi melampaui laju inflasi.

Terakhir, susun skala prioritas. Dahulukan arus kas yang sehat, proteksi dasar, dan dana darurat sebelum mengejar tujuan gaya hidup atau investasi berisiko tinggi. Lakukan evaluasi rencana keuangan setiap enam hingga dua belas bulan, atau setiap kali terjadi perubahan besar dalam penghasilan dan kebutuhan hidup Anda. Dengan disiplin mengevaluasi progres secara berkala, setiap tujuan keuangan akan terasa lebih realistis dan terukur untuk dicapai.',
  'Tim Finova',
  '2026-09-12',
  9,
  6,
  0
);

-- ---------------------------------------------------------------------
-- 2. Tabel kuis (6 kuis, satu per kategori ENUM)
-- ---------------------------------------------------------------------
INSERT INTO kuis (kuis_id, judul_kuis, deskripsi, kategori, urutan, is_aktif) VALUES
(1, 'Kuis Anggaran 50/30/20',            'Uji pemahaman Anda tentang pembagian pos kebutuhan, keinginan, dan tabungan.',       'Anggaran',    1, 1),
(2, 'Kuis Dana Darurat dan Menabung',    'Uji pemahaman Anda tentang target dana darurat, kebiasaan menabung, dan likuiditas.',  'Menabung',    2, 1),
(3, 'Kuis Dasar Investasi Reksa Dana',   'Uji pemahaman Anda tentang reksa dana, diversifikasi, risiko, dan bunga majemuk.',     'Investasi',   3, 1),
(4, 'Kuis Manajemen Utang Sehat',        'Uji pemahaman Anda tentang utang produktif, rasio cicilan sehat, dan pelunasan.',     'Utang',       4, 1),
(5, 'Kuis Mengenal Asuransi',            'Uji pemahaman Anda tentang fungsi proteksi asuransi, jenis dasar, premi, dan polis.', 'Proteksi',    5, 1),
(6, 'Kuis Perencanaan Tujuan Keuangan',  'Uji pemahaman Anda tentang tujuan SMART, dampak inflasi, dan prioritas keuangan.',    'Perencanaan', 6, 1);

-- ---------------------------------------------------------------------
-- 3. Tabel topik_kuis (3 subtopik per kuis = 18 baris)
-- ---------------------------------------------------------------------
INSERT INTO topik_kuis (topik_id, kuis_id, nama_topik) VALUES
-- Kuis 1: Anggaran
(1,  1, 'Aturan 50/30/20'),
(2,  1, 'Kebutuhan vs Keinginan'),
(3,  1, 'Evaluasi Anggaran'),
-- Kuis 2: Menabung
(4,  2, 'Dana Darurat'),
(5,  2, 'Kebiasaan Menabung'),
(6,  2, 'Instrumen Simpanan'),
-- Kuis 3: Investasi
(7,  3, 'Reksa Dana'),
(8,  3, 'Risiko dan Diversifikasi'),
(9,  3, 'Bunga Majemuk'),
-- Kuis 4: Utang
(10, 4, 'Utang Produktif vs Konsumtif'),
(11, 4, 'Rasio Cicilan Sehat'),
(12, 4, 'Strategi Pelunasan'),
-- Kuis 5: Proteksi
(13, 5, 'Konsep Asuransi'),
(14, 5, 'Jenis Asuransi Dasar'),
(15, 5, 'Polis dan Premi'),
-- Kuis 6: Perencanaan
(16, 6, 'Tujuan Keuangan SMART'),
(17, 6, 'Inflasi dan Nilai Uang'),
(18, 6, 'Prioritas Keuangan');

-- ---------------------------------------------------------------------
-- 4. Tabel soal (60 soal: 10 per kuis; memuat 10 soal dari lib/data.dart)
--    Distribusi jawaban_benar: A=15, B=15, C=15, D=15
-- ---------------------------------------------------------------------
INSERT INTO soal (
  soal_id, kuis_id, materi_id, topik, pertanyaan,
  pilihan_a, pilihan_b, pilihan_c, pilihan_d, jawaban_benar
) VALUES
-- ==================== KUIS 1: ANGGARAN (materi_id = 1) ====================
(1, 1, 1, 'Aturan 50/30/20',
 'Pada aturan 50/30/20, angka 20 dialokasikan untuk...',
 'Kebutuhan', 'Keinginan', 'Tabungan dan investasi', 'Hiburan', 'C'),
(2, 1, 1, 'Aturan 50/30/20',
 'Dalam metode anggaran 50/30/20, porsi 50% digunakan untuk membiayai...',
 'Kebutuhan pokok sehari-hari', 'Liburan dan hobi', 'Investasi saham agresif', 'Cicilan barang mewah', 'A'),
(3, 1, 1, 'Aturan 50/30/20',
 'Basis penghasilan yang sebaiknya dipakai saat menghitung porsi 50/30/20 adalah...',
 'Total bonus tahunan saja', 'Penghasilan bersih setelah pajak dan potongan wajib', 'Limit kartu kredit', 'Total aset yang dimiliki', 'B'),
(4, 1, 1, 'Kebutuhan vs Keinginan',
 'Manakah dari pengeluaran berikut yang termasuk kategori kebutuhan pokok?',
 'Langganan layanan streaming film', 'Nongkrong di kafe setiap akhir pekan', 'Upgrade ponsel setiap tahun', 'Bahan makanan pokok dan tagihan listrik', 'D'),
(5, 1, 1, 'Kebutuhan vs Keinginan',
 'Mengapa anggaran tetap menyediakan porsi 30% untuk keinginan?',
 'Agar seluruh gaji habis sebelum akhir bulan', 'Supaya tidak perlu lagi menabung', 'Agar pengelola anggaran tidak merasa terlalu terkekang saat berhemat', 'Untuk menggantikan pos kebutuhan pokok', 'C'),
(6, 1, 1, 'Kebutuhan vs Keinginan',
 'Contoh pengeluaran yang termasuk kategori keinginan (wants) adalah...',
 'Iuran BPJS Kesehatan wajib', 'Ongkos transportasi menuju tempat kerja', 'Biaya sewa tempat tinggal bulanan', 'Membeli tiket konser dan kopi kekinian', 'D'),
(7, 1, 1, 'Evaluasi Anggaran',
 'Langkah awal paling efektif sebelum menyusun anggaran bulanan adalah...',
 'Membuka banyak kartu kredit baru', 'Mencatat seluruh pemasukan dan pengeluaran secara jujur', 'Membeli barang diskon terlebih dahulu', 'Menunggu gaji naik dua kali lipat', 'B'),
(8, 1, 1, 'Evaluasi Anggaran',
 'Jika total kebutuhan pokok saat ini melebihi 50% penghasilan, langkah yang paling bijak adalah...',
 'Mengevaluasi pos pengeluaran mana yang masih bisa dihemat secara bertahap', 'Menghentikan seluruh tabungan selamanya', 'Menambah utang konsumtif untuk menutup selisih', 'Mengabaikan pencatatan keuangan', 'A'),
(9, 1, 1, 'Evaluasi Anggaran',
 'Kapan waktu terbaik menyisihkan porsi 20% tabungan dan investasi?',
 'Saat masih ada sisa uang di akhir bulan', 'Hanya saat mendapat THR atau bonus', 'Di awal bulan segera setelah menerima penghasilan', 'Setiap dua tahun sekali', 'C'),
(10, 1, 1, 'Aturan 50/30/20',
 'Jika penghasilan bersih seseorang Rp6.000.000 per bulan, berapakah alokasi ideal untuk pos tabungan dan investasi menurut aturan 50/30/20?',
 'Rp600.000', 'Rp3.000.000', 'Rp1.800.000', 'Rp1.200.000', 'D'),

-- ==================== KUIS 2: MENABUNG (materi_id = 2) ====================
(11, 2, 2, 'Dana Darurat',
 'Berapa jumlah dana darurat yang ideal untuk seseorang yang belum memiliki tanggungan?',
 '1 bulan pengeluaran', '3–6 bulan pengeluaran', '12 bulan pendapatan', 'Sebesar limit kartu kredit', 'B'),
(12, 2, 2, 'Kebiasaan Menabung',
 'Cara terbaik menjaga konsistensi menabung adalah...',
 'Menabung sisa uang di akhir bulan', 'Transfer otomatis saat menerima pendapatan', 'Menabung saat sempat', 'Menunggu bonus', 'B'),
(13, 2, 2, 'Dana Darurat',
 'Manakah kondisi berikut yang tepat untuk menggunakan dana darurat?',
 'Kehilangan pekerjaan atau biaya pengobatan mendesak', 'Membeli tiket promo liburan akhir tahun', 'Mengganti ponsel yang masih berfungsi baik', 'Merayakan ulang tahun di restoran mewah', 'A'),
(14, 2, 2, 'Dana Darurat',
 'Patokan utama dalam menghitung besaran dana darurat adalah...',
 'Total limit kartu kredit', 'Total pengeluaran rutin bulanan', 'Harga kendaraan impian', 'Jumlah pinjaman teman', 'B'),
(15, 2, 2, 'Dana Darurat',
 'Jika seseorang sudah menikah dan memiliki tanggungan anak, kisaran dana darurat yang disarankan adalah...',
 '1–2 bulan pengeluaran', '3–4 bulan pengeluaran', '9–12 bulan pengeluaran', 'Cukup setengah bulan gaji', 'C'),
(16, 2, 2, 'Instrumen Simpanan',
 'Karakteristik terpenting dari instrumen penyimpanan dana darurat adalah...',
 'Aman dan likuid atau mudah dicairkan kapan saja', 'Berisiko sangat tinggi dengan fluktuasi harian ekstrem', 'Terkunci minimal 10 tahun tanpa bisa ditarik', 'Bergantung pada harga aset spekulatif', 'A'),
(17, 2, 2, 'Instrumen Simpanan',
 'Mengapa dana darurat sebaiknya dipisahkan dari rekening transaksi harian?',
 'Agar biaya admin bank menjadi lebih mahal', 'Supaya tidak bisa dilihat saldonya', 'Agar tidak tercampur dan tidak sengaja terpakai untuk belanja rutin', 'Karena peraturan melarang memiliki satu rekening', 'C'),
(18, 2, 2, 'Instrumen Simpanan',
 'Instrumen berikut yang paling TIDAK cocok untuk menyimpan seluruh dana darurat adalah...',
 'Tabungan bank terpisah', 'Reksa dana pasar uang', 'Deposito berjangka pendek yang mudah dicairkan', 'Saham spekulatif berisiko tinggi', 'D'),
(19, 2, 2, 'Kebiasaan Menabung',
 'Bagi pemula yang memulai dana darurat dari nol, strategi yang paling realistis adalah...',
 'Menunggu gaji besar baru mulai menabung', 'Menghentikan semua kebutuhan pokok', 'Meminjam uang untuk mengisi dana darurat', 'Memecah target besar menjadi target kecil bertahap dan konsisten', 'D'),
(20, 2, 2, 'Kebiasaan Menabung',
 'Setelah terpaksa menggunakan sebagian dana darurat untuk keadaan mendesak, langkah berikutnya adalah...',
 'Membiarkannya kosong selamanya', 'Menutup rekening dana darurat', 'Memprioritaskan mengisi kembali dana darurat yang terpakai', 'Menggunakan sisa dana darurat untuk belanja hiburan', 'C'),

-- ==================== KUIS 3: INVESTASI (materi_id = 3) ====================
(21, 3, 3, 'Bunga Majemuk',
 'Apa yang dimaksud dengan bunga majemuk?',
 'Bunga dihitung hanya dari pokok', 'Bunga dihitung dari pokok ditambah bunga sebelumnya', 'Bunga tetap setiap tahun', 'Biaya administrasi bulanan', 'B'),
(22, 3, 3, 'Risiko dan Diversifikasi',
 'Tujuan utama diversifikasi investasi adalah...',
 'Menjamin untung besar', 'Menyebar risiko', 'Menghindari pajak', 'Mempercepat pencairan', 'B'),
(23, 3, 3, 'Reksa Dana',
 'Reksa dana pasar uang paling cocok untuk tujuan...',
 'Jangka pendek berisiko rendah', 'Spekulasi tinggi', 'Jangka panjang 20 tahun', 'Menggandakan modal cepat', 'A'),
(24, 3, 3, 'Reksa Dana',
 'Pihak profesional yang bertugas mengelola portofolio dana investor pada produk reksa dana adalah...',
 'Teller bank', 'Agen properti', 'Notaris', 'Manajer Investasi', 'D'),
(25, 3, 3, 'Reksa Dana',
 'Lembaga yang mengawasi dan memberi izin operasional Manajer Investasi serta produk reksa dana di Indonesia adalah...',
 'Otoritas Jasa Keuangan (OJK)', 'Kementerian Perhubungan', 'Badan Pusat Statistik', 'Dinas Kependudukan', 'A'),
(26, 3, 3, 'Reksa Dana',
 'Jenis reksa dana yang minimal 80% portofolionya ditempatkan pada saham dan cocok untuk jangka panjang di atas 5 tahun adalah...',
 'Reksa dana pasar uang', 'Reksa dana pendapatan tetap', 'Reksa dana saham', 'Tabungan berjangka', 'C'),
(27, 3, 3, 'Risiko dan Diversifikasi',
 'Hubungan umum antara potensi imbal hasil (return) dan risiko dalam investasi adalah...',
 'Berbanding terbalik, risiko tinggi selalu untung kecil', 'Tidak ada hubungan sama sekali', 'Semakin tinggi potensi imbal hasil, semakin tinggi pula risikonya', 'Semua investasi dijamin bebas risiko kerugian', 'C'),
(28, 3, 3, 'Risiko dan Diversifikasi',
 'Sebelum memilih produk reksa dana, dokumen ringkas kinerja dan komposisi aset yang perlu dibaca investor adalah...',
 'Struk belanja', 'Faktur pajak kendaraan', 'Kartu garansi elektronik', 'Fund fact sheet dan prospektus', 'D'),
(29, 3, 3, 'Bunga Majemuk',
 'Faktor utama yang membuat efek bunga majemuk bekerja semakin optimal adalah...',
 'Sering menarik dana setiap minggu', 'Menunggu hingga usia pensiun baru mulai', 'Jangka waktu investasi yang panjang dan konsistensi berinvestasi', 'Mengganti instrumen setiap hari', 'C'),
(30, 3, 3, 'Reksa Dana',
 'Jika Anda memiliki tujuan keuangan dalam waktu 2–3 tahun dengan toleransi risiko sedang, jenis reksa dana yang paling sesuai adalah...',
 'Reksa dana pendapatan tetap', 'Reksa dana saham agresif', 'Aset kripto berisiko tinggi', 'Kontrak berjangka komoditas', 'A'),

-- ==================== KUIS 4: UTANG (materi_id = 4) ====================
(31, 4, 4, 'Rasio Cicilan Sehat',
 'Berapa batas sehat cicilan utang terhadap penghasilan bulanan?',
 'Maksimal 30%', 'Minimal 60%', 'Maksimal 80%', 'Tidak ada batas', 'A'),
(32, 4, 4, 'Utang Produktif vs Konsumtif',
 'Contoh utang produktif adalah...',
 'Cicilan gadget untuk gaya hidup', 'Modal usaha yang menghasilkan pendapatan', 'Kartu kredit untuk belanja impulsif', 'Pinjaman liburan', 'B'),
(33, 4, 4, 'Utang Produktif vs Konsumtif',
 'Ciri utama utang konsumtif adalah...',
 'Membantu menghasilkan arus kas tambahan secara rutin', 'Nilainya selalu meningkat berlipat ganda dalam sebulan', 'Dipakai untuk barang atau gaya hidup yang nilainya menyusut dan tidak menghasilkan pemasukan', 'Selalu bebas dari bunga dan denda', 'C'),
(34, 4, 4, 'Utang Produktif vs Konsumtif',
 'Mengapa KPR rumah tinggal sering dikategorikan lebih sehat dibanding cicilan barang konsumsi harian?',
 'Karena KPR tidak perlu dibayar lunas', 'Karena aset properti berpotensi mempertahankan atau menaikkan nilai jangka panjang', 'Karena KPR bebas bunga selamanya', 'Karena KPR tidak memengaruhi arus kas', 'B'),
(35, 4, 4, 'Rasio Cicilan Sehat',
 'Jika penghasilan bersih Anda Rp8.000.000 per bulan, berapakah batas maksimal total seluruh cicilan utang agar tetap sehat?',
 'Rp1.000.000', 'Rp6.400.000', 'Rp4.800.000', 'Rp2.400.000', 'D'),
(36, 4, 4, 'Rasio Cicilan Sehat',
 'Dampak langsung jika total cicilan utang melebihi 30% penghasilan bulanan adalah...',
 'Ruang untuk kebutuhan pokok dan tabungan menjadi tertekan', 'Dana darurat otomatis bertambah', 'Skor kredit langsung sempurna', 'Pengeluaran pokok menjadi gratis', 'A'),
(37, 4, 4, 'Strategi Pelunasan',
 'Strategi melunasi utang dengan memprioritaskan utang yang memiliki suku bunga tertinggi terlebih dahulu disebut metode...',
 'Snowball', 'Avalanche', 'Dollar cost averaging', 'Budgeting', 'B'),
(38, 4, 4, 'Strategi Pelunasan',
 'Keunggulan utama metode snowball dalam melunasi beberapa utang sekaligus adalah...',
 'Mengabaikan cicilan minimum utang lain', 'Menghapus bunga secara otomatis tanpa pembayaran', 'Memberikan dorongan motivasi cepat karena utang terkecil lebih cepat lunas', 'Menambah utang baru untuk menutup utang lama', 'C'),
(39, 4, 4, 'Strategi Pelunasan',
 'Dalam menjalankan metode snowball maupun avalanche, kewajiban yang tetap harus dilakukan terhadap utang lainnya adalah...',
 'Menunda pembayaran hingga ditagih', 'Mengganti nama peminjam', 'Menutup seluruh rekening bank', 'Membayar minimal cicilan minimum setiap bulan tepat waktu', 'D'),
(40, 4, 4, 'Utang Produktif vs Konsumtif',
 'Langkah terbaik sebelum memutuskan mengambil cicilan baru adalah...',
 'Memastikan cicilan tersebut masih di bawah batas 30% penghasilan dan benar-benar dibutuhkan', 'Langsung mengajukan tanpa membaca bunga dan biaya admin', 'Mengandalkan pinjaman lain untuk membayar cicilan pertama', 'Menunggu hingga saldo tabungan nol', 'A'),

-- ==================== KUIS 5: PROTEKSI (materi_id = 5) ====================
(41, 5, 5, 'Konsep Asuransi',
 'Fungsi utama asuransi adalah...',
 'Sarana investasi tercepat', 'Mengalihkan risiko keuangan', 'Mengurangi pengeluaran harian', 'Menambah penghasilan', 'B'),
(42, 5, 5, 'Konsep Asuransi',
 'Mengapa proteksi asuransi sebaiknya dimiliki sebelum fokus mengejar investasi berisiko tinggi?',
 'Karena asuransi menjamin imbal hasil 100% per tahun', 'Supaya premi asuransi dikembalikan dua kali lipat setiap bulan', 'Karena investasi dilarang jika belum punya asuransi', 'Agar tabungan dan investasi tidak habis terkuras saat terjadi risiko sakit berat atau kecelakaan', 'D'),
(43, 5, 5, 'Konsep Asuransi',
 'Pihak yang menerima pengalihan risiko keuangan dan berkewajiban membayarkan manfaat sesuai perjanjian adalah...',
 'Perusahaan asuransi', 'Toko ritel', 'Lembaga survei', 'Kantor pos', 'A'),
(44, 5, 5, 'Jenis Asuransi Dasar',
 'Jenis asuransi yang memberikan uang pertanggungan kepada ahli waris apabila tertanggung meninggal dunia adalah...',
 'Asuransi kendaraan', 'Asuransi perjalanan', 'Asuransi jiwa', 'Asuransi pengiriman barang', 'C'),
(45, 5, 5, 'Jenis Asuransi Dasar',
 'Siapakah kelompok yang paling membutuhkan asuransi jiwa?',
 'Pelajar yang belum memiliki penghasilan maupun tanggungan', 'Anak balita', 'Orang yang tidak memiliki tanggungan sama sekali', 'Tulang punggung keluarga yang menanggung kebutuhan finansial anggota keluarga lain', 'D'),
(46, 5, 5, 'Jenis Asuransi Dasar',
 'Langkah proteksi kesehatan paling dasar yang wajib dipastikan aktif terlebih dahulu oleh warga Indonesia adalah...',
 'Asuransi kendaraan mewah', 'Asuransi barang elektronik', 'Kepesertaan BPJS Kesehatan', 'Kredit tanpa agunan', 'C'),
(47, 5, 5, 'Polis dan Premi',
 'Sejumlah uang yang dibayarkan pemegang polis secara rutin kepada perusahaan asuransi disebut...',
 'Dividen', 'Pajak bumi dan bangunan', 'Kupon obligasi', 'Premi', 'D'),
(48, 5, 5, 'Polis dan Premi',
 'Dokumen kontrak resmi yang memuat hak, kewajiban, manfaat pertanggungan, dan pengecualian asuransi disebut...',
 'Faktur penjualan', 'Surat jalan', 'Slip gaji', 'Polis asuransi', 'D'),
(49, 5, 5, 'Polis dan Premi',
 'Apa yang dimaksud dengan masa tunggu (waiting period) dalam polis asuransi kesehatan?',
 'Waktu antrean di rumah sakit', 'Periode awal setelah polis aktif ketika manfaat penyakit tertentu belum dapat diklaim', 'Masa pensiun nasabah', 'Batas waktu maksimal membayar pajak', 'B'),
(50, 5, 5, 'Polis dan Premi',
 'Hal penting yang harus dicek pemula sebelum membeli produk asuransi adalah...',
 'Legalitas perusahaan di OJK, manfaat pertanggungan, premi, dan daftar pengecualian', 'Warna brosur dan nama agen saja', 'Janji keuntungan investasi tidak terbatas', 'Apakah ada hadiah langsung tanpa membaca polis', 'A'),

-- ==================== KUIS 6: PERENCANAAN (materi_id = 6) ====================
(51, 6, 6, 'Inflasi dan Nilai Uang',
 'Apa dampak inflasi terhadap uang tunai yang disimpan?',
 'Nilainya naik', 'Daya belinya menurun', 'Tidak berubah', 'Bertambah otomatis', 'B'),
(52, 6, 6, 'Tujuan Keuangan SMART',
 'Dalam prinsip penyusunan tujuan keuangan SMART, huruf S dan M merupakan singkatan dari...',
 'Simple dan Modern', 'Specific dan Measurable', 'Safe dan Maximum', 'Short dan Monthly', 'B'),
(53, 6, 6, 'Tujuan Keuangan SMART',
 'Manakah contoh tujuan keuangan yang memenuhi prinsip SMART?',
 'Saya ingin kaya raya suatu hari nanti', 'Saya ingin menabung kalau ada uang sisa', 'Saya ingin mengumpulkan Rp12.000.000 dalam 12 bulan dengan menabung Rp1.000.000 per bulan', 'Saya ingin belanja lebih sedikit tahun ini', 'C'),
(54, 6, 6, 'Tujuan Keuangan SMART',
 'Tujuan keuangan yang memiliki jangka waktu kurang dari 1 tahun, seperti menyiapkan dana mudik atau dana darurat awal, termasuk tujuan...',
 'Jangka pendek', 'Jangka menengah', 'Jangka panjang', 'Tanpa batas waktu', 'A'),
(55, 6, 6, 'Tujuan Keuangan SMART',
 'Menyiapkan dana pensiun yang baru akan digunakan 20 tahun lagi termasuk kategori tujuan keuangan...',
 'Jangka harian', 'Jangka pendek', 'Jangka menengah', 'Jangka panjang', 'D'),
(56, 6, 6, 'Inflasi dan Nilai Uang',
 'Untuk tujuan keuangan jangka panjang di atas 5 tahun, mengapa menyimpan seluruh dana hanya di tabungan biasa kurang optimal?',
 'Karena bunga tabungan biasa umumnya lebih rendah daripada laju inflasi', 'Karena tabungan biasa tidak bisa ditarik', 'Karena bank melarang saldo mengendap lebih dari setahun', 'Karena uang di tabungan selalu terkena denda 50%', 'A'),
(57, 6, 6, 'Inflasi dan Nilai Uang',
 'Jika laju inflasi tahunan sekitar 4%, maka harga barang yang tahun ini Rp100.000 tahun depan diperkirakan menjadi sekitar...',
 'Rp96.000', 'Rp100.000', 'Rp104.000', 'Rp140.000', 'C'),
(58, 6, 6, 'Prioritas Keuangan',
 'Urutan prioritas fondasi perencanaan keuangan yang paling tepat bagi pemula adalah...',
 'Investasi berisiko tinggi dulu, baru atur arus kas dan dana darurat', 'Arus kas sehat, proteksi dasar, dan dana darurat sebelum tujuan gaya hidup', 'Membeli barang mewah dulu baru menabung', 'Mengambil utang konsumtif untuk mulai berinvestasi', 'B'),
(59, 6, 6, 'Prioritas Keuangan',
 'Mengapa instrumen untuk tujuan jangka pendek sebaiknya berbeda dengan instrumen untuk tujuan jangka panjang?',
 'Karena tujuan jangka pendek butuh keamanan dan likuiditas, sedangkan jangka panjang butuh pertumbuhan melampaui inflasi', 'Karena peraturan melarang menabung untuk jangka pendek', 'Karena tujuan jangka panjang tidak membutuhkan dana', 'Agar biaya administrasi menjadi dua kali lipat', 'A'),
(60, 6, 6, 'Prioritas Keuangan',
 'Seberapa sering sebaiknya seseorang meninjau ulang rencana keuangannya?',
 'Tidak perlu pernah ditinjau lagi setelah dibuat', 'Hanya jika sudah mendekati usia 70 tahun', 'Setiap hari setiap jam', 'Setiap 6–12 bulan atau saat ada perubahan besar dalam penghasilan dan kebutuhan', 'D');


-- =====================================================================
-- QUERY VERIFIKASI
-- =====================================================================

-- 1) Verifikasi jumlah baris pada seluruh 10 tabel
SELECT 'users' AS tabel, COUNT(*) AS jumlah_baris FROM users
UNION ALL SELECT 'kategori_transaksi', COUNT(*) FROM kategori_transaksi
UNION ALL SELECT 'transaksi', COUNT(*) FROM transaksi
UNION ALL SELECT 'materi', COUNT(*) FROM materi
UNION ALL SELECT 'progress_materi', COUNT(*) FROM progress_materi
UNION ALL SELECT 'kuis', COUNT(*) FROM kuis
UNION ALL SELECT 'topik_kuis', COUNT(*) FROM topik_kuis
UNION ALL SELECT 'soal', COUNT(*) FROM soal
UNION ALL SELECT 'hasil_kuis', COUNT(*) FROM hasil_kuis
UNION ALL SELECT 'detail_hasil_kuis', COUNT(*) FROM detail_hasil_kuis;

-- 2) Verifikasi setiap kuis memiliki tepat 10 soal dan materi_id sesuai kategori
SELECT
  k.kuis_id,
  k.judul_kuis,
  k.kategori,
  COUNT(s.soal_id) AS jumlah_soal,
  COUNT(DISTINCT s.materi_id) AS jumlah_materi_terkait
FROM kuis AS k
LEFT JOIN soal AS s ON k.kuis_id = s.kuis_id
GROUP BY k.kuis_id, k.judul_kuis, k.kategori
ORDER BY k.kuis_id;

-- 3) Verifikasi distribusi kunci jawaban (A, B, C, D)
SELECT
  jawaban_benar,
  COUNT(*) AS jumlah_soal
FROM soal
GROUP BY jawaban_benar
ORDER BY jawaban_benar;
