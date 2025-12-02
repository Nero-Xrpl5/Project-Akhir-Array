import 'package:flutter/material.dart';
import '../models/news_model.dart';

class NewsController extends ChangeNotifier {
  List<NewsModel> news = [
    NewsModel(
      id: 1,
      title: "Ducati Panigale V4 2025 Resmi Rilis!",
      subtitle: "Upgrade besar pada aerodinamika & power.",
      content:
          "Ducati Panigale V4 2025 hadir dengan peningkatan signifikan pada sektor aerodinamika, tenaga mesin, dan sistem elektronik. Motor ini memberikan performa balap di jalan raya.",
      image: "assets/images/motornews.jpg",
    ),
    NewsModel(
      id: 2,
      title: "BMW S1000RR Terbaru Siap Masuk Indonesia",
      subtitle: "Recall masalah lama sudah diperbaiki.",
      content:
          "BMW S1000RR terbaru membawa teknologi aerowing baru, quickshifter lebih halus, dan pengereman Brembo Stylema sebagai standar. Motor ini diprediksi akan menjadi favorit superbike tahun ini.",
      image: "assets/images/motornews2.jpg",
    ),
  ];

  void refresh() {
    notifyListeners();
  }
}
