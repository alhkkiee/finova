import 'package:flutter/material.dart';

class KategoriTrx {
  final int kategoriId;
  final String nama;
  const KategoriTrx(this.kategoriId, this.nama);
}

class Trx {
  final int? transaksiId;
  final int? kategoriId;
  final DateTime tanggal;
  final String deskripsi, kategori;
  final bool masuk;
  final int nominal;
  Trx(
    this.tanggal,
    this.deskripsi,
    this.kategori,
    this.masuk,
    this.nominal, {
    this.transaksiId,
    this.kategoriId,
  });
}

/// Parsing nilai DECIMAL dari MySQL (sering berupa String seperti "1500000.00") ke int rupiah.
int parseNominal(dynamic v) {
  if (v == null) return 0;
  if (v is int) return v;
  if (v is num) return v.round();
  final d = double.tryParse(v.toString().trim());
  return d?.round() ?? 0;
}

/// Parsing tanggal DATE `yyyy-MM-dd` secara lokal agar tidak bergeser zona waktu.
DateTime parseDateOnly(dynamic raw) {
  final s = raw?.toString().trim() ?? '';
  final datePart = s.length >= 10 ? s.substring(0, 10) : s;
  final parts = datePart.split('-');
  if (parts.length == 3) {
    final y = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    final d = int.tryParse(parts[2]);
    if (y != null && m != null && d != null) {
      return DateTime(y, m, d);
    }
  }
  return DateTime.now();
}

/// Format DateTime ke string `yyyy-MM-dd` untuk kolom DATE MySQL.
String formatDateOnly(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

class Artikel {
  final String judul, chip, filter;
  final int menit;
  const Artikel(this.judul, this.chip, this.filter, this.menit);
}

class HasilKuis {
  final DateTime waktu;
  final int benar, total;
  const HasilKuis(this.waktu, this.benar, this.total);
  int get skor => (benar * 100 / total).round();
}

class Soal {
  final String topik, tanya;
  final List<String> opsi;
  final int benar;
  const Soal(this.topik, this.tanya, this.opsi, this.benar);
}

String rp(int n) {
  final s = n.toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write('.');
    b.write(s[i]);
  }
  return 'Rp$b';
}

const _bln = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'];
const _blnPanjang = ['Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni', 'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'];
String tgl(DateTime d) => '${d.day.toString().padLeft(2, '0')} ${_bln[d.month - 1]} ${d.year}';
String tglPanjang(DateTime d) => '${d.day} ${_blnPanjang[d.month - 1]} ${d.year}';

/// State sementara (in-memory). Ganti dengan koneksi MySQL nanti.
class AppState extends ChangeNotifier {
  static final AppState I = AppState._();
  AppState._();

  int? userId;
  String namaLengkap = '';
  String nama = '';
  String email = '';

  String get inisial {
    final trimmed = namaLengkap.trim();
    if (trimmed.isEmpty) return 'F';
    final p = trimmed.split(RegExp(r'\s+'));
    return (p.first[0] + (p.length > 1 ? p.last[0] : '')).toUpperCase();
  }

  final List<String> kategori = [];
  final List<KategoriTrx> kategoriDetail = [];

  final List<Trx> transaksi = [];

  final List<HasilKuis> riwayatKuis = [];

  void setUser({
    required int id,
    required String namaLengkap,
    required String email,
    List<String>? kategoriList,
    List<KategoriTrx>? kategoriItems,
  }) {
    userId = id;
    this.namaLengkap = namaLengkap.trim();
    final parts = this.namaLengkap.split(RegExp(r'\s+'));
    nama = parts.isNotEmpty && parts.first.isNotEmpty ? parts.first : '';
    this.email = email.trim();
    kategoriDetail
      ..clear()
      ..addAll(kategoriItems ?? []);
    kategori
      ..clear()
      ..addAll(kategoriItems != null
          ? kategoriItems.map((e) => e.nama)
          : (kategoriList ?? []));
    transaksi.clear();
    riwayatKuis.clear();
    notifyListeners();
  }

  void setKategori(List<KategoriTrx> items) {
    kategoriDetail
      ..clear()
      ..addAll(items);
    kategori
      ..clear()
      ..addAll(items.map((e) => e.nama));
    notifyListeners();
  }

