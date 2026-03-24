import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Color(0xFF87CEEB),
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const BNIMobileApp());
}

// ═══════════════════════════════════════════════════
// KONSTANTA WARNA BNI
// ═══════════════════════════════════════════════════
class BNIColors {
  static const Color primary = Color(0xFF004B87);
  static const Color secondary = Color(0xFF0072BC);
  static const Color accent = Color(0xFFFF6B00);
  static const Color gold = Color(0xFFF5A623);
  static const Color bg = Color(0xFFF2F4F7);
  static const Color card = Colors.white;
  static const Color textDark = Color(0xFF1A1A2E);
  static const Color textGrey = Color(0xFF888888);
  static const Color lightBlue = Color(0xFF87CEEB); // Biru Langit
}

// ═══════════════════════════════════════════════════
// DATA MODEL
// ═══════════════════════════════════════════════════
class UserBNI {
  static const String name = 'Dewi Pratiwi';
  static const String email = 'dewi.pratiwi@email.com';
  static const String noRekening = '0394-1829-371';
  static const String jenisRekening = 'BNI Taplus';
  static const String cabang = 'Surabaya Darmo';
  static const String telepon = '+62 812-9384-7512';
  static const String alamat = 'Jl. Pemuda No. 12, Surabaya';
  static const double saldo = 15750000;
  static const double limitTransfer = 100000000;
  static const String noNasabah = 'BNI-2024-00987';
}

class TxModel {
  final String nama;
  final String tanggal;
  final double jumlah;
  final bool isCredit;
  final IconData icon;
  final Color iconBg;
  const TxModel({required this.nama, required this.tanggal, required this.jumlah, required this.isCredit, required this.icon, required this.iconBg});
}

class KontakBNI {
  final String nama;
  final String noRek;
  final String bank;
  final String waktu;
  const KontakBNI({required this.nama, required this.noRek, required this.bank, required this.waktu});
}

// ═══════════════════════════════════════════════════
// MAIN APP
// ═══════════════════════════════════════════════════
class BNIMobileApp extends StatelessWidget {
  const BNIMobileApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BNI Mobile Banking',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: BNIColors.primary, primary: BNIColors.primary),
        useMaterial3: false,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: BNIColors.bg,
      ),
      home: const MainScreen(),
    );
  }
}

