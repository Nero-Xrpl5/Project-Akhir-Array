import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../controllers/motor_controller.dart';
import '../models/motor_model.dart';
import 'motor_detail_view.dart';
import 'motor_form_view.dart';
import '../widgets/confirm_dialog.dart';
import 'package:provider/provider.dart';
import '../controllers/theme_controller.dart';
import 'dart:io';
import 'dart:core' show kIsWeb, bool, String, List, int, Duration, override;
import 'package:carousel_slider/carousel_slider.dart';

class MotorView extends StatefulWidget {
  const MotorView({super.key, required MotorController controller});

  @override
  State<MotorView> createState() => _MotorViewState();
}

class _MotorViewState extends State<MotorView> {
  final MotorController controller = MotorController();

  String keyword = "";
  List<MotorModel> result = [];
  String selectedFilter = "All";

  @override
  void initState() {
    super.initState();
    result = controller.motors;
  }

  void search(String text) {
    setState(() {
      keyword = text;
      result = _filterMotors();
    });
  }

  List<MotorModel> _filterMotors() {
    List<MotorModel> list = controller.motors;

    if (keyword.isNotEmpty) {
      list = list
          .where((m) => m.name.toLowerCase().contains(keyword.toLowerCase()))
          .toList();
    }

    switch (selectedFilter) {
      case "All":
        break;
      case "Available":
        list = list.where((m) => !m.isSold && !m.isKeep).toList();
        break;
      case "Sold":
        list = list.where((m) => m.isSold).toList();
        break;
      case "Keep":
        list = list.where((m) => m.isKeep).toList();
        break;
      case "BMW":
      case "Ducati":
      case "Kawasaki":
      case "Yamaha":
        list = list
            .where((m) => m.name.toLowerCase().contains(selectedFilter.toLowerCase()))
            .toList();
        break;
    }

    return list;
  }

  void deleteMotor(int id) {
    controller.motors.removeWhere((m) => m.id == id);
    setState(() {
      result = _filterMotors();
    });
  }

  void toggleSold(int id) {
    final motor = controller.motors.firstWhere((m) => m.id == id);
    motor.isSold = !motor.isSold;
    motor.isKeep = false;
    setState(() {
      result = _filterMotors();
    });
  }

  void toggleKeep(int id) {
    final motor = controller.motors.firstWhere((m) => m.id == id);
    motor.isKeep = !motor.isKeep;
    if (motor.isKeep) motor.isSold = false;
    setState(() {
      result = _filterMotors();
    });
  }

