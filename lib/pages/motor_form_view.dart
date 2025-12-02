import 'dart:io';
import 'dart:convert' show base64Encode;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../controllers/motor_controller.dart';
import '../models/motor_model.dart';

class MotorFormView extends StatefulWidget {
  final MotorController controller;
  final MotorModel? motor;

  const MotorFormView({
    super.key,
    required this.controller,
    this.motor,
  });

  @override
  State<MotorFormView> createState() => _MotorFormViewState();
}

class _MotorFormViewState extends State<MotorFormView> {
  final nameC = TextEditingController();
  final priceC = TextEditingController();
  final overviewC = TextEditingController();
  final ccC = TextEditingController();
  final hpC = TextEditingController();
  final speedC = TextEditingController();
  final torqueC = TextEditingController();

  List<String> images = [];

  @override
  void initState() {
    super.initState();

    if (widget.motor != null) {
      nameC.text = widget.motor!.name;
      priceC.text = widget.motor!.price.toString();
      overviewC.text = widget.motor!.overview;
      ccC.text = widget.motor!.cc.toString();
      hpC.text = widget.motor!.horsepower.toString();
      speedC.text = widget.motor!.topSpeed.toString();
      torqueC.text = widget.motor!.torque.toString();
      images = List.from(widget.motor!.images);
    }
  }

  Future pickImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery);

    if (file != null) {
      if (kIsWeb) {
        final bytes = await file.readAsBytes();
        final base64 = base64Encode(bytes);
        setState(() {
          images.add('data:image/png;base64,$base64');
        });
      } else {
        setState(() {
          images.add(file.path);
        });
      }
    }
  }

  void save() {
    if (nameC.text.isEmpty ||
        priceC.text.isEmpty ||
        overviewC.text.isEmpty ||
        images.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Harap isi semua data!")),
      );
      return;
    }

    if (widget.motor == null) {
      // CREATE
      widget.controller.motors.add(
        MotorModel(
          id: DateTime.now().millisecondsSinceEpoch,
          name: nameC.text,
          price: double.tryParse(priceC.text) ?? 0,
          overview: overviewC.text,
          images: images,
          rating: 4.0,
          ratingCount: 1,
          cc: int.tryParse(ccC.text) ?? 0,
          horsepower: int.tryParse(hpC.text) ?? 0,
          topSpeed: int.tryParse(speedC.text) ?? 0,
          torque: int.tryParse(torqueC.text) ?? 0,
          isSold: false,
          isKeep: false,
        ),
      );
    } else {
      // UPDATE
      final m = widget.motor!;
      m.name = nameC.text;
      m.price = double.tryParse(priceC.text) ?? 0;
      m.overview = overviewC.text;
      m.images = images;
      m.cc = int.tryParse(ccC.text) ?? 0;
      m.horsepower = int.tryParse(hpC.text) ?? 0;
      m.topSpeed = int.tryParse(speedC.text) ?? 0;
      m.torque = int.tryParse(torqueC.text) ?? 0;
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.motor == null ? "Tambah Motor" : "Edit Motor"),
        backgroundColor: Colors.red.shade700,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            field("Nama Motor", nameC),
            field("Harga", priceC, type: TextInputType.number),
            field("Overview", overviewC, max: 4),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(child: field("CC", ccC, type: TextInputType.number)),
                const SizedBox(width: 10),
                Expanded(child: field("HP", hpC, type: TextInputType.number)),
              ],
            ),
            Row(
              children: [
                Expanded(
                    child:
                        field("Top Speed", speedC, type: TextInputType.number)),
                const SizedBox(width: 10),
                Expanded(
                    child: field("Torque", torqueC,
                        type: TextInputType.number)),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Foto Motor",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                ElevatedButton.icon(
                  onPressed: pickImage,
                  icon: const Icon(Icons.add_photo_alternate),
                  label: const Text("Tambah Gambar"),
                )
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 110,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: images
                    .map(
                      (img) => Stack(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(right: 10),
                            width: 110,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.grey[300],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: _buildImageWidget(img),
                            ),
                          ),
                          Positioned(
                            right: 6,
                            top: 6,
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  images.remove(img);
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  color: Colors.black54,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.close,
                                    color: Colors.white, size: 18),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade700,
                ),
                child: const Text(
                  "Simpan",
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget field(String title, TextEditingController c,
      {int max = 1, TextInputType type = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: c,
        keyboardType: type,
        maxLines: max,
        decoration: InputDecoration(
          labelText: title,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  Widget _buildImageWidget(String img) {
    if (img.startsWith('http') || img.startsWith('data:image')) {
      return Image.network(
        img,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return const Center(child: Icon(Icons.error));
        },
      );
    } else if (img.startsWith('assets/')) {
      return Image.asset(
        img,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return const Center(child: Icon(Icons.error));
        },
      );
    } else {
      if (kIsWeb) {
        return Container(
          color: Colors.grey[300],
          child: const Center(child: Icon(Icons.image)),
        );
      } else {
        return Image.file(
          File(img),
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Center(child: Icon(Icons.error));
          },
        );
      }
    }
  }
}