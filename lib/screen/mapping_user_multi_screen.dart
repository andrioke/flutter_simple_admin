import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:intl/intl.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:simpel_admin/screen/dashboard.dart';
// import 'package:image_picker/image_picker.dart';

class MappingUserMultiScreen extends StatefulWidget{
  final dynamic dataValue;
  // final String message;

  MappingUserMultiScreen({required this.dataValue});

  // const TindakanPerbaikan({super.key});
  // const TindakanPerbaikan({Key? key, required this.dataValue}) : super(key: key);
  // String _username  = "";
  @override
   _MappingUserMultiScreenWidgetState createState() =>  _MappingUserMultiScreenWidgetState(); 
}

class _MappingUserMultiScreenWidgetState extends State<MappingUserMultiScreen>{
  
  final _formKey = GlobalKey<FormState>();
  final _namaBarangCtrl = TextEditingController();
  final _keluhanCtrl = TextEditingController();
  
  var  id_user;
  var  kode_ruang;
  String username  = "-";
  List _get = [];
  var response;
  


  @override
  void initState() {
     super.initState();
     _sesionLogin(); // Panggil fungsi load saat inisialisasi
     _getDataUser();
    //  _jamMulaiCtrl.text = '';
  }
  
   @override
  void dispose() {
    // _namaBarangCtrl.dispose();
    // _keluhanCtrl.dispose();
    super.dispose();
  }

  Future<void> _sesionLogin() async {
    WidgetsFlutterBinding.ensureInitialized();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      username = prefs.getString('nama_user') ?? 'Tidak ada data User';
      id_user = prefs.getString('id_user') ?? 'Tidak ada data User';
      kode_ruang = prefs.getString('kode_ruang') ?? 'Tidak ada data User';
    });
  }

Future _getDataUser() async {
  print(widget.dataValue.trim());
        try {
        response = await http.post(
                  Uri.parse("https://siimut.rsudprambanan.com/sim_pel/api/list_user_ipsrs.php"),
                  // headers: {'Content-Type': 'application/json'},
                   body: (jsonEncode({'kd_permintaan_perbaikan': widget.dataValue.trim()})
                   ),
         );

    
        // cek apakah respon berhasil
        if (response.statusCode == 200) {
    
            final data = jsonDecode(response.body);

            setState(() {
                // memasukan data yang di dapat dari internet ke variabel _get
                // _get = data['articles'];
                _get = data;
            });
          }
        } catch (e) {
          //tampilkan error di terminal
          print(e);
        }
      }


  Future<void> _submit_update(id_user) async {
      var response;
      final url = 'https://siimut.rsudprambanan.com/sim_pel/api/simpan_user1_permintaan_perbaikan.php';

      response = await http.post(
                  Uri.parse(url),
                  // headers: {'Content-Type': 'application/json'},
                   body: jsonEncode(
                    {
                      'id_user': id_user,
                      'kd_permintaan_perbaikan': widget.dataValue.trim()
                      }
                    ),
                   );


    var result;
     result = await json.decode(response.body);
     _getDataUser();
     setState(() {_getDataUser;});

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
               backgroundColor: Colors.white,
                title: Center(
                    child: Text(
                        "TUGAS KE USER",
                        style: TextStyle(
                            color: Colors.black38
                        ),
                    ),
                ),
            ),
      body: ListView.builder(
                  itemCount: _get.length,
                  // itemCount: 2,
                  itemBuilder: (context, index){
    
                    //padding digunakan untuk memberikan jarak bagian atas listtile agar tidak terlalu mepet
                    //menggunakan edgeInsets.only untuk membuat jarak hanya pada bagian atas saja
                    return Card(
                      child: Padding(
                      padding: const EdgeInsets.only(
                        top: 20, 
                      ),
        
                      //listtile adalah widget yang disediakan flutter berisi 3 properti yang kita pakai
                      //properti: leading, title, dan subtitle. di dalam setiap properti kalian bebas melakukan customisasi
                      child: ListTile(
                        tileColor: _get[index]['user_teknis']==null ? Colors.blue[100] : Colors.white,

                        title: Text(
                       _get[index]['id_user'] ?? "No Item", 
                      maxLines: 1, 
                      overflow: TextOverflow.ellipsis, 
                    ),
                    subtitle: Text(
                      
                      _get[index]['nama_user'] ?? "No Keluhan", 
                      maxLines: 2, 
                      overflow: TextOverflow.ellipsis,
                    ),
                        onTap: () {
                          // null,
                          // Fungsi saat ListTile diklik
                            // data.removeAt(index);
                            // Call setState to update the UI
                            // _submit_update(_get[index]['kd_permintaan_perbaikan']);
                            // setState(() {print("load");});
                          // print("Item diklik!");
                          _submit_update(_get[index]['id_user']);
                          // Navigator.push(
                          //   context,
                            // MaterialPageRoute(builder: (context) => DetailPage(itemData: "Data")),
                            // Navigator.push(
                            //     context,
                            //     MaterialPageRoute(
                            //       builder: (context) =>  MappingUserMultiScreen(
                            //         dataValue: "${_get[index]['kd_permintaan_perbaikan']}", // Mengirim data di sini
                            //       ),
                            //     ),
                            //   );
                          // );
                        },
                      ),
                    )
                    );
                  },

                ),
    );
  }
}