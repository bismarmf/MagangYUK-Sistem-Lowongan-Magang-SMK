class DocumentItem {
  final String id;
  final String name;
  final String type; // 'cv', 'surat_pengantar', 'sertifikat'
  final String url;
  final DateTime uploadedAt;
  final int sizeInMB;

  DocumentItem({
    required this.id,
    required this.name,
    required this.type,
    required this.url,
    required this.uploadedAt,
    required this.sizeInMB,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'url': url,
      'uploadedAt': uploadedAt,
      'sizeInMB': sizeInMB,
    };
  }
}
