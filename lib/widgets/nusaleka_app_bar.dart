import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../screens/sign_in_screen.dart';
import '../screens/sign_up_screen.dart';

/// AppBar khusus aplikasi NUSALEKA dengan judul terpusat dan tombol profil
/// yang terhubung dengan AuthProvider untuk fitur Masuk, Daftar, dan Keluar.
class NusalekaAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String subtitle;

  const NusalekaAppBar({
    super.key,
    required this.subtitle,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  void _showProfileSheet(BuildContext context) {
    final authProvider = context.read<AuthProvider>();
    final isLoggedIn = authProvider.isLoggedIn;
    final userName = authProvider.userName.isNotEmpty
        ? authProvider.userName
        : 'Pembaca NUSALEKA';
    final userEmail = authProvider.userEmail.isNotEmpty
        ? authProvider.userEmail
        : 'Mode Tamu — jelajahi legenda Nusantara';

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
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isLoggedIn ? userName : 'Pembaca NUSALEKA',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF654027),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            isLoggedIn
                                ? userEmail
                                : 'Mode Tamu — jelajahi legenda Nusantara',
                            style: const TextStyle(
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
                  child: Text(
                    isLoggedIn
                        ? 'Akun Anda aktif. Selamat menikmati koleksi cerita rakyat dan legenda Nusantara di NUSALEKA.'
                        : 'Masuk atau daftar akun untuk menyimpan cerita favorit dan catatan bacaan Anda.',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF80664F),
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                if (isLoggedIn) ...[
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        Navigator.pop(sheetContext);
                        await authProvider.signOut();
                        if (!context.mounted) return;
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SignInScreen(),
                          ),
                          (route) => false,
                        );
                      },
                      icon: const Icon(Icons.logout, size: 18),
                      label: const Text('Keluar Akun'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFA6402A),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ] else ...[
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.pop(sheetContext);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const SignUpScreen(),
                              ),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF654027),
                            side: const BorderSide(color: Color(0xFF654027)),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text('Daftar Akun'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(sheetContext);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const SignInScreen(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFA6402A),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text('Masuk'),
                        ),
                      ),
                    ],
                  ),
                ],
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