// ═══════════════════════════════════════════════════
// MAIN SCREEN — Bottom Nav
// ═══════════════════════════════════════════════════
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _idx = 0;
  final List<Widget> _pages = const [
    HomePage(),
    TransaksiPage(),
    QRISPage(),
    InvestasiPage(),
    ProfilPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _idx, children: _pages),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 12, offset: const Offset(0, -2))],
        ),
        child: BottomNavigationBar(
          currentIndex: _idx,
          onTap: (i) => setState(() => _idx = i),
          type: BottomNavigationBarType.fixed,
          selectedItemColor: BNIColors.primary,
          unselectedItemColor: Colors.grey,
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedFontSize: 10,
          unselectedFontSize: 10,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Beranda'),
            BottomNavigationBarItem(icon: Icon(Icons.receipt_long_outlined), activeIcon: Icon(Icons.receipt_long), label: 'Transaksi'),
            BottomNavigationBarItem(icon: Icon(Icons.qr_code_scanner_outlined), activeIcon: Icon(Icons.qr_code_scanner), label: 'QRIS'),
            BottomNavigationBarItem(icon: Icon(Icons.trending_up_outlined), activeIcon: Icon(Icons.trending_up), label: 'Investasi'),
            BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profil'),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════
// REUSABLE: BNI AppBar
// ═══════════════════════════════════════════════════
class BNIAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBack;
  final List<Widget>? actions;
  const BNIAppBar({super.key, required this.title, this.showBack = true, this.actions});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
      backgroundColor: BNIColors.primary,
      foregroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: showBack,
      iconTheme: const IconThemeData(color: Colors.white),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

// ═══════════════════════════════════════════════════
// HOME PAGE
// ═══════════════════════════════════════════════════
class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _saldoVisible = false;

  void _goTo(Widget page) => Navigator.push(context, MaterialPageRoute(builder: (_) => page));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BNIColors.bg,
      body: CustomScrollView(
        slivers: [
          // ── Header ──
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF003366), Color(0xFF004B87), Color(0xFF0072BC)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: SafeArea(
                child: Column(
                  children: [
                    // Top bar
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 8, 0),
                      child: Row(
                        children: [
                          // BNI Logo text
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'BNI',
                              style: TextStyle(
                                color: BNIColors.primary,
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 3,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text('Mobile Banking', style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w700, letterSpacing: 0.5)),
                          const Spacer(),
                          IconButton(
                            icon: const Icon(Icons.notifications_outlined, color: Colors.white),
                            onPressed: () => _goTo(const NotifikasiPage()),
                          ),
                          IconButton(
                            icon: const Icon(Icons.person_outline, color: Colors.white),
                            onPressed: () => _goTo(const ProfilPage()),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Greeting
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
                            Text('Selamat Datang,', style: TextStyle(color: Colors.white60, fontSize: 12)),
                            Text(UserBNI.name, style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                          ]),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Balance Card
                    Container(
                      margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.13),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: Colors.white.withOpacity(0.25)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Saldo Rekening',
                                  style: TextStyle(color: Colors.white70, fontSize: 12)),
                              GestureDetector(
                                onTap: () => setState(() => _saldoVisible = !_saldoVisible),
                                child: Row(children: [
                                  Icon(_saldoVisible ? Icons.visibility_off : Icons.visibility,
                                      color: Colors.white60, size: 16),
                                  const SizedBox(width: 4),
                                  Text(_saldoVisible ? 'Sembunyikan' : 'Tampilkan',
                                      style: const TextStyle(color: Colors.white60, fontSize: 11)),
                                ]),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _saldoVisible
                                ? 'Rp ${_fmt(UserBNI.saldo)}'
                                : 'Rp ••••••••••',
                            style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text('No. Rek: ${UserBNI.noRekening}  |  ${UserBNI.jenisRekening}',
                              style: const TextStyle(color: Colors.white60, fontSize: 11)),
                          const SizedBox(height: 14),
                          Row(children: [
                            _topBtn(Icons.send, 'Transfer', () => _goTo(const TransferPage())),
                            const SizedBox(width: 8),
                            _topBtn(Icons.receipt_long, 'Mutasi', () => _goTo(const TransaksiPage())),
                            const SizedBox(width: 8),
                            _topBtn(Icons.qr_code, 'QRIS', () => _goTo(const QRISPage())),
                          ]),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Quick Menu ──
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Layanan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: BNIColors.textDark)),
                  const SizedBox(height: 14),
                  GridView.count(
                    crossAxisCount: 4,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 8,
                    children: [
                      _menuItem(Icons.send_rounded, 'Transfer', const Color(0xFFE3EEF9), () => _goTo(const TransferPage())),
                      _menuItem(Icons.payments_outlined, 'Pembayaran', const Color(0xFFFFF0E0), () => _goTo(const PembayaranPage())),
                      _menuItem(Icons.phone_android, 'Pulsa & Data', const Color(0xFFE6F4EA), () => _goTo(const PulsaPage())),
                      _menuItem(Icons.bar_chart_rounded, 'Mutasi', const Color(0xFFFCE8F0), () => _goTo(const TransaksiPage())),
                      _menuItem(Icons.trending_up, 'Investasi', const Color(0xFFF0E9FB), () => _goTo(const InvestasiPage())),
                      _menuItem(Icons.account_balance, 'Deposito', const Color(0xFFE0F5F5), () => _goTo(const DepositoPage())),
                      _menuItem(Icons.credit_score, 'Pinjaman', const Color(0xFFFFF8E6), () => _goTo(const PinjamanPage())),
                      _menuItem(Icons.more_horiz_rounded, 'Lainnya', const Color(0xFFF5F5F5), () => _goTo(const LainnyaPage())),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // ── Info Saldo Mini ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Row(children: [
                _miniCard('Pemasukan', 'Rp 5.750.000', Icons.arrow_downward, Colors.green),
                const SizedBox(width: 12),
                _miniCard('Pengeluaran', 'Rp 2.100.000', Icons.arrow_upward, Colors.red),
              ]),
            ),
          ),

          // ── Promo ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Promo & Info', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: BNIColors.textDark)),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 140,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _promoCard('Cashback 25%', 'Bayar tagihan via BNI', Icons.card_giftcard, const Color(0xFF004B87), const Color(0xFF0072BC)),
                        _promoCard('Gratis Transfer', 'Sesama BNI 24 jam', Icons.send, const Color(0xFFFF6B00), const Color(0xFFFF9500)),
                        _promoCard('BNI Rewards', 'Tukar poin jadi hadiah', Icons.stars, const Color(0xFF1B5E20), const Color(0xFF388E3C)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  Widget _topBtn(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.18),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.3)),
        ),
        child: Row(children: [
          Icon(icon, color: Colors.white, size: 14),
          const SizedBox(width: 5),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)),
        ]),
      ),
    );
  }

  Widget _menuItem(IconData icon, String label, Color bg, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 52, height: 52,
            decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
            child: Icon(icon, color: BNIColors.primary, size: 24),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 10, color: BNIColors.textGrey, fontWeight: FontWeight.w500), textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Widget _miniCard(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
        ),
        child: Row(children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 10),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: const TextStyle(color: BNIColors.textGrey, fontSize: 11)),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: BNIColors.textDark)),
          ]),
        ]),
      ),
    );
  }

  Widget _promoCard(String title, String sub, IconData icon, Color c1, Color c2) {
    return Container(
      width: 210,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(colors: [c1, c2], begin: Alignment.topLeft, end: Alignment.bottomRight),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: Colors.white, size: 32),
        const Spacer(),
        Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
        const SizedBox(height: 2),
        Text(sub, style: const TextStyle(color: Colors.white70, fontSize: 11)),
      ]),
    );
  }
}