  void refresh() => setState(() {
    result = _filterMotors();
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.dark
          ? Colors.grey.shade900
          : Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: Colors.red.shade700,
        title: const Text("Showroom Motor"),
        actions: [
          IconButton(
            icon: Icon(
              Provider.of<ThemeController>(context).isDark
                  ? Icons.light_mode
                  : Icons.dark_mode,
              color: Colors.white,
            ),
            onPressed: () {
              Provider.of<ThemeController>(context, listen: false).toggleTheme();
            },
          ),
          IconButton(
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => MotorFormView(controller: controller)),
              );
              refresh();
            },
            icon: const Icon(Icons.add, color: Colors.white),
          ),
        ],
      ),

      body: Column(
        children: [
          // CAROUSEL IKLAN
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: CarouselSlider.builder(
              itemCount: 2,
              itemBuilder: (context, index, realIndex) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.red.shade700,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            index == 0 ? Icons.motorcycle : Icons.shopping_cart,
                            size: 60,
                            color: Colors.white,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            index == 0
                                ? "Diskon Spesial Bulan Ini!"
                                : "Gratis Ongkir untuk Pembelian Pertama",
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            index == 0
                                ? "Dapatkan diskon hingga 50% untuk semua motor Ducati!"
                                : "Beli motor pertama kamu dan dapatkan gratis ongkir ke seluruh Indonesia!",
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
              options: CarouselOptions(
                height: 200,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 5),
                autoPlayAnimationDuration: const Duration(milliseconds: 1200),
                autoPlayCurve: Curves.easeInOutCubic,
                enlargeCenterPage: true,
                viewportFraction: 0.95,
                scrollPhysics: const BouncingScrollPhysics(),
                onPageChanged: (index, reason) {},
              ),
            ),
          ),

          // SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: search,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: "Cari motor...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Theme.of(context).brightness == Brightness.dark
                    ? Colors.grey.shade800
                    : Colors.white,
              ),
            ),
          ),

          // FILTER TOMBOL KECIL
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilterButton(
                  label: "All",
                  isSelected: selectedFilter == "All",
                  onTap: () {
                    setState(() {
                      selectedFilter = "All";
                      result = _filterMotors();
                    });
                  },
                ),
                FilterButton(
                  label: "Available",
                  isSelected: selectedFilter == "Available",
                  onTap: () {
                    setState(() {
                      selectedFilter = "Available";
                      result = _filterMotors();
                    });
                  },
                ),
                FilterButton(
                  label: "Keep",
                  isSelected: selectedFilter == "Keep",
                  onTap: () {
                    setState(() {
                      selectedFilter = "Keep";
                      result = _filterMotors();
                    });
                  },
                ),
                FilterButton(
                  label: "Sold",
                  isSelected: selectedFilter == "Sold",
                  onTap: () {
                    setState(() {
                      selectedFilter = "Sold";
                      result = _filterMotors();
                    });
                  },
                ),
                FilterButton(
                  label: "BMW",
                  isSelected: selectedFilter == "BMW",
                  onTap: () {
                    setState(() {
                      selectedFilter = "BMW";
                      result = _filterMotors();
                    });
                  },
                ),
                FilterButton(
                  label: "Ducati",
                  isSelected: selectedFilter == "Ducati",
                  onTap: () {
                    setState(() {
                      selectedFilter = "Ducati";
                      result = _filterMotors();
                    });
                  },
                ),
                FilterButton(
                  label: "Kawasaki",
                  isSelected: selectedFilter == "Kawasaki",
                  onTap: () {
                    setState(() {
                      selectedFilter = "Kawasaki";
                      result = _filterMotors();
                    });
                  },
                ),
                FilterButton(
                  label: "Yamaha",
                  isSelected: selectedFilter == "Yamaha",
                  onTap: () {
                    setState(() {
                      selectedFilter = "Yamaha";
                      result = _filterMotors();
                    });
                  },
                ),
              ],
            ),
          ),

          // GRID MOTOR
          Expanded(
            child: AnimationLimiter(
              child: GridView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: result.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.8,
                ),
                itemBuilder: (context, index) {
                  final motor = result[index];
                  return AnimationConfiguration.staggeredGrid(
                    position: index,
                    columnCount: 2,
                    duration: const Duration(milliseconds: 450),
                    child: ScaleAnimation(
                      curve: Curves.easeOut,
                      child: FadeInAnimation(
                        child: motorCard(context, motor),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget motorCard(BuildContext context, MotorModel motor) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                MotorDetailView(motor: motor, controller: controller),
          ),
        ).then((_) => refresh());
      },
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.grey.shade800
              : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 10,
              offset: const Offset(0, 3),
            )
          ],
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // GAMBAR MOTOR
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: _getImageWidget(motor.images[0]),
                  ),
                ),
                // INFO
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        motor.name,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.white
                              : Colors.black,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "Rp ${motor.price.toStringAsFixed(0)}",
                        style: TextStyle(
                          fontSize: 14,
                          color: motor.isSold
                              ? Colors.grey
                              : motor.isKeep
                                  ? Colors.orange
                                  : Colors.red.shade700,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        motor.overview.substring(0, motor.overview.length > 30 ? 30 : motor.overview.length) + "...",
                        style: TextStyle(
                          fontSize: 12.5,
                          height: 1.35,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.white70
                              : Colors.black87,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                // BUTTON LIHAT DETAIL
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              MotorDetailView(motor: motor, controller: controller),
                        ),
                      ).then((_) => refresh());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade700,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                    child: const Text(
                      "Lihat Detail",
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ),
              ],
            ),
            // MARKER SOLD
            if (motor.isSold)
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "SOLD",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            // MARKER KEEP
            if (motor.isKeep)
              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "KEEP",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            // MENU
            Positioned(
              right: 6,
              top: 6,
              child: PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert, color: Colors.white),
                onSelected: (v) async {
                  if (v == "edit") {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            MotorFormView(controller: controller, motor: motor),
                      ),
                    );
                    refresh();
                  } else if (v == "delete") {
                    final confirm = await showDialog<bool>(
                      context: context,
                      builder: (_) => ConfirmDialog(
                        title: "Hapus Motor",
                        content: "Hapus ${motor.name}?",
                      ),
                    );
                    if (confirm == true) {
                      deleteMotor(motor.id);
                    }
                  } else if (v == "sold") {
                    toggleSold(motor.id);
                  } else if (v == "keep") {
                    toggleKeep(motor.id);
                  }
                },
                itemBuilder: (context) => [
                  PopupMenuItem(value: "edit", child: Text("Edit")),
                  PopupMenuItem(value: "delete", child: Text("Delete")),
                  PopupMenuItem(
                    value: "sold",
                    child: Text(motor.isSold ? "Batal Sold" : "Mark as Sold"),
                  ),
                  PopupMenuItem(
                    value: "keep",
                    child: Text(motor.isKeep ? "Batal Keep" : "Mark as Keep"),
                  ),
                ],
              ),
            )
          ],
        ),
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

// Widget tombol filter kecil
class FilterButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const FilterButton({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.red.shade700
              : Theme.of(context).brightness == Brightness.dark
                  ? Colors.grey.shade700
                  : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}