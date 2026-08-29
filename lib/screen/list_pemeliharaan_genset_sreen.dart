import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:simpel_admin/helper/get_helper.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:simpel_admin/screen/tindakan_perbaikan_genset_screen.dart';

// import 'package:provider/provider.dart';
// import 'dart:convert';

// import 'package:http/http.dart' as http;

class ListPemeliharaanGenset extends StatefulWidget{
  const ListPemeliharaanGenset({super.key});
  // String _username  = "";
  @override
   _ListPemeliharaanGensetWidgetState createState() =>  _ListPemeliharaanGensetWidgetState();
  
}

class _ListPemeliharaanGensetWidgetState extends State<ListPemeliharaanGenset>{
  var username;
  var  id_user;
  var  kode_ruang;
      List _get = [];
      var response;
    // var kd_permintaan_perbaikan='';
     

  
   @override
  void initState() {
     super.initState();
     _sesionLogin(); // Panggil fungsi load saat inisialisasi
    

    //  _getData();
  }




    Future _getData() async {
        try {
        response = await http.post(
                  // Uri.parse("https://siimut.rsudprambanan.com/sim_pel/api/list_permintaan_perbaikan_user1.php"),
                  Uri.parse("https://siimut.rsudprambanan.com/sim_pel/api/list_permintaan_perbaikan_genset.php"),
                  // headers: {'Content-Type': 'application/json'},
                   body: (jsonEncode({'id_user': id_user})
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

  Future<void> _sesionLogin() async {
    WidgetsFlutterBinding.ensureInitialized();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      // _username = prefs.getString('username') ?? 'Tidak ada data';
       username = prefs.getString('nama_user') ?? 'Tidak ada data User';
        id_user = prefs.getString('id_user') ?? 'Tidak ada data User';
        kode_ruang = prefs.getString('kode_ruang') ?? 'Tidak ada data User';

      _getData();

    });
  }


// Future<void> _submit(String kd_permintaan_perbaikan) async {
//    _getData();
//   }

Future<void> _submit_update(kd_permintaan_perbaikan) async {
      var response;
      final url = 'https://siimut.rsudprambanan.com/sim_pel/api/simpan_user1_permintaan_perbaikan.php';
      response = await http.post(
                  Uri.parse(url),
                  // headers: {'Content-Type': 'application/json'},
                   body: jsonEncode(
                    {
                      'id_user': id_user,
                      'kd_permintaan_perbaikan': kd_permintaan_perbaikan
                      }
                    ),
                   );


    var result;
     result = await json.decode(response.body);
     _getData();
     setState(() {print("load");});

  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    
        //menghilangkan debug label
        debugShowCheckedModeBanner: false,
        home: Scaffold(
    
            //membuat appbar dengan background putih dan membuat tulisan di tengah
            appBar: AppBar(
                backgroundColor: Colors.white,
                title: Center(
                    child: Text(
                        "LIST PERMINTAAN PERBAIKAN",
                        style: TextStyle(
                            color: Colors.black38
                        ),
                    ),
                ),
            ),
            body: ListView.builder(
              // itemcount adalah total panjang data yang ingin ditampilkan
              // itemCount: 20,
              itemCount: _get.length,
    
              // itembuilder adalah bentuk widget yang akan ditampilkan, wajib menggunakan 2 parameter.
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
                    // leading: Image.network(
                    //   // "https://cdn.pixabay.com/photo/2018/02/24/23/05/architecture-3179435_960_720.jpg", 
                    //   "https://siimut.rsudprambanan.com/sim_pel/assets/image/${_get[index]['nama_file']}", 
                    // ),
                    title: Text(
                       _get[index]['nama_barang_lokasi'] ?? "No Item", 
                      maxLines: 1, 
                      overflow: TextOverflow.ellipsis, 
                    ),
                    subtitle: Text(
                      _get[index]['keluhan'] ?? "No Keluhan", 
                      maxLines: 2, 
                      overflow: TextOverflow.ellipsis,
                    ),
                     onTap: () {
                      // Fungsi saat ListTile diklik
                        // data.removeAt(index);
                        // Call setState to update the UI
                        // _submit_update(_get[index]['kd_permintaan_perbaikan']);
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>  TindakanPerbaikanGenset(
                                dataValue: "${_get[index]['kd_permintaan_perbaikan']}", // Mengirim data di sini
                              ),
                            ),
                          );
                        // setState(() {print("load");});
                      // print("Item diklik!");
                      // _submit(_get[index]['kd_permintaan_perbaikan']);
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(builder: (context) => DetailPage(itemData: "Data")),
                      // );
                    },
                  ),
                )
                );
              }, 
            )
          ),
        );
  }

}