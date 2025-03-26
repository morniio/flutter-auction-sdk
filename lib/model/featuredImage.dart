class FeaturedImage {
  FeaturedImage({
    required this.id,
    required this.type,
    required this.name,
    required this.path,
    required this.extension,
    required this.size,
    required this.status,
    required this.s3,
    required this.createdAt,
    required this.oldPath,
    required this.thumb,
    required this.url,
  });

  final int? id;
  final dynamic type;
  final dynamic name;
  final String? path;
  final String? extension;
  final int? size;
  final int? status;
  final int? s3;
  final DateTime? createdAt;
  final dynamic oldPath;
  final String? thumb;
  final String? url;

  factory FeaturedImage.fromJson(Map<String, dynamic> json){
    return FeaturedImage(
      id: json["id"],
      type: json["type"],
      name: json["name"],
      path: json["path"],
      extension: json["extension"],
      size: json["size"],
      status: json["status"],
      s3: json["s3"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      oldPath: json["old_path"],
      thumb: json["thumb"],
      url: json["url"],
    );
  }

}