import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nusaleka/models/legend.dart';
import 'package:nusaleka/theme/app_theme.dart';
import 'package:nusaleka/widgets/favorite_button.dart';
import 'package:nusaleka/widgets/legend_image.dart';
import 'package:nusaleka/widgets/region_chip.dart';

class DetailScreen extends StatefulWidget {
  final Legend legend;
  final String heroTag;

  const DetailScreen({super.key, required this.legend, required this.heroTag});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final TextEditingController _noteController = TextEditingController();

  String get _noteKey => 'note_${widget.legend.id}';

  @override
  void initState() {
    super.initState();
    _loadNote();
  }

  Future<void> _loadNote() async {
    final prefs = await SharedPreferences.getInstance();
    final note = prefs.getString(_noteKey) ?? '';
    if (!mounted) return;
    setState(() => _noteController.text = note);
  }

  Future<void> _saveNote() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_noteKey, _noteController.text.trim());
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Catatan disimpan')));
  }

  Future<void> _deleteNote() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_noteKey);
    if (!mounted) return;
    setState(() => _noteController.clear());
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Catatan dihapus')));
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Widget _sectionCard({required Widget child, Color color = Colors.white}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final legend = widget.legend;

    return Scaffold(
      appBar: AppBar(
        title: Text('Pembaca Cerita', style: AppText.heading(18)),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Fitur bagikan segera hadir')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Gambar utama + hati + chip daerah
            Stack(
              children: [
                Hero(
                  tag: widget.heroTag,
                  child: LegendImage(
                    imagePath: legend.imageAsset,
                    width: double.infinity,
                    height: 230,
                  ),
                ),
                Positioned(
                  right: 16,
                  top: 16,
                  child: FavoriteButton(legend: legend, circle: true, size: 24),
                ),
                Positioned(
                  left: 16,
                  bottom: 16,
                  child: RegionChip(
                    region: '${legend.region} • ${legend.place}',
                    isSelected: false,
                    onTap: () {},
                  ),
                ),
              ],
            ),

            // Informasi judul
            _sectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.menu_book_outlined, size: 15),
                          SizedBox(width: 4),
                          Text(
                            'Cerita Rakyat Nusantara',
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          const Icon(Icons.access_time, size: 15),
                          const SizedBox(width: 4),
                          Text(
                            '${legend.readMinutes} mnt baca',
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(legend.title, style: AppText.heading(28)),
                  const SizedBox(height: 6),
                  Text(
                    legend.summary,
                    style: const TextStyle(
                      fontStyle: FontStyle.italic,
                      color: AppColors.muted,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'TOKOH UTAMA',
                    style: TextStyle(
                      fontSize: 12,
                      letterSpacing: 1,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: legend.characters.map((name) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.sand,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.person_outline, size: 15),
                            const SizedBox(width: 4),
                            Text(name, style: const TextStyle(fontSize: 12)),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            // Cerita
            _sectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 4,
                        height: 22,
                        decoration: BoxDecoration(
                          color: AppColors.terracotta,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text('Cerita', style: AppText.heading(20)),
                    ],
                  ),
                  const SizedBox(height: 14),
                  ...legend.story.map(
                    (paragraph) => Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Text(
                        paragraph,
                        style: const TextStyle(fontSize: 15, height: 1.65),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Pesan moral
            _sectionCard(
              color: AppColors.gold,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(
                    radius: 16,
                    backgroundColor: AppColors.olive,
                    child: Icon(Icons.star, size: 16, color: AppColors.gold),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Pesan Moral', style: AppText.heading(18)),
                        const SizedBox(height: 6),
                        Text(legend.moral, style: const TextStyle(height: 1.5)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Catatan saya
            _sectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Catatan Saya', style: AppText.heading(18)),
                      const Icon(Icons.edit_note, color: AppColors.terracotta),
                    ],
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Tulis refleksi atau kesan pribadi tentang legenda ini.',
                    style: TextStyle(fontSize: 12, color: AppColors.muted),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _noteController,
                    maxLines: 4,
                    decoration: InputDecoration(
                      hintText: 'Tulis catatanmu di sini...',
                      filled: true,
                      fillColor: AppColors.cream,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: ElevatedButton.icon(
                          onPressed: _saveNote,
                          icon: const Icon(Icons.bookmark_border, size: 18),
                          label: const Text('Simpan Catatan'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 2,
                        child: TextButton.icon(
                          onPressed: _deleteNote,
                          style: TextButton.styleFrom(
                            backgroundColor: AppColors.sand,
                            foregroundColor: AppColors.terracotta,
                            minimumSize: const Size.fromHeight(50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          icon: const Icon(Icons.delete_outline, size: 18),
                          label: const Text('Hapus'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