// ═══════════════════════════════════════════════════
// PROFIL PAGE
// ═══════════════════════════════════════════════════
class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BNIAppBar(title: 'Profil Saya', showBack: false),
      backgroundColor: BNIColors.bg,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header avatar
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 28),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF003366), Color(0xFF004B87), Color(0xFF0072BC)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(children: [
                Container(
                  width: 88, height: 88,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    border: Border.all(color: BNIColors.gold, width: 3),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 12)],
                  ),
                  child: Center(
                    child: Text(
                      UserBNI.name.substring(0, 2).toUpperCase(),
                      style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: BNIColors.primary),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(UserBNI.name, style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                const Text(UserBNI.email, style: TextStyle(color: Colors.white60, fontSize: 13)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                  decoration: BoxDecoration(
                    color: BNIColors.gold.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: BNIColors.gold.withOpacity(0.5)),
                  ),
                  child: const Text('BNI Taplus Member', style: TextStyle(color: BNIColors.gold, fontSize: 12, fontWeight: FontWeight.bold)),
                ),
              ]),
            ),

            const SizedBox(height: 16),

            // Info rows
            _card([
              _row('No. Rekening', UserBNI.noRekening),
              _row('No. Nasabah', UserBNI.noNasabah),
              _row('Jenis Rekening', UserBNI.jenisRekening),
              _row('Cabang', UserBNI.cabang),
              _row('Telepon', UserBNI.telepon),
              _row('Alamat', UserBNI.alamat),
              _row('Status KYC', '✓ Terverifikasi', vColor: Colors.green),
              _row('Limit Transfer/hari', 'Rp ${_fmt(UserBNI.limitTransfer)}'),
            ]),

            const SizedBox(height: 12),

            // Menu rows
            _card([
              _menuTile(context, Icons.lock_outline, 'Ubah PIN', () => _snack(context, 'Fitur Ubah PIN')),
              _menuTile(context, Icons.key, 'Ubah Password', () => _snack(context, 'Fitur Ubah Password')),
              _menuTile(context, Icons.fingerprint, 'Biometrik', () => _snack(context, 'Kelola Biometrik')),
              _menuTile(context, Icons.notifications_outlined, 'Notifikasi', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotifikasiPage()))),
              _menuTile(context, Icons.support_agent, 'Hubungi BNI', () => _snack(context, 'BNI Call: 1500046')),
              _menuTile(context, Icons.logout, 'Keluar', () => _logoutDialog(context), color: Colors.red, isLast: true),
            ]),

            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }

  Widget _card(List<Widget> children) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
      ),
      child: Column(children: children),
    );
  }

  Widget _row(String k, String v, {Color? vColor}) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFFF5F5F5)))),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(k, style: const TextStyle(color: BNIColors.textGrey, fontSize: 13)),
      Text(v, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: vColor ?? BNIColors.textDark)),
    ]),
  );

  Widget _menuTile(BuildContext ctx, IconData icon, String label, VoidCallback onTap, {Color? color, bool isLast = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(border: isLast ? null : const Border(bottom: BorderSide(color: Color(0xFFF5F5F5)))),
        child: Row(children: [
          Icon(icon, color: color ?? BNIColors.primary, size: 20),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: color ?? BNIColors.textDark))),
          Icon(Icons.chevron_right, color: Colors.grey.shade300, size: 18),
        ]),
      ),
    );
  }

  void _logoutDialog(BuildContext ctx) {
    showDialog(
      context: ctx,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Keluar', style: TextStyle(fontWeight: FontWeight.bold)),
        content: const Text('Apakah Anda yakin ingin keluar dari BNI Mobile Banking?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
            onPressed: () { Navigator.pop(ctx); _snack(ctx, 'Berhasil keluar'); },
            child: const Text('Keluar', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════
// TRANSFER PAGE
// ═══════════════════════════════════════════════════
class TransferPage extends StatefulWidget {
  const TransferPage({super.key});
  @override
  State<TransferPage> createState() => _TransferPageState();
}

class _TransferPageState extends State<TransferPage> with SingleTickerProviderStateMixin {
  late TabController _tab;
  final _rek = TextEditingController();
  final _nama = TextEditingController();
  final _jumlah = TextEditingController();
  final _ket = TextEditingController();

  final List<KontakBNI> _recent = const [
    KontakBNI(nama: 'Rizki Ramadan', noRek: '0192-8374-102', bank: 'BNI', waktu: 'Kemarin'),
    KontakBNI(nama: 'Anisa Putri', noRek: '0319-2837-465', bank: 'BNI', waktu: '2 hari lalu'),
    KontakBNI(nama: 'CV Berkah Jaya', noRek: '0582-9102-837', bank: 'BNI', waktu: '1 minggu lalu'),
  ];

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tab.dispose(); _rek.dispose(); _nama.dispose(); _jumlah.dispose(); _ket.dispose();
    super.dispose();
  }

  void _submit() {
    if (_rek.text.isEmpty || _jumlah.text.isEmpty) { _snack(context, 'Harap lengkapi form transfer'); return; }
    final jml = double.tryParse(_jumlah.text) ?? 0;
    if (jml <= 0) { _snack(context, 'Nominal tidak valid'); return; }
    if (jml > UserBNI.saldo) { _snack(context, 'Saldo tidak mencukupi'); return; }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(width: 56, height: 56, decoration: BoxDecoration(color: Colors.green.shade50, shape: BoxShape.circle),
              child: const Icon(Icons.check_circle, color: Colors.green, size: 36)),
          const SizedBox(height: 12),
          const Text('Transfer Berhasil!', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: BNIColors.textDark)),
          const SizedBox(height: 4),
          Text('Transaksi Anda telah diproses', style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: BNIColors.bg, borderRadius: BorderRadius.circular(12)),
            child: Column(children: [
              _detailRow('Kepada', _nama.text.isEmpty ? 'Penerima' : _nama.text),
              _detailRow('No. Rekening', _rek.text),
              _detailRow('Nominal', 'Rp ${_fmt(jml)}'),
              _detailRow('Keterangan', _ket.text.isEmpty ? '-' : _ket.text),
              _detailRow('Waktu', _timeNow()),
            ]),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: BNIColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () { Navigator.pop(context); _clearForm(); },
              child: const Text('Selesai', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
            ),
          ),
        ]),
      ),
    );
  }

  void _clearForm() { _rek.clear(); _nama.clear(); _jumlah.clear(); _ket.clear(); }

  Widget _detailRow(String k, String v) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(k, style: const TextStyle(color: BNIColors.textGrey, fontSize: 13)),
      Text(v, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: BNIColors.textDark)),
    ]),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BNIAppBar(title: 'Transfer Dana'),
      backgroundColor: BNIColors.bg,
      body: Column(
        children: [
          Container(
            color: BNIColors.primary,
            child: TabBar(
              controller: _tab,
              indicatorColor: BNIColors.gold,
              indicatorWeight: 3,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white54,
              labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              tabs: const [Tab(text: 'Sesama BNI'), Tab(text: 'Bank Lain'), Tab(text: 'Virtual Account')],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                _formCard(),
                const SizedBox(height: 20),
                const Text('Penerima Favorit', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: BNIColors.textDark)),
                const SizedBox(height: 10),
                ..._recent.map((k) => _recentTile(k)),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _formCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _field('No. Rekening Tujuan', 'Masukkan no. rekening', _rek, TextInputType.number),
        const SizedBox(height: 12),
        _field('Nama Penerima', 'Akan muncul otomatis', _nama, TextInputType.name),
        const SizedBox(height: 12),
        _field('Nominal Transfer (Rp)', 'Masukkan jumlah', _jumlah, TextInputType.number),
        const SizedBox(height: 12),
        _field('Keterangan', 'Opsional', _ket, TextInputType.text),
        const SizedBox(height: 18),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: BNIColors.primary,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: _submit,
            icon: const Icon(Icons.send, color: Colors.white, size: 18),
            label: const Text('Lanjutkan Transfer', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
          ),
        ),
      ]),
    );
  }

  Widget _field(String label, String hint, TextEditingController ctrl, TextInputType type) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(fontSize: 12, color: BNIColors.textGrey, fontWeight: FontWeight.w500)),
      const SizedBox(height: 6),
      TextField(
        controller: ctrl,
        keyboardType: type,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Color(0xFFBBBBBB), fontSize: 14),
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFFE0E0E0))),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFFE0E0E0))),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: BNIColors.primary, width: 1.5)),
        ),
      ),
    ]);
  }

  Widget _recentTile(KontakBNI k) {
    return GestureDetector(
      onTap: () => setState(() { _rek.text = k.noRek; _nama.text = k.nama; }),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6)],
        ),
        child: Row(children: [
          CircleAvatar(
            backgroundColor: const Color(0xFFE3EEF9),
            child: Text(k.nama[0], style: const TextStyle(color: BNIColors.primary, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(k.nama, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            Text('${k.bank} · ${k.noRek}', style: const TextStyle(color: BNIColors.textGrey, fontSize: 12)),
          ])),
          Text(k.waktu, style: const TextStyle(color: BNIColors.textGrey, fontSize: 11)),
        ]),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════
// TRANSAKSI (MUTASI) PAGE
// ═══════════════════════════════════════════════════
class TransaksiPage extends StatefulWidget {
  const TransaksiPage({super.key});
  @override
  State<TransaksiPage> createState() => _TransaksiPageState();
}

class _TransaksiPageState extends State<TransaksiPage> {
  int _filter = 0;

  final List<TxModel> _txList = const [
    TxModel(nama: 'Gaji Maret 2026', tanggal: '20 Mar 2026 · 07:30', jumlah: 7500000, isCredit: true, icon: Icons.work_outline, iconBg: Color(0xFFE6F4EA)),
    TxModel(nama: 'Transfer Masuk - Rizki', tanggal: '23 Mar 2026 · 11:00', jumlah: 500000, isCredit: true, icon: Icons.arrow_downward, iconBg: Color(0xFFE6F4EA)),
    TxModel(nama: 'Tagihan Listrik PLN', tanggal: '22 Mar 2026 · 09:00', jumlah: 312000, isCredit: false, icon: Icons.bolt, iconBg: Color(0xFFFFF0E0)),
    TxModel(nama: 'Top Up OVO', tanggal: '21 Mar 2026 · 13:15', jumlah: 200000, isCredit: false, icon: Icons.account_balance_wallet, iconBg: Color(0xFFF0E9FB)),
    TxModel(nama: 'Pembayaran BPJS', tanggal: '20 Mar 2026 · 10:30', jumlah: 150000, isCredit: false, icon: Icons.local_hospital, iconBg: Color(0xFFFCE8F0)),
    TxModel(nama: 'Refund Shopee', tanggal: '19 Mar 2026 · 16:45', jumlah: 89000, isCredit: true, icon: Icons.replay, iconBg: Color(0xFFE6F4EA)),
    TxModel(nama: 'Transfer ke Anisa', tanggal: '18 Mar 2026 · 14:20', jumlah: 750000, isCredit: false, icon: Icons.send, iconBg: Color(0xFFE3EEF9)),
    TxModel(nama: 'Tagihan Internet Biznet', tanggal: '17 Mar 2026 · 11:00', jumlah: 299000, isCredit: false, icon: Icons.wifi, iconBg: Color(0xFFE0F5F5)),
    TxModel(nama: 'Dividen Reksa Dana', tanggal: '15 Mar 2026 · 08:00', jumlah: 125000, isCredit: true, icon: Icons.trending_up, iconBg: Color(0xFFE6F4EA)),
  ];

  List<TxModel> get _filtered {
    if (_filter == 1) return _txList.where((t) => t.isCredit).toList();
    if (_filter == 2) return _txList.where((t) => !t.isCredit).toList();
    return _txList;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BNIAppBar(title: 'Riwayat Transaksi', showBack: false),
      backgroundColor: BNIColors.bg,
      body: Column(children: [
        // Saldo bar
        Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF003366), Color(0xFF0072BC)]),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Saldo Anda', style: TextStyle(color: Colors.white70, fontSize: 12)),
              Text('Rp ${_fmt(UserBNI.saldo)}', style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
            ]),
            const Icon(Icons.credit_card, color: Colors.white38, size: 40),
          ]),
        ),
        // Filter
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6)],
          ),
          child: Row(children: [
            _ftab('Semua', 0),
            _ftab('Masuk', 1),
            _ftab('Keluar', 2),
          ]),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _filtered.length,
            itemBuilder: (_, i) {
              final t = _filtered[i];
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6)],
                ),
                child: Row(children: [
                  Container(
                    width: 44, height: 44,
                    decoration: BoxDecoration(color: t.iconBg, shape: BoxShape.circle),
                    child: Icon(t.icon, color: BNIColors.primary, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(t.nama, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                    Text(t.tanggal, style: const TextStyle(color: BNIColors.textGrey, fontSize: 11)),
                  ])),
                  Text(
                    '${t.isCredit ? '+' : '-'}Rp ${_fmt(t.jumlah)}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: t.isCredit ? const Color(0xFF1B5E20) : const Color(0xFFB71C1C),
                    ),
                  ),
                ]),
              );
            },
          ),
        ),
      ]),
    );
  }

  Widget _ftab(String label, int idx) {
    final active = _filter == idx;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _filter = idx),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: active ? BNIColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(label,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: active ? Colors.white : Colors.grey)),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════
