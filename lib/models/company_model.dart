class CompanyModel {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? address;
  final String? description;
  final String? website;
  final String? logoUrl;
  final DateTime createdAt;

  CompanyModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.address,
    this.description,
    this.website,
    this.logoUrl,
    required this.createdAt,
  });

  factory CompanyModel.fromMap(Map<String, dynamic> map, String id) {
    return CompanyModel(
      id: id,
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'],
      address: map['address'],
      description: map['description'],
      website: map['website'],
      logoUrl: map['logoUrl'],
      createdAt: map['createdAt']?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
      'description': description,
      'website': website,
      'logoUrl': logoUrl,
      'createdAt': createdAt,
    };
  }
}
