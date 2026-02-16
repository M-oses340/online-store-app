class UserModel {
  final String id;
  final String email;
  final String name;
  final String imageUrl;
  final String clerkId;
  final String? stripeCustomerId;
  final List<AddressModel> addresses;
  final List<String> wishlist;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    this.imageUrl = "",
    required this.clerkId,
    this.stripeCustomerId,
    this.addresses = const [],
    this.wishlist = const [],
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'] ?? '',
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      clerkId: json['clerkId'] ?? '',
      stripeCustomerId: json['stripeCustomerId'],
      addresses: (json['addresses'] as List? ?? [])
          .map((e) => AddressModel.fromJson(e))
          .toList(),
      wishlist: List<String>.from(json['wishlist'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'name': name,
      'imageUrl': imageUrl,
      'clerkId': clerkId,
      'addresses': addresses.map((e) => e.toJson()).toList(),
      'wishlist': wishlist,
    };
  }
}

class AddressModel {
  final String? id; // MongoDB subdocument ID
  final String label;
  final String fullName;
  final String streetAddress;
  final String city;
  final String state;
  final String zipCode;
  final String phoneNumber;
  final bool isDefault;

  AddressModel({
    this.id,
    required this.label,
    required this.fullName,
    required this.streetAddress,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.phoneNumber,
    this.isDefault = false,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: json['_id'],
      label: json['label'] ?? '',
      fullName: json['fullName'] ?? '',
      streetAddress: json['streetAddress'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      zipCode: json['zipCode'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      isDefault: json['isDefault'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'label': label,
      'fullName': fullName,
      'streetAddress': streetAddress,
      'city': city,
      'state': state,
      'zipCode': zipCode,
      'phoneNumber': phoneNumber,
      'isDefault': isDefault,
    };
  }
}