class BannerEntity {
    final String title;
    final String shortDescription;
    final String slug;
    final String urlImage;
    final DateTime createdAt;
    final int v;

    BannerEntity({
        required this.title,
        required this.shortDescription,
        required this.slug,
        required this.urlImage,
        required this.createdAt,
        required this.v,
    });

}