/*
  modal.dart
  - Widget utilitas untuk menampilkan modal full-screen.
  - Digunakan saat menambah atau mengedit motor.
  - showFullModal menerima context dan widget 'content' (biasanya form).
*/

import 'package:flutter/material.dart';

class ModalWidget {
  void showFullModal(BuildContext context, Widget content) {
    showGeneralDialog(
      context: context,
      barrierDismissible: false, // klik luar tidak menutup
      barrierLabel: 'Modal',
      transitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (_, __, ___) {
        // Mengembalikan sebuah Scaffold agar modal punya app bar jika perlu
        return Scaffold(
          appBar: AppBar(
            title: const Text('Edit Motor'),
            backgroundColor: Colors.red.shade800,
            leading: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: content, // isi form / widget dikirim dari pemanggil
          ),
        );
      },
    );
  }
}
