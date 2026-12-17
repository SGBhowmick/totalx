import 'package:flutter/material.dart';
import 'package:totalx/features/home/users/users_model.dart';

class ListWidget extends StatelessWidget {
  final UserModel u;

  const ListWidget({super.key, required this.u});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: ListTile(
        enableFeedback: true,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        tileColor: Colors.white,

        onTap: () {
          // Handle user tap if needed
        },
        dense: true,
        leading: const CircleAvatar(radius: 34, child: Icon(Icons.person)),
        title: Text(
          u.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('Age: ${u.age}'),
      ),
    );
  }
}
