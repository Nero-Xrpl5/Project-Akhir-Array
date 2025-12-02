import 'package:flutter/material.dart';

class RatingDialog extends StatefulWidget {
  final Function(double rating) onSubmit;

  const RatingDialog({super.key, required this.onSubmit});

  @override
  State<RatingDialog> createState() => _RatingDialogState();
}

class _RatingDialogState extends State<RatingDialog> {
  double rating = 0;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(
        "Beri Rating",
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Seberapa bagus motor ini?",
            style: TextStyle(color: Colors.grey.shade700),
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              5,
              (i) => IconButton(
                icon: Icon(
                  i < rating ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                  size: 32,
                ),
                onPressed: () {
                  setState(() => rating = i + 1.0);
                },
              ),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          child: const Text("Batal"),
          onPressed: () => Navigator.pop(context),
        ),
        ElevatedButton(
          child: const Text("Kirim"),
          onPressed: () {
            if (rating > 0) {
              widget.onSubmit(rating);
              Navigator.pop(context);
            }
          },
        ),
      ],
    );
  }
}
