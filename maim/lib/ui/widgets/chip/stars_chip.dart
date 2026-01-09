// Widget to disaply a restaurant stars chip

import 'package:flutter/material.dart';

class StarsChip extends StatelessWidget {
  const StarsChip({super.key});

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(Icons.star, size: 18),
      label: Text("4.3"),
      backgroundColor: Colors.blue.shade100,
    );
  }
}

