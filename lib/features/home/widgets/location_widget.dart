import 'package:flutter/material.dart';

class LocationWidget extends StatelessWidget {
  const LocationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(2.0),
      child: Row(
        children: const [
          Icon(Icons.location_on, size: 20, color: Colors.white),
          SizedBox(width: 2),
          Text('Nilambur', style: TextStyle(color: Colors.white, fontSize: 16)),
        ],
      ),
    );
  }
}
