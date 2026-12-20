class BrandScreenmodel {
  const BrandScreenmodel({
    required this.logoAsset,
    required this.title,
    required this.subtitle,
    required this.imageAsset,
    this.accentWord,
  });

  final String logoAsset;
  final String title;
  final String? accentWord;
  final String subtitle;
  final String imageAsset;
}
