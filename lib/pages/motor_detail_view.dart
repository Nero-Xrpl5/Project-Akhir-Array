import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:project_array/controllers/motor_controller.dart';
import 'dart:io';
import '../models/motor_model.dart';
import '../controllers/motor_controller.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../widgets/rating_dialog.dart';
import 'dart:core' show kIsWeb, override, int, String, double;

class MotorDetailView extends StatefulWidget {
  final MotorModel motor;
  final MotorController controller;

  const MotorDetailView({
    super.key,
    required this.motor,
    required this.controller,
  });

  @override
  State<MotorDetailView> createState() => _MotorDetailViewState();
}

class _MotorDetailViewState extends State<MotorDetailView> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final motor = widget.motor;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 330,
            pinned: true,
            backgroundColor: Colors.black,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: motor.id,
                child: CarouselSlider.builder(
                  itemCount: motor.images.length,
                  itemBuilder: (context, index, realIndex) {
                    return Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(0),
                        child: _getImageWidget(motor.images[index]),
                      ),
                    );
                  },
                  options: CarouselOptions(
                    height: 330,
                    viewportFraction: 1,
                    autoPlay: true,
                    onPageChanged: (i, _) {
                      setState(() => index = i);
                    },
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    motor.name,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      height: 1.1,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white
                          : Colors.black,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Rp ${motor.price.toStringAsFixed(0)}",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: motor.isSold
                          ? Colors.grey
                          : motor.isKeep
                              ? Colors.orange
                              : Colors.red,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber.shade700, size: 28),
                      const SizedBox(width: 6),
                      Text(
                        motor.rating.toStringAsFixed(1),
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                      Text(
                        " (${motor.ratingCount} reviews)",
                        style: TextStyle(
                          fontSize: 14,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.white70
                              : Colors.black54,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  Text(
                    "Overview",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white
                          : Colors.black,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    motor.overview,
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white70
                          : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Text(
                    "Spesifikasi",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white
                          : Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      specBox("CC", "${motor.cc} cc"),
                      specBox("HP", "${motor.horsepower} hp"),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      specBox("Top Speed", "${motor.topSpeed} km/h"),
                      specBox("Torque", "${motor.torque} Nm"),
                    ],
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.star_rate),
                    label: const Text("Beri Rating"),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) => RatingDialog(
                          onSubmit: (r) {
                            widget.controller.addRating(motor, r);
                            setState(() {});
                          },
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade600,
                      minimumSize: const Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.phone),
                    label: const Text(
                      "Hubungi Penjual",
                      style: TextStyle(fontSize: 17),
                    ),
                    onPressed: () {},
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget specBox(String title, String value) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? Colors.black.withOpacity(0.8)
            : Colors.black.withOpacity(0.04),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : Colors.black,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 17,
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _getImageWidget(String img) {
    if (img.startsWith('http') || img.startsWith('data:image')) {
      return Image.network(
        img,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.grey[300],
            child: const Center(child: Icon(Icons.error)),
          );
        },
      );
    } else if (img.startsWith('assets/')) {
      return Image.asset(
        img,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.grey[300],
            child: const Center(child: Icon(Icons.error)),
          );
        },
      );
    } else {
      if (kIsWeb) {
        return Container(
          color: Colors.grey[300],
          child: const Center(child: Icon(Icons.image)),
        );
      } else {
        try {
          final bytes = File(img).readAsBytesSync();
          return Image.memory(
            bytes,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: Colors.grey[300],
                child: const Center(child: Icon(Icons.error)),
              );
            },
          );
        } catch (e) {
          return Container(
            color: Colors.grey[300],
            child: const Center(child: Icon(Icons.error)),
          );
        }
      }
    }
  }
}