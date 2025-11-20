import 'package:aplikasiku_dewe/Controllers/Mobil_Controller.dart';
import 'package:aplikasiku_dewe/Models/Mobil_Model.dart';
import 'package:aplikasiku_dewe/Widgets/Modal_Mobil.dart';
import 'package:aplikasiku_dewe/Widgets/Navbar.dart';
import 'package:flutter/material.dart';

class MobilView extends StatefulWidget {
  const MobilView({super.key});

  @override
  State<MobilView> createState() => _MobilViewState();
}

class _MobilViewState extends State<MobilView> {
  var formKey = GlobalKey<FormState>();
  MobilController mobil = MobilController();
  TextEditingController merk = TextEditingController();
  TextEditingController nama = TextEditingController();
  TextEditingController voteAvarage = TextEditingController();
  TextEditingController deskripsi = TextEditingController();
  TextEditingController gambar = TextEditingController();
  List buttonChoice = ["Create", "Read", "Update", "Delete"];
  List? mobils;
  int? mobilid;
  MobilController mobilController = MobilController();
  List? mobilList;

  getMobil() {
    setState(() {
      mobilList = mobilController.mobils;
    });
    print(mobilList![0].merk);
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getMobil();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mobil View"),
        actions: [
          IconButton(
            onPressed: () {
              getMobil(dynamic title) {
                setState(() {
                  mobilList = mobilController.mobils;
                });
                title.text = '';
                gambar.text = '';
                nama.text = '';
                deskripsi.text = '';
                voteAvarage.text = '';
                ModalMobil().showFullModal(context, addItem(null, formKey));
              }
            }, icon: Icon(Icons.add),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: mobilList!.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: Image(image: AssetImage(mobilList![index].gambar)),
              title: Text(mobilList![index].nama),
              trailing: PopupMenuButton(
                itemBuilder: (BuildContext context) {
                  return buttonChoice.map((r) {
                    return PopupMenuItem(
                      value: r,
                      child: Text(r),
                      onTap: () {
                        if (r == "Update") {
                          ModalMobil().showFullModal(
                            context,
                            addItem(mobilList![index].mobil_id, formKey),
                          );
                        } else if (r == "Delete") {
                          mobilController.deleteMobil(
                            mobilList![index].mobil_id,
                          );
                          getMobil();
                        } else if (r == "Read") {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                title: Text(mobilList![index].nama),
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Image(
                                      image: AssetImage(
                                        mobilList![index].gambar,
                                      ),
                                    ),
                                    Text("Merk: " + mobilList![index].merk),
                                    Text(
                                      "Deskripsi: " +
                                          mobilList![index].deskripsi,
                                    ),
                                    Text(
                                      "Vote Avarage: " +
                                          mobilList![index].voteAvarage
                                              .toString(),
                                    ),
                                  ],
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: Text("Close"),
                                  ),
                                ],
                              );
                            },
                          );
                        } else if (r == "Create") {
                          ModalMobil().showFullModal(
                            context,
                            addItem(null, formKey),
                          );
                        }
                      },
                    );
                  }).toList();
                },
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: MyNavbar(1),
    );
  }
}

Widget addItem(int? mobilid, GlobalKey<FormState> formKey) {
  var merk = TextEditingController();
  var nama = TextEditingController();
  var voteAvarage = TextEditingController();
  var deskripsi = TextEditingController();
  var gambar = TextEditingController();

  return Container(
    child: Form(
      key: formKey,
      child: Column(
        children: [
          Text("Form Mobil"),
          TextFormField(
            controller: merk,
            decoration: InputDecoration(labelText: "Merk"),
            validator: (value) {
              if (value!.isEmpty) {
                return "Merk tidak boleh kosong";
              }
              return null;
            },
          ),
          TextFormField(
            controller: nama,
            decoration: InputDecoration(labelText: "Nama"),
            validator: (value) {
              if (value!.isEmpty) {
                return "Nama tidak boleh kosong";
              }
              return null;
            },
          ),
          TextFormField(
            controller: voteAvarage,
            decoration: InputDecoration(labelText: "Vote Avarage"),
            validator: (value) {
              if (value!.isEmpty) {
                return "Vote Avarage tidak boleh kosong";
              }
              return null;
            },
          ),
          TextFormField(
            controller: deskripsi,
            decoration: InputDecoration(labelText: "Deskripsi"),
            validator: (value) {
              if (value!.isEmpty) {
                return "Deskripsi tidak boleh kosong";
              }
              return null;
            },
          ),
          TextFormField(
            controller: gambar,
            decoration: InputDecoration(labelText: "Gambar"),
            validator: (value) {
              if (value!.isEmpty) {
                return "Gambar tidak boleh kosong";
              }
              return null;
            },
          ),
          TextFormField(
            controller: voteAvarage,
            decoration: InputDecoration(label: Text("VoteAvarage")),
            validator: (value) {
              if (value!.isEmpty) {
                return 'harus diisi';
              } else {
                return null;
              }
            },
          ),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                var index;
                var mobilController = MobilController();
                if (index != null) {
                  var mobil;
                  mobil![index].id = mobilid;
                  mobil![index].merk = merk.text;
                  mobil![index].nama = nama.text;
                  mobil![index].gambar = gambar.text;
                  mobil![index].voteAvarage = double.parse(voteAvarage.text);
                  mobil![index].deskripsi = deskripsi.text;
                  getMobil();
                  Navigator.pop;
                }
              } else {
                var mobil;
                int _id_mobil = mobil!.length + 1;
                mobil!.add(
                  MobilModel(
                    id: _id_mobil,
                    merk: merk.text,
                    nama: nama.text,
                    gambar: gambar.text,
                    voteAvarage: double.parse(voteAvarage.text),
                    deskripsi: deskripsi.text,
                  ),
                );
              }
            },
            child: Text("Submit"),
          ),
        ],
      ),
    ),
  );
}

void getMobil() {
  // Fetch mobil data from API or database
}