  void setTransaksi(List<Trx> items) {
    transaksi
      ..clear()
      ..addAll(items);
    notifyListeners();
  }

  void reset() {
    userId = null;
    namaLengkap = '';
    nama = '';
    email = '';
    kategoriDetail.clear();
    kategori.clear();
    transaksi.clear();
    riwayatKuis.clear();
    notifyListeners();
  }

  void tambahHasil(int benar, int total) {
    riwayatKuis.insert(0, HasilKuis(DateTime.now(), benar, total));
    notifyListeners();
  }

  void tambahTrx(Trx t) {
    transaksi.insert(0, t);
    notifyListeners();
  }

  void tambahKategori(String k) {
    if (k.trim().isEmpty || kategori.contains(k.trim())) return;
    kategori.add(k.trim());
    notifyListeners();
  }

  void hapusKategori(String k) {
    kategori.remove(k);
    notifyListeners();
  }

  void simpanProfil(String n, String e) {
    namaLengkap = n;
    nama = n.trim().split(RegExp(r'\s+')).first;
    email = e;
    notifyListeners();
  }
}

const artikelList = [
  Artikel('Membangun Dana Darurat dari Nol', 'Perencanaan', 'Menabung', 8),
  Artikel('Cara Membuat Anggaran 50/30/20', 'Anggaran', 'Anggaran', 10),
  Artikel('Mengenal Reksa Dana untuk Pemula', 'Investasi', 'Investasi', 12),
  Artikel('Utang Produktif vs Konsumtif', 'Utang', 'Utang', 7),
];

const soalList = [
  Soal('Dana darurat ideal', 'Berapa jumlah dana darurat yang ideal untuk seseorang yang belum memiliki tanggungan?',
      ['1 bulan pengeluaran', '3–6 bulan pengeluaran', '12 bulan pendapatan', 'Sebesar limit kartu kredit'], 1),
  Soal('Bunga majemuk', 'Apa yang dimaksud dengan bunga majemuk?',
      ['Bunga dihitung hanya dari pokok', 'Bunga dihitung dari pokok ditambah bunga sebelumnya', 'Bunga tetap setiap tahun', 'Biaya administrasi bulanan'], 1),
  Soal('Rasio utang sehat', 'Berapa batas sehat cicilan utang terhadap penghasilan bulanan?',
      ['Maksimal 30%', 'Minimal 60%', 'Maksimal 80%', 'Tidak ada batas'], 0),
  Soal('Diversifikasi investasi', 'Tujuan utama diversifikasi investasi adalah...',
      ['Menjamin untung besar', 'Menyebar risiko', 'Menghindari pajak', 'Mempercepat pencairan'], 1),
  Soal('Risiko inflasi', 'Apa dampak inflasi terhadap uang tunai yang disimpan?',
      ['Nilainya naik', 'Daya belinya menurun', 'Tidak berubah', 'Bertambah otomatis'], 1),
  Soal('Anggaran 50/30/20', 'Pada aturan 50/30/20, angka 20 dialokasikan untuk...',
      ['Kebutuhan', 'Keinginan', 'Tabungan dan investasi', 'Hiburan'], 2),
  Soal('Reksa dana pasar uang', 'Reksa dana pasar uang paling cocok untuk tujuan...',
      ['Jangka pendek berisiko rendah', 'Spekulasi tinggi', 'Jangka panjang 20 tahun', 'Menggandakan modal cepat'], 0),
  Soal('Utang produktif', 'Contoh utang produktif adalah...',
      ['Cicilan gadget untuk gaya hidup', 'Modal usaha yang menghasilkan pendapatan', 'Kartu kredit untuk belanja impulsif', 'Pinjaman liburan'], 1),
  Soal('Proteksi', 'Fungsi utama asuransi adalah...',
      ['Sarana investasi tercepat', 'Mengalihkan risiko keuangan', 'Mengurangi pengeluaran harian', 'Menambah penghasilan'], 1),
  Soal('Kebiasaan menabung', 'Cara terbaik menjaga konsistensi menabung adalah...',
      ['Menabung sisa uang di akhir bulan', 'Transfer otomatis saat menerima pendapatan', 'Menabung saat sempat', 'Menunggu bonus'], 1),
];