// PEMBAYARAN PAGE
// ═══════════════════════════════════════════════════
class PembayaranPage extends StatelessWidget {
  const PembayaranPage({super.key});

  static const List<Map<String, dynamic>> _cats = [
    {'icon': Icons.bolt, 'label': 'Listrik PLN', 'sub': 'Token & Pascabayar', 'color': Color(0xFFFFF0E0)},
    {'icon': Icons.water_drop, 'label': 'PDAM / Air', 'sub': 'Tagihan air bersih', 'color': Color(0xFFE3EEF9)},
    {'icon': Icons.wifi, 'label': 'Internet', 'sub': 'Biznet, IndiHome, dll', 'color': Color(0xFFE6F4EA)},
    {'icon': Icons.local_hospital, 'label': 'BPJS', 'sub': 'Kesehatan & Tenaga Kerja', 'color': Color(0xFFFCE8F0)},
    {'icon': Icons.shopping_bag, 'label': 'E-Commerce', 'sub': 'Shopee, Tokopedia', 'color': Color(0xFFF0E9FB)},
    {'icon': Icons.tv, 'label': 'TV Kabel', 'sub': 'MNC, K-Vision', 'color': Color(0xFFE0F5F5)},
    {'icon': Icons.school, 'label': 'Pendidikan', 'sub': 'SPP, Beasiswa', 'color': Color(0xFFFFF8E6)},
    {'icon': Icons.local_gas_station, 'label': 'PGAS', 'sub': 'Tagihan gas', 'color': Color(0xFFF5F5F5)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BNIAppBar(title: 'Pembayaran'),
      backgroundColor: BNIColors.bg,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 2.6,
          ),
          itemCount: _cats.length,
          itemBuilder: (_, i) {
            final c = _cats[i];
            return GestureDetector(
              onTap: () => _payDialog(context, c['label']),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6)],
                ),
                child: Row(children: [
                  Container(
                    width: 38, height: 38,
                    decoration: BoxDecoration(color: c['color'], borderRadius: BorderRadius.circular(10)),
                    child: Icon(c['icon'], color: BNIColors.primary, size: 20),
                  ),
                  const SizedBox(width: 8),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text(c['label'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: BNIColors.textDark)),
                    Text(c['sub'], style: const TextStyle(color: BNIColors.textGrey, fontSize: 10)),
                  ])),
                ]),
              ),
            );
          },
        ),
      ),
    );
  }

  void _payDialog(BuildContext ctx, String label) {
    final ctrl = TextEditingController();
    showDialog(
      context: ctx,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Bayar $label', style: const TextStyle(fontWeight: FontWeight.bold)),
        content: TextField(
          controller: ctrl,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: 'ID / Nomor Pelanggan',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            prefixIcon: const Icon(Icons.person_outline),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: BNIColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
            onPressed: () {
              Navigator.pop(ctx);
              if (ctrl.text.isNotEmpty) _snack(ctx, 'Pembayaran $label berhasil! ✓');
            },
            child: const Text('Bayar', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════
// PULSA & DATA PAGE
// ═══════════════════════════════════════════════════
class PulsaPage extends StatefulWidget {
  const PulsaPage({super.key});
  @override
  State<PulsaPage> createState() => _PulsaPageState();
}

class _PulsaPageState extends State<PulsaPage> with SingleTickerProviderStateMixin {
  late TabController _tab;
  int _provIdx = -1;
  int _amtIdx = -1;
  final _phone = TextEditingController();

  static const List<Map<String, dynamic>> _providers = [
    {'name': 'Telkomsel', 'icon': Icons.signal_cellular_alt, 'color': Color(0xFFFFE0E0)},
    {'name': 'Indosat', 'icon': Icons.signal_cellular_alt_2_bar, 'color': Color(0xFFE3EEF9)},
    {'name': 'XL / Axis', 'icon': Icons.signal_cellular_alt_1_bar, 'color': Color(0xFFF0E9FB)},
    {'name': 'Smartfren', 'icon': Icons.signal_cellular_connected_no_internet_4_bar, 'color': Color(0xFFFFF0E0)},
    {'name': 'GoPay', 'icon': Icons.account_balance_wallet, 'color': Color(0xFFE6F4EA)},
    {'name': 'OVO', 'icon': Icons.account_balance_wallet_outlined, 'color': Color(0xFFF0E9FB)},
  ];
  static const List<String> _pulsa = ['10.000', '25.000', '50.000', '100.000'];
  static const List<String> _paket = ['1 GB / 7 hari', '3 GB / 30 hari', '6 GB / 30 hari', '12 GB / 30 hari'];

  @override
  void initState() { super.initState(); _tab = TabController(length: 2, vsync: this); }
  @override
  void dispose() { _tab.dispose(); _phone.dispose(); super.dispose(); }

  void _beli() {
    if (_provIdx == -1) { _snack(context, 'Pilih provider'); return; }
    if (_phone.text.isEmpty) { _snack(context, 'Masukkan nomor HP'); return; }
    if (_amtIdx == -1) { _snack(context, 'Pilih nominal'); return; }
    final items = _tab.index == 0 ? _pulsa : _paket;
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.check_circle, color: Colors.green, size: 52),
          const SizedBox(height: 10),
          Text(_tab.index == 0 ? 'Pulsa Berhasil!' : 'Paket Data Berhasil!',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: BNIColors.bg, borderRadius: BorderRadius.circular(12)),
            child: Column(children: [
              _r('Provider', _providers[_provIdx]['name']),
              _r('Nomor', _phone.text),
              _r(_tab.index == 0 ? 'Nominal' : 'Paket', items[_amtIdx]),
            ]),
          ),
          const SizedBox(height: 16),
          SizedBox(width: double.infinity, child: ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: BNIColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
            onPressed: () => Navigator.pop(context),
            child: const Text('Selesai', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          )),
        ]),
      ),
    );
  }

  Widget _r(String k, String v) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(k, style: const TextStyle(color: BNIColors.textGrey, fontSize: 13)),
      Text(v, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
    ]),
  );

  @override
  Widget build(BuildContext context) {
    final amounts = _tab.index == 0 ? _pulsa : _paket;
    return Scaffold(
      appBar: const BNIAppBar(title: 'Pulsa & Paket Data'),
      backgroundColor: BNIColors.bg,
      body: Column(children: [
        Container(
          color: BNIColors.primary,
          child: TabBar(
           controller: _tab,
            onTap: (_) => setState(() => _amtIdx = -1),
            indicatorColor: BNIColors.gold,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white54,
            tabs: const [Tab(text: 'Pulsa'), Tab(text: 'Paket Data')],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Pilih Provider', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              const SizedBox(height: 10),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 1.1,
                ),
                itemCount: _providers.length,
                itemBuilder: (_, i) {
                  final p = _providers[i];
                  final sel = _provIdx == i;
                  return GestureDetector(
                    onTap: () => setState(() => _provIdx = i),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: sel ? BNIColors.primary : Colors.transparent, width: 2),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6)],
                      ),
                      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Icon(p['icon'], color: BNIColors.primary, size: 28),
                        const SizedBox(height: 6),
                        Text(p['name'], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600), textAlign: TextAlign.center),
                      ]),
                    ),
                  );
                },
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6)]),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Nomor HP', style: TextStyle(fontSize: 12, color: BNIColors.textGrey)),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _phone,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      hintText: 'Masukkan nomor HP tujuan',
                      prefixIcon: const Icon(Icons.phone, color: BNIColors.primary),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: BNIColors.primary, width: 1.5)),
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFFE0E0E0))),
                    ),
                  ),
                ]),
              ),
              const SizedBox(height: 14),
              Text(_tab.index == 0 ? 'Pilih Nominal Pulsa' : 'Pilih Paket Data',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8, runSpacing: 8,
                children: List.generate(amounts.length, (i) {
                  final sel = _amtIdx == i;
                  return GestureDetector(
                    onTap: () => setState(() => _amtIdx = i),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: sel ? const Color(0xFFE3EEF9) : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: sel ? BNIColors.primary : const Color(0xFFE0E0E0), width: sel ? 1.5 : 1),
                      ),
                      child: Text(
                        _tab.index == 0 ? 'Rp ${amounts[i]}' : amounts[i],
                        style: TextStyle(fontSize: 13, fontWeight: sel ? FontWeight.bold : FontWeight.normal,
                            color: sel ? BNIColors.primary : BNIColors.textGrey),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: BNIColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: _beli,
                  icon: const Icon(Icons.shopping_cart_checkout, color: Colors.white),
                  label: const Text('Beli Sekarang', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                ),
              ),
            ]),
          ),
        ),
      ]),
    );
  }
}

