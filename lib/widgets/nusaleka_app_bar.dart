import 'package:flutter/material.dart';

/// AppBar khusus aplikasi NUSALEKA dengan judul terpusat dan tombol profil
/// yang membuka lembar informasi singkat dari bawah layar.
class NusalekaAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String subtitle;

  const NusalekaAppBar({
    super.key,
    required this.subtitle,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  void _showProfileSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFFFFF9EF),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6D9C7),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: const BoxDecoration(
                        color: Color(0xFF654027),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.person_outline,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Pembaca NUSALEKA',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF654027),
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Mode Tamu — jelajahi legenda Nusantara',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF80664F),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F0E3),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFE6D9C7)),
                  ),
                  child: const Text(
                    'NUSALEKA menyajikan koleksi cerita rakyat dan legenda dari berbagai daerah di Indonesia. Fitur masuk dan sinkronisasi akun akan dihubungkan pada tahap integrasi tim.',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF80664F),
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(sheetContext),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFA6402A),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Tutup'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFFFF9EF),
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      centerTitle: true,
      // Menyediakan ruang kiri seimbang agar judul tetap berada tepat di tengah.
      leading: const SizedBox(width: 48),
      title: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'NUSALEKA',
            style: TextStyle(
              color: Color(0xFF654027),
              fontWeight: FontWeight.bold,
              fontSize: 18,
              letterSpacing: 1.1,
            ),
          ),
          Text(
            subtitle,
            style: const TextStyle(
              color: Color(0xFF80664F),
              fontSize: 11,
              fontWeight: FontWeight.normal,
            ),
          ),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: IconButton(
            onPressed: () => _showProfileSheet(context),
            tooltip: 'Info Akun',
            icon: const Icon(
              Icons.person_outline,
              color: Colors.white,
              size: 20,
            ),
            style: IconButton.styleFrom(
              backgroundColor: const Color(0xFF654027),
              minimumSize: const Size(38, 38),
              padding: EdgeInsets.zero,
            ),
          ),
        ),
      ],
    );
  }
}
