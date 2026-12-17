import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:totalx/features/home/users/users_model.dart';

class ListWidget extends StatelessWidget {
  final UserModel u;

  const ListWidget({super.key, required this.u});

  ImageProvider? _avatarImage() {
    if (u.imageUrl.isEmpty) return null;
    if (u.imageUrl.startsWith('http')) {
      return NetworkImage(u.imageUrl);
    }
    try {
      final raw = u.imageUrl.contains(',')
          ? u.imageUrl.split(',').last
          : u.imageUrl;
      return MemoryImage(base64Decode(raw));
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final avatar = _avatarImage();
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.only(
              left: 14,
              right: 16,
              top: 12,
              bottom: 12,
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 34,
                  backgroundImage: avatar,
                  child: avatar == null
                      ? const Icon(Icons.person, size: 36)
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        u.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Age: ${u.age}',
                        style: const TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
