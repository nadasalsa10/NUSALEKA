import 'package:flutter/material.dart';
import '../widgets/nusaleka_app_bar.dart';
import 'home_screen.dart';
import 'legend_list_screen.dart';

/// Kerangka navigasi utama aplikasi NUSALEKA menggunakan BottomNavigationBar.
/// Sengaja tidak memasang AppBar di level MainScreen agar tab yang sudah
/// memiliki AppBar sendiri (seperti LegendListScreen milik Safa) tidak ganda.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  /// Mengubah tab aktif saat pengguna menekan BottomNavigationBar
  /// maupun pintasan navigasi dari dalam HomeScreen.
  void _onTabChange(int index) {
    if (index < 0 || index > 3 || index == _currentIndex) {
      return;
    }
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      HomeScreen(onTabChange: _onTabChange),
      const LegendListScreen(),
      _PlaceholderTabScreen(
        subtitle: 'Cari',
        icon: Icons.search_rounded,
        title: 'Cari Cerita Nusantara',
        description:
            'Halaman pencarian khusus sedang disiapkan oleh anggota tim lain. Anda tetap dapat mencari cerita melalui tab Legenda.',
        actionLabel: 'Buka Daftar Legenda',
        onActionTap: () => _onTabChange(1),
      ),
      _PlaceholderTabScreen(
        subtitle: 'Favorit',
        icon: Icons.favorite_outline_rounded,
        title: 'Favorit Saya',
        description:
            'Daftar legenda tersimpan akan terhubung dengan FavoriteProvider setelah halaman Favorit selesai dibuat oleh anggota tim lain.',
        actionLabel: 'Kembali ke Beranda',
        onActionTap: () => _onTabChange(0),
      ),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: Color(0xFFE6D9C7)),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _onTabChange,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          elevation: 0,
          selectedItemColor: const Color(0xFFA6402A),
          unselectedItemColor: const Color(0xFF80664F),
          selectedFontSize: 11,
          unselectedFontSize: 11,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Beranda',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.menu_book_outlined),
              activeIcon: Icon(Icons.menu_book),
              label: 'Legenda',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              activeIcon: Icon(Icons.search),
              label: 'Cari',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border),
              activeIcon: Icon(Icons.favorite),
              label: 'Favorit',
            ),
          ],
        ),
      ),
    );
  }
}

/// Halaman placeholder sementara untuk tab Cari dan Favorit
/// sambil menunggu implementasi dari anggota tim terkait.
class _PlaceholderTabScreen extends StatelessWidget {
  final String subtitle;
  final IconData icon;
  final String title;
  final String description;
  final String actionLabel;
  final VoidCallback onActionTap;

  const _PlaceholderTabScreen({
    required this.subtitle,
    required this.icon,
    required this.title,
    required this.description,
    required this.actionLabel,
    required this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9EF),
      appBar: NusalekaAppBar(subtitle: subtitle),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFE6D9C7)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF8F0E3),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    size: 28,
                    color: const Color(0xFFA6402A),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF654027),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF80664F),
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 18),
                ElevatedButton(
                  onPressed: onActionTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFA6402A),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(actionLabel),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
