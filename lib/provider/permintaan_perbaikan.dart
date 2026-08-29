import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';

class PermintaanPerbaikanInf  {
  
  String id_user;
  String kode_ruang;
  String nama_perbaikan;
  String keterangan_perbaikan = '';
  PermintaanPerbaikanInf({required this.id_user ,required this.kode_ruang ,required this.nama_perbaikan ,required this.keterangan_perbaikan});

}
class PermintaanPerbaikan with ChangeNotifier{

  Future<bool> storePermintaanPerbaikan(String id_user, String kode_ruang, String nama_perbaikan, String keterangan_perbaikan) async {
    // final String _apiBaseUrlSimpan = "https://siimut.rsudprambanan.com/sim_pel/api/login.php?"; // Use your server IP
    var response;
    final url = 'https://siimut.rsudprambanan.com/sim_pel/api/simpan_permintaan_perbaikan.php';
     response = await http.post(
                  Uri.parse(url),
                  // headers: {'Content-Type': 'application/json'},
                   body: jsonEncode(
                    {
                      'id_user': id_user,
                      'kode_ruang': kode_ruang,
                      'nama_perbaikan': nama_perbaikan,
                      'keterangan_perbaikan' : keterangan_perbaikan
                      }
                    ),
                   );

    
    //KIRIM REQUEST KE SERVER DENGAN MENGIRIMKAN DATA YANG AKAN DITAMBAHKAN PADA BODY
    // final response = await http.post(url, body: {
    //   'id_user': id_user,
    //   'kode_ruang': kode_ruang,
    //   'nama_perbaikan': nama_perbaikan,
    //   'keterangan_perbaikan' : keterangan_perbaikan
    // });

    //DECODE RESPONSE YANG DITERIMA
    final result = json.decode(response.body);
    //LAKUKAN PENGECEKAN, JIKA STATUS CODENYA 200 DAN STATUS SUCCESS
    if (response.statusCode == 200 && result['status'] == 'success') {
      notifyListeners(); //MAKA INFORMASIKAN PADA LISTENERS BAHWA ADA DATA BARU
      return true;
    }
    return false;
  }




}