// ═══════════════════════════════════════════════════
// INVESTASI PAGE
// ═══════════════════════════════════════════════════
class InvestasiPage extends StatelessWidget {
  const InvestasiPage({super.key});

  static const List<Map<String, dynamic>> _products = [
    {'icon': Icons.bar_chart, 'name': 'Reksa Dana', 'sub': 'Mulai Rp 10.000', 'ret': '+7.8%', 'color': Color(0xFFE3EEF9)},
    {'icon': Icons.trending_up, 'name': 'Saham', 'sub': 'BEI Pasar Modal', 'ret': '+11.5%', 'color': Color(0xFFE6F4EA)},
    {'icon': Icons.description_outlined, 'name': 'SBN / ORI', 'sub': 'Surat Berharga Negara', 'ret': '+6.5%', 'color': Color(0xFFFFF0E0)},
    {'icon': Icons.star_outline, 'name': 'Emas Digital', 'sub': 'Beli mulai 0.01 gram', 'ret': '+9.1%', 'color': Color(0xFFFFF8E6)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BNIAppBar(title: 'BNI Investasi', showBack: false),
      backgroundColor: BNIColors.bg,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          // Portofolio
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF003366), Color(0xFF004B87), Color(0xFF0072BC)]),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Total Portofolio', style: TextStyle(color: Colors.white70, fontSize: 12)),
              const SizedBox(height: 4),
              const Text('Rp 18.250.000', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: Colors.green.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
                child: const Text('↑ +6.8% bulan ini', style: TextStyle(color: Color(0xFFA5D6A7), fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            ]),
          ),
          const SizedBox(height: 16),
          const Align(alignment: Alignment.centerLeft,
              child: Text('Produk Investasi', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15))),
          const SizedBox(height: 10),
          ..._products.map((p) => GestureDetector(
            onTap: () => _snack(context, '${p['name']} — Imbal hasil ${p['ret']} p.a'),
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
              ),
              child: Row(children: [
                Container(
                  width: 48, height: 48,
                  decoration: BoxDecoration(color: p['color'], borderRadius: BorderRadius.circular(12)),
                  child: Icon(p['icon'], color: BNIColors.primary, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(p['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  Text(p['sub'], style: const TextStyle(color: BNIColors.textGrey, fontSize: 12)),
                ])),
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Text(p['ret'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF1B5E20))),
                  const Text('p.a', style: TextStyle(color: BNIColors.textGrey, fontSize: 11)),
                ]),
              ]),
            ),
          )),
        ]),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════
