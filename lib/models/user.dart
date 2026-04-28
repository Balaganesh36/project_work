import 'dart:typed_data';

class User {
  final String name;
  final String id;
  final String mobile;
  final String emergencyContact;
  final String city;
  final String state;
  final String? photoPath;
  final Uint8List? photoBytes;

  User({
    required this.name,
    required this.id,
    required this.mobile,
    required this.emergencyContact,
    required this.city,
    required this.state,
    this.photoPath,
    this.photoBytes,
  });
}
