class Legenda {
  final String id;
  final String title;
  final String region;
  final String place;
  final String summary;
  final String imageAsset;
  final int readMinutes;
  final List<String> characters;
  final List<String> story;
  final String moral;
  final bool hasAudio;
  final double rating;
  final String readers;

  const Legenda({
    required this.id,
    required this.title,
    required this.region,
    required this.place,
    required this.summary,
    required this.imageAsset,
    required this.readMinutes,
    required this.characters,
    required this.story,
    required this.moral,
    this.hasAudio = false,
    this.rating = 4.8,
    this.readers = '1.0k',
  });
}