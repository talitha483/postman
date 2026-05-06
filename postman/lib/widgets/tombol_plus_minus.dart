import 'package:flutter/material.dart';

class PlusMinusButtons extends StatelessWidget {
  final VoidCallback deleteQuantity;
  final VoidCallback addQuantity;
  final String text;

  PlusMinusButtons({
    Key? key,
    required this.addQuantity,
    required this.deleteQuantity,
    required this.text,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min, // ✅ fix overflow
      children: [
        IconButton(
          onPressed: deleteQuantity,
          icon: const Icon(Icons.remove, size: 18), // ✅ perkecil icon
          padding: EdgeInsets.zero,                  // ✅ hapus padding
          constraints: const BoxConstraints(),       // ✅ hapus constraints default
        ),
        Text(
  text,
  style: const TextStyle(
    fontSize: 14,
    color: Colors.white, // ✅ ganti putih
    fontWeight: FontWeight.bold,
  ),
),
        IconButton(
          onPressed: addQuantity,
          icon: const Icon(Icons.add, size: 18),    // ✅ perkecil icon
          padding: EdgeInsets.zero,                  // ✅ hapus padding
          constraints: const BoxConstraints(),       // ✅ hapus constraints default
        ),
      ],
    );
  }
}