import '../Models/Mobil_Model.dart';

class MobilController {
  final List<MobilModel> _Mobils = [
    MobilModel(
      id: 1,
      merk: "BMW",
      nama: "BMW E46",
      voteAvarage: 4.5,
      gambar: "assets/images/BMW_e46.png",
      deskripsi: "Mobil sedan mewah dari BMW",
    ),
    MobilModel(
      id: 2,
      merk: "Mercedes-Benz",
      nama: "Mercedes-Benz 600",
      voteAvarage: 4.8,
      gambar: "assets/images/Mercedes-benz_600.png",
      deskripsi: "Mobil sedan mewah dari Mercedes-Benz",
    ),
    MobilModel(
      id: 3,
      merk: "Audi",
      nama: "Audi A8",
      voteAvarage: 4.6,
      gambar: "assets/images/Audi_A8.png",
      deskripsi: "Mobil sedan mewah dari Audi",
    ),
    MobilModel(
      id: 4,
      merk: "Volkswagen",
      nama: "Volkswagen Bee",
      voteAvarage: 4.9,
      gambar: "assets/images/white_volkswagen_bee.png",
      deskripsi: "Mobil ikonik dari Volkswagen",
    ),
    MobilModel(
      id: 5,
      merk: "Porsche",
      nama: "Porsche 911 Carrera",
      voteAvarage: 4.7,
      gambar: "assets/images/porsche_911_carrera.png",
      deskripsi: "Mobil sport legendaris dari Porsche",
    ),
  ];

  List<MobilModel> get mobils => _Mobils;

  get length => null;

  void deleteMobil(mobil_id) {}

  void removeWhere(bool Function(dynamic item) param0) {}
}
