class MotorModel {
  int id;
  String name;
  double price;
  String overview;
  List<String> images;
  double rating;
  int ratingCount;
  int cc;
  int horsepower;
  int topSpeed;
  int torque;
  bool isSold;
  bool isKeep;

  MotorModel({
    required this.id,
    required this.name,
    required this.price,
    required this.overview,
    required this.images,
    required this.rating,
    required this.ratingCount,
    required this.cc,
    required this.horsepower,
    required this.topSpeed,
    required this.torque,
    this.isSold = false,
    this.isKeep = false,
  });
}