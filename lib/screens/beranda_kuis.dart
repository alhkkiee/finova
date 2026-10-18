import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';

class BerandaKuisPage extends StatelessWidget {
  const BerandaKuisPage({super.key});

  static const _kuning = Color(0xFFF5A524);

  Color _warna(int skor) => skor >= 70 ? C.green : (skor >= 50 ? _kuning : C.red);

  String _predikat(int skor) {
    if (skor >= 80) return 'Sangat baik';
    if (skor >= 70) return 'Baik';
    if (skor >= 50) return 'Cukup';
    return 'Perlu belajar lagi';
  }

  String _waktu(DateTime d) =>
      '${tgl(d)} · ${d.hour.toString().padLeft(2, '0')}.${d.minute.toString().padLeft(2, '0')}';

  void _mulai(BuildContext c) => Navigator.pushReplacementNamed(c, '/kuis-soal');

  // ───────── Hero: ajakan memulai kuis ─────────
  Widget _hero(BuildContext context) {
    final topik = soalList.map((s) => s.topik).toSet().length;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(color: C.navyDark, borderRadius: BorderRadius.circular(16)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Tag('Kuis tersedia', bg: Color(0x262F6BF0), fg: Color(0xFF9FB4FF)),
        const SizedBox(height: 14),
        Text('Kuis Literasi Keuangan', style: ts(26, w: FontWeight.w800, c: Colors.white)),
        const SizedBox(height: 8),
        Text('Uji pemahamanmu tentang dana darurat, anggaran, utang, hingga investasi. Hasilnya langsung muncul beserta rekomendasi materi.',
            style: ts(13, c: Colors.white60)),
        const SizedBox(height: 16),
        Wrap(spacing: 16, runSpacing: 8, children: [
          for (final t in ['${soalList.length} soal', '$topik topik', 'Pilihan ganda'])
            Row(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.check_circle_outline, size: 15, color: Color(0xFF9FB4FF)),
              const SizedBox(width: 6),
              Text(t, style: ts(12, c: Colors.white70)),
            ]),
        ]),
        const SizedBox(height: 22),
        Wrap(spacing: 12, runSpacing: 12, children: [
          PrimaryButton('Mulai kuis', icon: Icons.play_arrow_rounded, color: C.primary, onTap: () => _mulai(context)),
          OutlinedButton.icon(
            onPressed: () => Navigator.pushReplacementNamed(context, '/literasi'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.white24),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            icon: const Icon(Icons.menu_book_outlined, size: 18),
            label: const Text('Pelajari materi dulu'),
          ),
        ]),
      ]),
    );
  }

  // ───────── Panel penguasaan terakhir ─────────
  Widget _penguasaan(AppState s) {
    final h = s.riwayatKuis.isEmpty ? null : s.riwayatKuis.first;
    return Panel(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Penguasaan terakhir', style: ts(15, w: FontWeight.w700)),
        const SizedBox(height: 16),
        if (h == null)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 28),
            child: Center(
              child: Column(children: [
                const Icon(Icons.insights_outlined, size: 36, color: C.muted),
                const SizedBox(height: 10),
                Text('Belum ada hasil kuis', style: ts(13, w: FontWeight.w600)),
                const SizedBox(height: 4),
                Text('Selesaikan kuis pertamamu untuk melihat skor di sini.',
                    textAlign: TextAlign.center, style: ts(12, c: C.muted)),
              ]),
            ),
          )
        else
          Center(
            child: Column(children: [
              SizedBox(
                width: 130,
                height: 130,
                child: CustomPaint(
                  painter: RingPainter(h.skor / 100, _warna(h.skor)),
                  child: Center(
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      Text('${h.skor}', style: ts(32, w: FontWeight.w800)),
                      Text('dari 100', style: ts(11, c: C.muted)),
                    ]),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(_predikat(h.skor), style: ts(14, w: FontWeight.w700, c: _warna(h.skor))),
              const SizedBox(height: 4),
              Text('${h.benar} dari ${h.total} soal benar', style: ts(12, c: C.muted)),
            ]),
          ),
      ]),
    );
  }

  // ───────── Panel topik ─────────
  Widget _topik() => Panel(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Topik yang diuji', style: ts(15, w: FontWeight.w700)),
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final t in soalList.map((s) => s.topik).toSet())
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: C.softBlue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.bookmark_outline, size: 14, color: C.primary),
                  const SizedBox(width: 6),
                  Text(t, style: ts(12, c: C.primary)),
                ]),
              ),
          ]),
        ]),
      );

  // ───────── Panel riwayat ─────────
  Widget _riwayat(BuildContext context, AppState s) {
    final list = s.riwayatKuis;
    return Panel(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text('Riwayat percobaan', style: ts(15, w: FontWeight.w700)),
          const Spacer(),
          if (list.isNotEmpty) Tag('${list.length} percobaan'),
        ]),
        const SizedBox(height: 8),
        if (list.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Text('Belum ada percobaan. Tekan "Mulai kuis" untuk memulai.', style: ts(13, c: C.muted)),
          )
        else
          for (var i = 0; i < list.length; i++)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: const BoxDecoration(border: Border(top: BorderSide(color: C.border))),
              child: Row(children: [
                Expanded(
                  flex: 3,
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Percobaan ke-${list.length - i}', style: ts(14, w: FontWeight.w700)),
                    const SizedBox(height: 2),
                    Text(_waktu(list[i].waktu), style: ts(11, c: C.muted)),
                  ]),
                ),
                Expanded(
                  flex: 3,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: list[i].skor / 100,
                        minHeight: 6,
                        color: _warna(list[i].skor),
                        backgroundColor: C.border,
                      ),
                    ),
                  ),
                ),
                Expanded(flex: 2, child: Text('${list[i].benar}/${list[i].total} benar', style: ts(12, c: C.muted))),
                Tag('${list[i].skor}', bg: _warna(list[i].skor).withOpacity(.12), fg: _warna(list[i].skor)),
              ]),
            ),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppShell(
      route: '/kuis',
      child: ListenableBuilder(
        listenable: AppState.I,
        builder: (context, _) {
          final s = AppState.I;
          final r = s.riwayatKuis;
          final terakhir = r.isEmpty ? '-' : '${r.first.skor}';
          final terbaik = r.isEmpty ? '-' : '${r.map((e) => e.skor).reduce((a, b) => a > b ? a : b)}';
          return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            PageHeader('Kuis Keuangan', 'Uji literasi keuanganmu dan pantau perkembangannya',
                action: PrimaryButton('Mulai kuis', icon: Icons.play_arrow_rounded, color: C.primary, onTap: () => _mulai(context))),
            Cols(breakpoint: 700, children: [
              StatCard('Jumlah soal', '${soalList.length}', C.primary),
              StatCard('Skor terakhir', terakhir, C.green),
              StatCard('Skor terbaik', terbaik, C.green),
              StatCard('Total percobaan', '${r.length}', C.red),
            ]),
            const SizedBox(height: 16),
            Cols(flex: const [3, 2], breakpoint: 800, children: [
              _hero(context),
              _penguasaan(s),
            ]),
            const SizedBox(height: 16),
            _topik(),
            const SizedBox(height: 16),
            _riwayat(context, s),
          ]);
        },
      ),
    );
  }
}
