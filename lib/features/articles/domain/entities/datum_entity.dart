class DatumEntity {
    final bool typeChange;
    final String title;
    final String shortDescription;
    final bool status;
    final String slug;
    final String urlImage;
    final DateTime createdAt;

    DatumEntity({
        required this.typeChange,
        required this.title,
        required this.shortDescription,
        required this.status,
        required this.slug,
        required this.urlImage,
        required this.createdAt,
    });
}
