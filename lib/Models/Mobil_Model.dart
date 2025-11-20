class MobilModel {
  int id;
  String merk;
  String nama;
  double? voteAvarage;
  String gambar;
  String deskripsi;
  MobilModel({
    required this.id,
    required this.merk,
    required this.nama,
    this.voteAvarage,
    required this.gambar,
    required this.deskripsi,
  });
}