// DEPOSITO PAGE
// ═══════════════════════════════════════════════════
class DepositoPage extends StatelessWidget {
  const DepositoPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BNIAppBar(title: 'Deposito BNI'),
      backgroundColor: BNIColors.bg,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          Container(
            width: double.infinity, padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF0F6E56), Color(0xFF1D9E75)]),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
              Text('Total Deposito Aktif', style: TextStyle(color: Colors.white70, fontSize: 12)),
              Text('Rp 30.000.000', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
              Text('2 deposito berjalan', style: TextStyle(color: Colors.white60, fontSize: 12)),
            ]),
          ),
          const SizedBox(height: 16),
          const Align(alignment: Alignment.centerLeft,
              child: Text('Deposito Aktif', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15))),
          const SizedBox(height: 10),
          _depCard('Deposito BNI #1', 'Rp 15.000.000', '6 Bulan', '5.25%', '20 Sep 2026'),
          _depCard('Deposito BNI #2', 'Rp 15.000.000', '12 Bulan', '5.75%', '20 Mar 2027'),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: BNIColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () => _snack(context, 'Form buka deposito baru dibuka'),
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text('Buka Deposito Baru', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _depCard(String title, String amount, String tenor, String rate, String jatuhTempo) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
      ),
      child: Column(children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(color: const Color(0xFFE6F4EA), borderRadius: BorderRadius.circular(20)),
            child: const Text('Aktif', style: TextStyle(color: Color(0xFF1B5E20), fontSize: 11, fontWeight: FontWeight.bold)),
          ),
        ]),
        const SizedBox(height: 8),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('$amount · $tenor', style: const TextStyle(color: BNIColors.textGrey, fontSize: 13)),
          Text('$rate p.a', style: const TextStyle(color: BNIColors.primary, fontWeight: FontWeight.bold, fontSize: 13)),
        ]),
        const SizedBox(height: 4),
        Align(alignment: Alignment.centerLeft,
            child: Text('Jatuh tempo: $jatuhTempo', style: const TextStyle(color: BNIColors.textGrey, fontSize: 12))),
      ]),
    );
  }
}

