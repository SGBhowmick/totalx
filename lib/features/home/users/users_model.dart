import 'package:cloud_firestore/cloud_firestore.dart';

enum AgeFilter { all, older, younger }

class UserModel {
  final String id;
  final String name;
  final String phone;
  final int age;
  final String imageUrl;

  UserModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.age,
    required this.imageUrl,
  });

  bool get isOlder => age > 60;
  bool get isYounger => age < 60;

  factory UserModel.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data() ?? {};
    return UserModel(
      id: doc.id,
      name: (d['name'] ?? '').toString(),
      phone: (d['phone'] ?? '').toString(),
      age: (d['age'] as num?)?.toInt() ?? 0,
      imageUrl: (d['imageUrl'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toMap() => {
    'name': name,
    'phone': phone,
    'age': age,
    'imageUrl': imageUrl,
    'createdAt': FieldValue.serverTimestamp(),
  };
}
