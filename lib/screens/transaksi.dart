import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data.dart';
import '../database/transaksi_service.dart';
import '../theme.dart';

const _namaBulan = [
  'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
  'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember',
];

String _periodeStr(DateTime d) => '${_namaBulan[d.month - 1]} ${d.year}';

// ───────────────────────── DAFTAR TRANSAKSI ─────────────────────────
class TransaksiPage extends StatefulWidget {
  const TransaksiPage({super.key});
  @override
  State<TransaksiPage> createState() => _TransaksiPageState();
}

class _TransaksiPageState extends State<TransaksiPage> {
  String _q = '', _periode = 'Semua periode', _jenis = 'Semua jenis', _kat = 'Semua kategori';
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final uid = AppState.I.userId;
    if (uid == null) {
      if (mounted) {
        setState(() {
          _loading = false;
          _error = null;
        });
      }
      return;
    }

    if (mounted) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }

    try {
      await TransaksiService.loadAll(uid);
      if (mounted) setState(() => _loading = false);
    } catch (e) {
      if (mounted) {
        setState(() {
          _loading = false;
          _error = 'Gagal memuat data transaksi: $e';
        });
      }
    }
  }

  Widget _head(String t, int flex) =>
      Expanded(flex: flex, child: Text(t, style: ts(11, w: FontWeight.w600, c: C.muted)));

  Widget _row(Trx t) {
    final c = t.masuk ? C.green : C.red;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: const BoxDecoration(border: Border(top: BorderSide(color: C.border))),
      child: Row(children: [
        Expanded(flex: 2, child: Text(tgl(t.tanggal), style: ts(13, c: C.muted))),
        Expanded(
          flex: 3,
          child: Row(children: [
            const Icon(Icons.receipt_long_outlined, size: 16, color: C.primary),
            const SizedBox(width: 8),
            Flexible(child: Text(t.deskripsi, style: ts(14, w: FontWeight.w700))),
          ]),
        ),
        Expanded(flex: 2, child: Text(t.kategori, style: ts(13, c: C.muted))),
        Expanded(
          flex: 2,
          child: Align(
            alignment: Alignment.centerLeft,
            child: Tag(t.masuk ? 'Pemasukan' : 'Pengeluaran',
                bg: c.withOpacity(.12), fg: c),
          ),
        ),
        Expanded(flex: 2, child: Text('${t.masuk ? '+' : '-'} ${rp(t.nominal)}', style: ts(14, w: FontWeight.w700, c: c))),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppShell(
      route: '/transaksi',
      child: ListenableBuilder(
        listenable: AppState.I,
        builder: (context, _) {
          final s = AppState.I;
          final periodes = <String>['Semua periode'];
          for (final t in s.transaksi) {
            final p = _periodeStr(t.tanggal);
            if (!periodes.contains(p)) periodes.add(p);
          }
          final aktifPeriode = periodes.contains(_periode) ? _periode : 'Semua periode';
          final aktifKat = (_kat == 'Semua kategori' || s.kategori.contains(_kat)) ? _kat : 'Semua kategori';

          final byPeriode = s.transaksi.where((t) {
            return aktifPeriode == 'Semua periode' || _periodeStr(t.tanggal) == aktifPeriode;
          }).toList();

          final totalMasuk = byPeriode.where((t) => t.masuk).fold<int>(0, (acc, t) => acc + t.nominal);
          final totalKeluar = byPeriode.where((t) => !t.masuk).fold<int>(0, (acc, t) => acc + t.nominal);

          final list = byPeriode.where((t) {
            final okQ = _q.isEmpty || t.deskripsi.toLowerCase().contains(_q.toLowerCase());
            final okJ = _jenis == 'Semua jenis' || (_jenis == 'Pemasukan') == t.masuk;
            final okK = aktifKat == 'Semua kategori' || t.kategori == aktifKat;
            return okQ && okJ && okK;
          }).toList();

          return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            PageHeader('Transaksi', 'Telusuri dan kelola seluruh aktivitas keuangan',
                action: PrimaryButton('Tambah transaksi',
                    icon: Icons.add,
                    color: C.primary,
                    onTap: () async {
                      await Navigator.pushNamed(context, '/tambah-transaksi');
                      await _load();
                    })),
            Cols(breakpoint: 600, children: [
              StatCard('Total transaksi', '${byPeriode.length}', C.primary),
              StatCard('Pemasukan', rp(totalMasuk), C.green),
              StatCard('Pengeluaran', rp(totalKeluar), C.red),
            ]),
            const SizedBox(height: 16),
            Panel(
              child: Cols(gap: 12, breakpoint: 700, children: [
                Field('Pencarian', hint: 'Cari transaksi...', suffix: const Icon(Icons.search, size: 18), onChanged: (v) => setState(() => _q = v)),
                Drop('Periode', aktifPeriode, periodes, (v) => setState(() => _periode = v ?? 'Semua periode')),
                Drop('Jenis', _jenis, const ['Semua jenis', 'Pemasukan', 'Pengeluaran'], (v) => setState(() => _jenis = v!)),
                Drop('Kategori', aktifKat, ['Semua kategori', ...s.kategori], (v) => setState(() => _kat = v!)),
              ]),
            ),
            const SizedBox(height: 16),
            if (_loading)
              const Panel(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(child: CircularProgressIndicator()),
                ),
              )
            else if (_error != null)
              Panel(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(_error!, style: ts(13, c: C.red)),
                  const SizedBox(height: 12),
                  OutlineBtn('Coba lagi', icon: Icons.refresh, onTap: _load),
                ]),
              )
            else
              Panel(
                child: LayoutBuilder(builder: (context, c) {
                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: SizedBox(
                      width: max(c.maxWidth, 720),
                      child: Column(children: [
                        Row(children: [_head('TANGGAL', 2), _head('DESKRIPSI', 3), _head('KATEGORI', 2), _head('JENIS', 2), _head('NOMINAL', 2)]),
                        const SizedBox(height: 12),
                        if (list.isEmpty)
                          Padding(padding: const EdgeInsets.all(24), child: Text('Tidak ada transaksi', style: ts(13, c: C.muted)))
                        else
                          for (final t in list) _row(t),
                      ]),
                    ),
                  );
                }),
              ),
          ]);
        },
      ),
    );
  }
}

