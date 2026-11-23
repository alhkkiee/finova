import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../data.dart';
import '../../db.dart';
import '../../theme.dart';

class _Titik {
  final String label;
  final double masuk, keluar;
  _Titik(this.label, this.masuk, this.keluar);
}

class _Data {
  final double masuk, keluar;
  final List<_Titik> tren;
  final List<(String, double)> kategori;
  final List terbaru;
  _Data(this.masuk, this.keluar, this.tren, this.kategori, this.terbaru);
}

double _n(dynamic v) =>
    v is num ? v.toDouble() : double.tryParse(v?.toString() ?? '') ?? 0;

String _lbl(String p) {
  final s = p.split('-');
  if (s.length == 3) return '${s[2]}/${s[1]}';
  if (s.length == 2 && s[0].length >= 4) return '${s[1]}/${s[0].substring(2)}';
  return p;
}

String _jt(double v) => v >= 1e6
    ? '${(v / 1e6).toStringAsFixed(1)} jt'
    : v >= 1e3
        ? '${(v / 1e3).round()} rb'
        : '${v.round()}';

String _rpS(double v) => v < 0 ? '-${rp((-v).round())}' : rp(v.round());

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final f = FilterLaporan(
    dari: DateTime(2026, 1, 1),
    sampai: DateTime(2026, 12, 31),
  );
  var users = [];
  late Future<_Data> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  void _apply() => setState(() => _future = _load());

  Future<_Data> _load() async {
    if (users.isEmpty) users = await Db.pengguna();
    final r = await Db.ringkasan(f);
    final t = await Db.tren(f);
    final k = await Db.perKategori(f);
    final b = await Db.terbaru(f);
    return _Data(
      _n(r['masuk']),
      _n(r['keluar']),
      [
        for (final e in t)
          _Titik(_lbl(e['periode'] ?? ''), _n(e['masuk']), _n(e['keluar'])),
      ],
      [
        for (final e in k) (e['kategori'] ?? 'Lainnya', _n(e['total'])),
      ],
      b,
    );
  }

  // ---------- filter ----------
  Widget _dd<T>(
    String label,
    T value,
    List<DropdownMenuItem<T>> items,
    void Function(T) onChanged,
  ) =>
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: ts(11, c: C.muted)),
          DropdownButton<T>(
            value: value,
            items: items,
            onChanged: (v) => v == null ? null : onChanged(v),
          ),
        ],
      );

  Widget _filterBar() => Panel(
        child: Wrap(
          spacing: 24,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.end,
          children: [
            _dd<int>(
              'Pengguna',
              f.userId ?? 0,
              [
                const DropdownMenuItem(value: 0, child: Text('Semua pengguna')),
                for (final u in users)
                  if (u['user_id'] != null && int.tryParse(u['user_id']!) != null)
                    DropdownMenuItem(
                      value: int.parse(u['user_id']!),
                      child: Text(u['nama_lengkap'] ?? '-'),
                    ),
              ],
              (v) {
                f.userId = v == 0 ? null : v;
                _apply();
              },
            ),
            OutlinedButton.icon(
              icon: const Icon(Icons.date_range),
              label: Text('${tgl(f.dari)} - ${tgl(f.sampai)}'),
              onPressed: () async {
                final r = await showDateRangePicker(
                  context: context,
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2030),
                  initialDateRange: DateTimeRange(start: f.dari, end: f.sampai),
                );
                if (r != null) {
                  f.dari = r.start;
                  f.sampai = r.end;
                  _apply();
                }
              },
            ),
            _dd<String>(
              'Tipe (grafik kategori)',
              f.tipe,
              const [
                DropdownMenuItem(value: 'Semua', child: Text('Semua')),
                DropdownMenuItem(value: 'Pemasukan', child: Text('Pemasukan')),
                DropdownMenuItem(value: 'Pengeluaran', child: Text('Pengeluaran')),
              ],
              (v) {
                f.tipe = v;
                _apply();
              },
            ),
            _dd<bool>(
              'Grouping tren',
              f.perBulan,
              const [
                DropdownMenuItem(value: false, child: Text('Per hari')),
                DropdownMenuItem(value: true, child: Text('Per bulan')),
              ],
              (v) {
                f.perBulan = v;
                _apply();
              },
            ),
          ],
        ),
      );

  // ---------- chart ----------
  Widget _kosong() => SizedBox(
        height: 120,
        child: Center(
          child: Text('Tidak ada data pada filter ini', style: ts(12, c: C.muted)),
        ),
      );

  Widget _legend(List<(String, Color)> items) => Wrap(
        spacing: 16,
        children: [
          for (final e in items)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(color: e.$2, shape: BoxShape.circle),
                ),
                const SizedBox(width: 6),
                Text(e.$1, style: ts(12, c: C.muted)),
              ],
            ),
        ],
      );

  FlTitlesData _titles(Widget Function(double) bawah, {double interval = 1}) =>
      FlTitlesData(
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 56,
            getTitlesWidget: (v, m) => Text(_jt(v), style: ts(10, c: C.muted)),
          ),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 28,
            interval: interval,
            getTitlesWidget: (v, m) => bawah(v),
          ),
        ),
      );

  Widget _line(List<_Titik> t) {
    if (t.isEmpty) return _kosong();
    final iv = (t.length / 6).ceil().toDouble();
    List<FlSpot> spots(double Function(_Titik) g) =>
        [for (var i = 0; i < t.length; i++) FlSpot(i.toDouble(), g(t[i]))];
    LineChartBarData garis(List<FlSpot> s, Color c) => LineChartBarData(
          spots: s,
          color: c,
          barWidth: 3,
          isCurved: false,
          dotData: const FlDotData(show: true),
        );
    return SizedBox(
      height: 220,
      child: LineChart(
        LineChartData(
          minY: 0,
          gridData: const FlGridData(drawVerticalLine: false),
          borderData: FlBorderData(show: false),
          titlesData: _titles((v) {
            final i = v.toInt();
            if (v != i || i < 0 || i >= t.length) return const SizedBox();
            return Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(t[i].label, style: ts(10, c: C.muted)),
            );
          }, interval: iv),
          lineBarsData: [
            garis(spots((x) => x.masuk), C.green),
            garis(spots((x) => x.keluar), C.red),
          ],
        ),
      ),
    );
  }

  Widget _bar(List<(String, double)> k) {
    if (k.isEmpty) return _kosong();
    return SizedBox(
      height: 220,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          gridData: const FlGridData(drawVerticalLine: false),
          borderData: FlBorderData(show: false),
          titlesData: _titles((v) {
            final i = v.toInt();
            if (i < 0 || i >= k.length) return const SizedBox();
            final n = k[i].$1;
            return Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                n.length > 9 ? '${n.substring(0, 8)}..' : n,
                style: ts(10, c: C.muted),
              ),
            );
          }),
          barGroups: [
            for (var i = 0; i < k.length; i++)
              BarChartGroupData(
                x: i,
                barRods: [
                  BarChartRodData(
                    toY: k[i].$2,
                    color: C.primary,
                    width: 22,
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(4)),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _pie(_Data d) {
    final total = d.masuk + d.keluar;
    if (total <= 0) return _kosong();
    PieChartSectionData irisan(double v, Color c) => PieChartSectionData(
          value: v,
          color: c,
          radius: 56,
          title: '${(v * 100 / total).round()}%',
          titleStyle: ts(12, w: FontWeight.w700, c: Colors.white),
        );
    return Column(
      children: [
        SizedBox(
          height: 180,
          child: PieChart(
            PieChartData(
              sectionsSpace: 2,
              centerSpaceRadius: 34,
              sections: [
                if (d.masuk > 0) irisan(d.masuk, C.green),
                if (d.keluar > 0) irisan(d.keluar, C.red),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        _legend([('Pemasukan', C.green), ('Pengeluaran', C.red)]),
      ],
    );
  }

  // ---------- layout ----------
  Widget _panel(String judul, Widget child) => Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(judul, style: ts(15, w: FontWeight.w700)),
            const SizedBox(height: 16),
            child,
          ],
        ),
      );

  Widget _item(IconData ic, String t, String sub, String nominal, Color c) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Icon(ic, color: C.primary),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t, style: ts(14, w: FontWeight.w700)),
                  Text(sub, style: ts(11, c: C.muted)),
                ],
              ),
            ),
            Text(nominal, style: ts(14, w: FontWeight.w700, c: c)),
          ],
        ),
      );

  Widget _terbaru(List rows) {
    if (rows.isEmpty) return _kosong();
    return Column(
      children: [
        for (final r in rows) ...[
          Builder(
            builder: (_) {
              final dt = DateTime.tryParse(r['tanggal'] ?? '');
              final tglStr = dt != null ? tgl(dt) : (r['tanggal'] ?? '-');
              return _item(
                r['tipe'] == 'Pemasukan'
                    ? Icons.arrow_downward_rounded
                    : Icons.arrow_upward_rounded,
                r['keterangan'] ?? '-',
                '${r['kategori'] ?? '-'} · $tglStr',
                '${r['tipe'] == 'Pemasukan' ? '+' : '-'} ${rp(_n(r['jumlah']).round())}',
                r['tipe'] == 'Pemasukan' ? C.green : C.red,
              );
            },
          ),
        ],
      ],
    );
  }

  List<Widget> _konten(_Data d) => [
        Cols(
          breakpoint: 600,
          children: [
            StatCard('Total pemasukan', rp(d.masuk.round()), C.green),
            StatCard('Total pengeluaran', rp(d.keluar.round()), C.red),
            StatCard('Selisih (saldo)', _rpS(d.masuk - d.keluar), C.primary),
          ],
        ),
        const SizedBox(height: 16),
        Cols(
          flex: const [3, 2],
          breakpoint: 800,
          children: [
            _panel(
              f.perBulan ? 'Tren per bulan' : 'Tren per hari',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _legend([('Pemasukan', C.green), ('Pengeluaran', C.red)]),
                  const SizedBox(height: 12),
                  _line(d.tren),
                ],
              ),
            ),
            _panel('Pemasukan vs pengeluaran', _pie(d)),
          ],
        ),
        const SizedBox(height: 16),
        Cols(
          flex: const [1, 1],
          breakpoint: 800,
          children: [
            _panel(
              'Total per kategori (${f.tipe == 'Semua' ? 'semua tipe' : f.tipe.toLowerCase()})',
              _bar(d.kategori),
            ),
            _panel('Transaksi terbaru', _terbaru(d.terbaru)),
          ],
        ),
      ];

  @override
  Widget build(BuildContext context) {
    return AppShell(
      route: '/dashboard',
      child: FutureBuilder<_Data>(
        future: _future,
        builder: (context, snap) {
          final d = snap.data;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PageHeader(
                'Laporan keuangan',
                'Data diambil langsung dari database db_finova',
                action: PrimaryButton(
                  'Tambah transaksi',
                  icon: Icons.add,
                  color: C.primary,
                  onTap: () async {
                    await Navigator.pushNamed(context, '/tambah-transaksi');
                    _apply();
                  },
                ),
              ),
              _filterBar(),
              const SizedBox(height: 16),
              if (snap.hasError)
                Panel(
                  child: Text(
                    'Gagal mengambil data dari database: ${snap.error}',
                    style: ts(13, c: C.red),
                  ),
                )
              else if (d == null)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(40),
                    child: CircularProgressIndicator(),
                  ),
                )
              else
                ..._konten(d),
            ],
          );
        },
      ),
    );
  }
}