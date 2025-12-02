import 'package:flutter/foundation.dart';
import '../models/motor_model.dart';

void addRating(MotorModel motor, double value) {
  motor.rating =
      ((motor.rating * motor.ratingCount) + value) / (motor.ratingCount + 1);
  motor.ratingCount++;
}

class MotorController extends ChangeNotifier {
  List<MotorModel> motors = [];
  String search = "";
  String selectedBrand = "All";
  String sortBy = "None";

  List<String> brands = [
    "All",
    "BMW",
    "Ducati",
    "Kawasaki",
    "Yamaha",
  ];

  List<String> sortOptions = [
    "None",
    "Harga Termurah",
    "Harga Termahal",
    "HP Tertinggi",
    "CC Tertinggi",
    "Rating Tertinggi",
  ];

  // FILTER + SEARCH + SORT
  List<MotorModel> get filteredMotors {
    List<MotorModel> list = motors;

    // SEARCH
    if (search.isNotEmpty) {
      list = list
          .where((m) => m.name.toLowerCase().contains(search.toLowerCase()))
          .toList();
    }

    // FILTER BRAND
    if (selectedBrand != "All") {
      list = list
          .where((m) => m.name.toLowerCase().contains(selectedBrand.toLowerCase()))
          .toList();
    }

    // SORTING
    switch (sortBy) {
      case "Harga Termurah":
        list.sort((a, b) => a.price.compareTo(b.price));
        break;
      case "Harga Termahal":
        list.sort((a, b) => b.price.compareTo(a.price));
        break;
      case "HP Tertinggi":
        list.sort((a, b) => b.horsepower.compareTo(a.horsepower));
        break;
      case "CC Tertinggi":
        list.sort((a, b) => b.cc.compareTo(a.cc));
        break;
      case "Rating Tertinggi":
        list.sort((a, b) => b.rating.compareTo(a.rating));
        break;
    }

    return list;
  }

  void refresh() {
    notifyListeners();
  }

  void deleteMotor(int id) {
    motors.removeWhere((m) => m.id == id);
    notifyListeners();
  }

  void sortByPriceAsc() {
    motors.sort((a, b) => a.price.compareTo(b.price));
    notifyListeners();
  }

  void sortByName() {
    motors.sort((a, b) => a.name.compareTo(b.name));
    notifyListeners();
  }

  void addRating(MotorModel motor, double r) {}
}