// ───────────────────────── TAMBAH TRANSAKSI ─────────────────────────
class TambahTransaksiPage extends StatefulWidget {
  const TambahTransaksiPage({super.key});
  @override
  State<TambahTransaksiPage> createState() => _TambahTransaksiPageState();
}

class _TambahTransaksiPageState extends State<TambahTransaksiPage> {
  final _nominal = TextEditingController();
  final _desk = TextEditingController();
  final _katBaru = TextEditingController();
  bool _masuk = true;
  bool _saving = false;
  String? _kat;
  DateTime _tanggal = DateTime.now();

  @override
  void initState() {
    super.initState();
    final uid = AppState.I.userId;
    if (uid != null && AppState.I.kategoriDetail.isEmpty) {
      TransaksiService.loadAll(uid).catchError((_) {});
    }
  }

  void _snack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  Widget _toggle(String t, IconData ic, bool isMasuk) {
    final on = _masuk == isMasuk;
    final c = isMasuk ? C.green : C.red;
    return InkWell(
      onTap: () => setState(() => _masuk = isMasuk),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: on ? c.withOpacity(.1) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: on ? c : C.border),
        ),
        child: Column(children: [
          Icon(ic, size: 18, color: on ? c : C.muted),
          const SizedBox(height: 4),
          Text(t, style: ts(13, c: on ? c : C.muted)),
        ]),
      ),
    );
  }

  Future<void> _pilihTanggal() async {
    final d = await showDatePicker(
        context: context, initialDate: _tanggal, firstDate: DateTime(2020), lastDate: DateTime(2100));
    if (d != null) setState(() => _tanggal = d);
  }

  Future<void> _simpan() async {
    if (_saving) return;
    final uid = AppState.I.userId;
    if (uid == null) {
      _snack('Sesi login tidak ditemukan');
      return;
    }
    final n = int.tryParse(_nominal.text.trim());
    if (n == null || n <= 0 || _kat == null) {
      _snack('Nominal harus lebih dari 0 dan kategori wajib diisi');
      return;
    }

    final katObj = AppState.I.kategoriDetail.where((k) => k.nama == _kat).firstOrNull;
    if (katObj == null) {
      _snack('Kategori tidak valid');
      return;
    }

    setState(() => _saving = true);
    try {
      await TransaksiService.tambahTransaksi(
        userId: uid,
        kategoriId: katObj.kategoriId,
        jumlah: n,
        tanggal: _tanggal,
        keterangan: _desk.text,
        masuk: _masuk,
      );
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/transaksi');
    } on TransaksiException catch (e) {
      _snack(e.message);
    } catch (e) {
      _snack('Gagal menyimpan transaksi: $e');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _tambahKategori() async {
    if (_saving) return;
    final uid = AppState.I.userId;
    if (uid == null) {
      _snack('Sesi login tidak ditemukan');
      return;
    }
    setState(() => _saving = true);
    try {
      await TransaksiService.tambahKategori(userId: uid, nama: _katBaru.text);
      _katBaru.clear();
    } on TransaksiException catch (e) {
      _snack(e.message);
    } catch (e) {
      _snack('Gagal menambah kategori: $e');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _hapusKategori(KategoriTrx k) async {
    if (_saving) return;
    final uid = AppState.I.userId;
    if (uid == null) {
      _snack('Sesi login tidak ditemukan');
      return;
    }
    setState(() => _saving = true);
    try {
      await TransaksiService.hapusKategori(userId: uid, kategoriId: k.kategoriId);
    } on TransaksiException catch (e) {
      _snack(e.message);
    } catch (e) {
      _snack('Gagal menghapus kategori: $e');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppShell(
      route: '/transaksi',
      child: ListenableBuilder(
        listenable: AppState.I,
        builder: (context, _) {
          final s = AppState.I;
          if (_kat != null && !s.kategori.contains(_kat)) _kat = null;
          return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            PageHeader('Tambah transaksi', 'Catat pemasukan atau pengeluaran baru',
                action: OutlineBtn('Kembali', color: C.red, onTap: () => Navigator.pushReplacementNamed(context, '/transaksi'))),
            Cols(flex: const [2, 1], breakpoint: 800, children: [
              Panel(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Detail transaksi', style: ts(15, w: FontWeight.w700)),
                  const SizedBox(height: 12),
                  Row(children: [
                    Expanded(child: _toggle('Pemasukan', Icons.arrow_downward, true)),
                    const SizedBox(width: 12),
                    Expanded(child: _toggle('Pengeluaran', Icons.arrow_upward, false)),
                  ]),
                  const SizedBox(height: 14),
                  Field('Nominal',
                      controller: _nominal,
                      hint: 'Rp 0',
                      type: TextInputType.number,
                      formatters: [FilteringTextInputFormatter.digitsOnly]),
                  const SizedBox(height: 14),
                  Cols(breakpoint: 480, children: [
                    Drop('Kategori', _kat ?? '', s.kategori, (v) => setState(() => _kat = v), hint: 'Pilih kategori'),
                    Field('Tanggal',
                        readOnly: true,
                        onTap: _pilihTanggal,
                        controller: TextEditingController(text: tglPanjang(_tanggal)),
                        suffix: const Icon(Icons.calendar_today_outlined, size: 16)),
                  ]),
                  const SizedBox(height: 14),
                  Field('Deskripsi', controller: _desk, hint: 'Contoh: Gaji bulanan September'),
                  const SizedBox(height: 20),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    OutlineBtn('Batal', onTap: () => Navigator.pushReplacementNamed(context, '/transaksi')),
                    PrimaryButton('Simpan transaksi', icon: Icons.check, color: C.primary, onTap: _saving ? null : _simpan),
                  ]),
                ]),
              ),
              Panel(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Tambah kategori', style: ts(15, w: FontWeight.w700)),
                  const SizedBox(height: 10),
                  Field('Nama kategori', controller: _katBaru),
                  const SizedBox(height: 12),
                  Row(children: [
                    OutlineBtn('Batal', onTap: () => _katBaru.clear()),
                    const SizedBox(width: 8),
                    PrimaryButton('Simpan kategori', color: C.primary, onTap: _saving ? null : _tambahKategori),
                  ]),
                  const SizedBox(height: 14),
                  for (final k in s.kategoriDetail)
                    Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.only(left: 14, right: 4),
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: C.border)),
                      child: Row(children: [
                        Expanded(child: Text(k.nama, style: ts(14, w: FontWeight.w600))),
                        IconButton(
                          icon: const Icon(Icons.delete_outline, color: C.red, size: 18),
                          onPressed: _saving ? null : () => _hapusKategori(k),
                        ),
                      ]),
                    ),
                ]),
              ),
            ]),
          ]);
        },
      ),
    );
  }
}
