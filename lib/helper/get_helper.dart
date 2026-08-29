import 'package:http/http.dart' as http;
import 'dart:convert';

class GetHelper{
    static Future getListPermintaanPerbaikanOPen( ) async {
      final String _apiBaseUrl = "https://siimut.rsudprambanan.com/sim_pel/api/list_permintaan_perbaikan_open.php"; // Use your server IP
      var response;
      try {
              response = await http.post(
                  Uri.parse(_apiBaseUrl),
                  // headers: {'Content-Type': 'application/json'},
                   body: (jsonEncode({'id_user': 'id'})
                   ),
                   );



                if (response.statusCode == 200) { 
                     var userData = await json.decode(response.body);
                     //print("cek "+ userData);
                    //  print(userData);
                     return userData;
                     }
               } catch (e) {
                   print(e);
               }
    }
}