// ═══════════════════════════════════════════════════
// PINJAMAN PAGE
// ═══════════════════════════════════════════════════
class PinjamanPage extends StatelessWidget {
  const PinjamanPage({super.key});

  static const List<Map<String, dynamic>> _loans = [
    {'icon': Icons.credit_card, 'name': 'BNI Flexi', 'sub': 'Kredit Tanpa Agunan', 'det': 'Bunga 0.58%/bulan', 'color': Color(0xFFE3EEF9)},
    {'icon': Icons.home, 'name': 'BNI Griya', 'sub': 'Kredit Pemilikan Rumah', 'det': 'Tenor hingga 30 tahun', 'color': Color(0xFFE6F4EA)},
    {'icon': Icons.directions_car, 'name': 'BNI OTO', 'sub': 'Kredit Kendaraan Bermotor', 'det': 'DP mulai 15%', 'color': Color(0xFFFFF0E0)},
    {'icon': Icons.business, 'name': 'Kredit Usaha', 'sub': 'Modal usaha & investasi', 'det': 'Plafon hingga 5 Miliar', 'color': Color(0xFFF0E9FB)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BNIAppBar(title: 'Pinjaman BNI'),
      backgroundColor: BNIColors.bg,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Produk Pinjaman', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 12),
          ..._loans.map((l) => GestureDetector(
            onTap: () => _snack(context, '${l['name']}: ${l['det']}'),
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(14),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
              ),
              child: Row(children: [
                Container(
                  width: 52, height: 52,
                  decoration: BoxDecoration(color: l['color'], borderRadius: BorderRadius.circular(12)),
                  child: Icon(l['icon'], color: BNIColors.primary, size: 26),
                ),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  Text(l['sub'], style: const TextStyle(color: BNIColors.textGrey, fontSize: 12)),
                  const SizedBox(height: 4),
                  Text(l['det'], style: const TextStyle(color: BNIColors.primary, fontWeight: FontWeight.w600, fontSize: 12)),
                ])),
                const Icon(Icons.chevron_right, color: Colors.grey),
              ]),
            ),
          )),
        ]),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════
// NOTIFIKASI PAGE
// ═══════════════════════════════════════════════════
class NotifikasiPage extends StatelessWidget {
  const NotifikasiPage({super.key});

  static const List<Map<String, dynamic>> _notifs = [
    {'title': 'Gaji Masuk 🎉', 'body': 'Gaji Maret 2026 sebesar Rp 7.500.000 telah masuk ke rekening BNI Taplus Anda.', 'time': '20 Mar 2026, 07:30', 'read': false},
    {'title': 'Transfer Masuk Berhasil', 'body': 'Rp 500.000 dari Rizki Ramadan telah masuk ke rekening Anda.', 'time': '23 Mar 2026, 11:00', 'read': false},
    {'title': 'Pembayaran PLN Sukses', 'body': 'Tagihan listrik Maret Rp 312.000 berhasil dibayar via BNI Mobile.', 'time': '22 Mar 2026, 09:00', 'read': true},
    {'title': 'Promo Gratis Transfer', 'body': 'Transfer sesama BNI gratis 24 jam! Berlaku hingga 31 Maret 2026.', 'time': '21 Mar 2026', 'read': true},
    {'title': 'BNI Rewards Poin Masuk', 'body': 'Selamat! Anda mendapatkan 250 poin BNI Rewards dari transaksi terakhir.', 'time': '20 Mar 2026', 'read': true},
    {'title': 'Login Perangkat Baru', 'body': 'Akun Anda berhasil masuk dari perangkat baru di Surabaya, Jawa Timur.', 'time': '19 Mar 2026', 'read': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BNIAppBar(title: 'Notifikasi'),
      backgroundColor: BNIColors.bg,
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _notifs.length,
        itemBuilder: (_, i) {
          final n = _notifs[i];
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: n['read'] ? Colors.white : const Color(0xFFEDF3FA),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6)],
            ),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                width: 10, height: 10,
                margin: const EdgeInsets.only(top: 4, right: 10),
                decoration: BoxDecoration(
                  color: n['read'] ? Colors.grey.shade300 : BNIColors.primary,
                  shape: BoxShape.circle,
                ),
              ),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(n['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: BNIColors.textDark)),
                const SizedBox(height: 3),
                Text(n['body'], style: const TextStyle(color: BNIColors.textGrey, fontSize: 12, height: 1.4)),
                const SizedBox(height: 4),
                Text(n['time'], style: const TextStyle(color: Color(0xFFBBBBBB), fontSize: 11)),
              ])),
            ]),
          );
        },
      ),
    );
  }
}

// ═══════════════════════════════════════════════════
// QRIS PAGE
// ═══════════════════════════════════════════════════
class QRISPage extends StatelessWidget {
  const QRISPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BNIAppBar(title: 'QRIS BNI', showBack: false),
      backgroundColor: BNIColors.bg,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 16)],
            ),
            child: Column(children: [
              // QR visual
              Container(
                width: 230, height: 230,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: BNIColors.primary, width: 3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: CustomPaint(painter: BNIQRPainter()),
              ),
              const SizedBox(height: 16),
              const Text(UserBNI.name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: BNIColors.textDark)),
              const SizedBox(height: 2),
              Text('BNI · ${UserBNI.noRekening}', style: const TextStyle(color: BNIColors.textGrey, fontSize: 13)),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(color: const Color(0xFFE3EEF9), borderRadius: BorderRadius.circular(20)),
                child: const Text('Scan untuk membayar', style: TextStyle(color: BNIColors.primary, fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            ]),
          ),
          const SizedBox(height: 20),
          const Text('Tunjukkan kode QR ini kepada kasir',
              style: TextStyle(color: BNIColors.textGrey, fontSize: 13), textAlign: TextAlign.center),
          const SizedBox(height: 20),
          Row(children: [
            Expanded(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: BNIColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => _snack(context, 'Kamera dibuka untuk scan QR'),
                icon: const Icon(Icons.qr_code_scanner, color: Colors.white),
                label: const Text('Scan QR', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: BNIColors.primary, width: 1.5),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => _snack(context, 'QR Code disimpan ke galeri'),
                icon: const Icon(Icons.download, color: BNIColors.primary),
                label: const Text('Simpan QR', style: TextStyle(color: BNIColors.primary, fontWeight: FontWeight.bold)),
              ),
            ),
          ]),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: BNIColors.accent, width: 1.5),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () => _snack(context, 'Permintaan bayar dikirim'),
              icon: const Icon(Icons.request_quote, color: BNIColors.accent),
              label: const Text('Minta Pembayaran', style: TextStyle(color: BNIColors.accent, fontWeight: FontWeight.bold)),
            ),
          ),
        ]),
      ),
    );
  }
}

class BNIQRPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = BNIColors.primary;
    final w = Paint()..color = Colors.white;
    final s = size.width;
    final b = s / 21;

    canvas.drawRect(Rect.fromLTWH(0, 0, s, s), w);

    void corner(double x, double y) {
      canvas.drawRect(Rect.fromLTWH(x, y, 7 * b, 7 * b), p);
      canvas.drawRect(Rect.fromLTWH(x + b, y + b, 5 * b, 5 * b), w);
      canvas.drawRect(Rect.fromLTWH(x + 2 * b, y + 2 * b, 3 * b, 3 * b), p);
    }

    corner(0, 0);
    corner(s - 7 * b, 0);
    corner(0, s - 7 * b);

    final dots = [
      [8,0],[10,0],[12,0],[9,1],[11,1],[8,2],[12,2],[8,4],[9,4],[11,4],[12,4],[10,5],
      [14,0],[16,0],[18,0],[20,0],[15,1],[17,1],[19,1],[14,2],[20,2],[14,4],[16,4],[18,4],[20,4],
      [0,8],[2,8],[4,8],[0,10],[4,10],[1,11],[3,11],[0,12],[2,12],[4,12],
      [8,8],[10,8],[12,8],[9,9],[11,9],[8,10],[10,10],[12,10],[8,12],[10,12],[12,12],
      [14,8],[16,8],[18,8],[20,8],[15,9],[19,9],[14,10],[16,10],[20,10],[14,12],[16,12],[18,12],[20,12],
      [8,14],[10,14],[9,15],[11,15],[8,16],[10,16],[12,16],[8,18],[10,18],[9,19],[11,19],[8,20],[10,20],
      [14,14],[16,14],[18,14],[20,14],[15,16],[17,16],[14,18],[16,18],[18,18],[20,18],[15,20],[19,20],
    ];
    for (final d in dots) {
      canvas.drawRect(Rect.fromLTWH(d[0] * b, d[1] * b, b - 1, b - 1), p);
    }

    // Center BNI mark
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(s / 2, s / 2), width: 3.5 * b, height: 2 * b), Radius.circular(b / 3)),
      p,
    );
    final tp = TextPainter(
      text: const TextSpan(text: 'BNI', style: TextStyle(color: Colors.white, fontSize: 7, fontWeight: FontWeight.bold)),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(s / 2 - tp.width / 2, s / 2 - tp.height / 2));
  }

  @override
  bool shouldRepaint(_) => false;
}

// ═══════════════════════════════════════════════════
// LAINNYA PAGE
// ═══════════════════════════════════════════════════
class LainnyaPage extends StatelessWidget {
  const LainnyaPage({super.key});

  static const List<Map<String, dynamic>> _items = [
    {'icon': Icons.security, 'label': 'Asuransi BNI Life', 'color': Color(0xFFFCE8F0)},
    {'icon': Icons.star, 'label': 'BNI Emas', 'color': Color(0xFFFFF8E6)},
    {'icon': Icons.flight, 'label': 'Tiket Pesawat', 'color': Color(0xFFE3EEF9)},
    {'icon': Icons.hotel, 'label': 'Pesan Hotel', 'color': Color(0xFFE0F5F5)},
    {'icon': Icons.volunteer_activism, 'label': 'Donasi & Zakat', 'color': Color(0xFFE6F4EA)},
    {'icon': Icons.sports_esports, 'label': 'Voucher Game', 'color': Color(0xFFF0E9FB)},
    {'icon': Icons.local_parking, 'label': 'Bayar Parkir', 'color': Color(0xFFFFF0E0)},
    {'icon': Icons.emoji_events, 'label': 'BNI Rewards', 'color': Color(0xFFFFF8E6)},
    {'icon': Icons.train, 'label': 'Tiket Kereta', 'color': Color(0xFFE3EEF9)},
    {'icon': Icons.chat_bubble_outline, 'label': 'BNI Call', 'color': Color(0xFFF5F5F5)},
    {'icon': Icons.map_outlined, 'label': 'ATM & Cabang', 'color': Color(0xFFE6F4EA)},
    {'icon': Icons.settings_outlined, 'label': 'Pengaturan', 'color': Color(0xFFF5F5F5)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BNIAppBar(title: 'Layanan Lainnya'),
      backgroundColor: BNIColors.bg,
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4, mainAxisSpacing: 14, crossAxisSpacing: 10,
        ),
        itemCount: _items.length,
        itemBuilder: (_, i) {
          final item = _items[i];
          return GestureDetector(
            onTap: () => _snack(context, '${item['label']} — Segera tersedia'),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 52, height: 52,
                  decoration: BoxDecoration(color: item['color'], shape: BoxShape.circle),
                  child: Icon(item['icon'], color: BNIColors.primary, size: 24),
                ),
                const SizedBox(height: 6),
                Text(item['label'],
                    style: const TextStyle(fontSize: 9, color: BNIColors.textGrey, fontWeight: FontWeight.w500),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ═══════════════════════════════════════════════════
// HELPERS
// ═══════════════════════════════════════════════════
String _fmt(double value) {
  final str = value.toStringAsFixed(0);
  final res = StringBuffer();
  for (int i = 0; i < str.length; i++) {
    if (i > 0 && (str.length - i) % 3 == 0) res.write('.');
    res.write(str[i]);
  }
  return res.toString();
}

void _snack(BuildContext context, String msg) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(msg),
    backgroundColor: BNIColors.primary,
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    duration: const Duration(seconds: 2),
  ));
}

String _timeNow() {
  final now = DateTime.now();
  return '${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year} · ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
}
