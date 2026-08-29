import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';


class MstUserInf  {
  // final String id_user;
  // final String nama_user;
  // final String password;
  // final String kode_ruang;

  String id_user;
  String nama_user;
  String password;
  String kode_ruang = '';
  MstUserInf({required this.id_user ,required this.nama_user ,required this.password ,required this.kode_ruang});

}
class MstUser with ChangeNotifier{
  late MstUserInf _inf;
  final String _apiBaseUrl = "https://siimut.rsudprambanan.com/sim_pel/api/login.php?"; // Use your server IP


  MstUserInf getMstUserInf(){
         return _inf;
  }

  void setMstUserInf(MstUserInf inf){
    _inf=inf;
    print(_inf);
    notifyListeners();
  }

  setInf(dynamic datauser){  
       MstUserInf mstUserInf = MstUserInf(
          id_user: datauser[0]['id_user'],
          nama_user: datauser[0]['nama_user'],
          password: datauser[0]['password'],          
          kode_ruang: datauser[0]['kode_ruang']);
          setMstUserInf(mstUserInf);
  }

  Future<bool> loginMstUserAndGetInf(String idUser,String password) async{
         var response;
         var datauser;
         var hasil;
        //  var responseData;
         notifyListeners();
        hasil = false;         
         try{
             response = await http.post(
                  Uri.parse(_apiBaseUrl),
                  // headers: {'Content-Type': 'application/json'},
                   body: jsonEncode({'id_user': idUser.trim(), 'password': password.trim()}),
                   );

              if (response.statusCode == 200) {
                  // print('status 200');
              // Decode JSON respon
                  //List<dynamic> jsonList = jsonDecode(response.body);
                  datauser = await json.decode(response.body);

                  var status = datauser['status'];
                  var id_user = datauser['user']['id_user'];
                  var nama_user = datauser['user']['nama_user'];
                  var kode_ruang = datauser['user']['kode_ruang'];
                  
                  
                  // Map<String, dynamic> decodedJson = jsonDecode(datauser);
                  // 2. Ubah Map menjadi Object Model
                  // User user = User.fromJson(decodedJson);
                  // print('Nama: ${user.name}');
                  // print('Kota: ${user.address.city}');


                  if (status == 'success'){
                    hasil = true;
                    final prefs = await SharedPreferences.getInstance();
                    await prefs.setString('id_user', id_user);
                    await prefs.setString('nama_user', nama_user);
                    await prefs.setString('kode_ruang', kode_ruang);
                      // await prefs.setInt('counter', 10);
                      // await prefs.setBool('isLoggedIn', true);
                    notifyListeners();
                  // } else if (status == 'error'){
                  } else {
                    hasil = false;
                  }

              } else {
                print('status tidak 200');
                hasil = false;  
              }
              // print(responseData['status']);
            //  if(response.status == 200){ //true jika data ada
            // if(responseData['status'] == 'success'){ //true jika data ada
            //      //datauser = await json.decode(response.body);
            //      setInf(datauser);
            //       notifyListeners();

            //      return true;
            //   }
            //  print(datauser);
             }catch(e){
                 print(e); // else print the error then return false      
              }
         return hasil;
        }
  

}
