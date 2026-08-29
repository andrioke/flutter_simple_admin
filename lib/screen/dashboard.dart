import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:simpel_admin/widget/menu_item.dart';
import 'package:simpel_admin/screen/permintaan_perbaikan_screen.dart';
import 'package:simpel_admin/screen/mapping_user1_sreen.dart';
import 'package:simpel_admin/screen/list_perbaikan_belum_selesai_sreen.dart';
import 'package:simpel_admin/screen/list_mapping_user_multi_screen.dart';
// import 'package:simpel_admin/screen/pemeliharaan_p1010.dart';
import 'package:simpel_admin/screen/list_pemeliharaan_genset_sreen.dart';
import 'package:simpel_admin/screen/list_pemeliharaan_sreen.dart';



class Dashboard extends StatefulWidget{
  const Dashboard({super.key});
  // String _username  = "";
  @override
   _DashboardWidgetState createState() =>  _DashboardWidgetState();
  
}

// class _PermintaanPerbaikanWidgetState extends State<PermintaanPerbaikan>{
class _DashboardWidgetState extends State<Dashboard> {
  // const Dashboard({super.key});
  var id_user;
  var kode_ruang;
  var akses_level;

  @override
  void dispose() {
    super.dispose();
  }

  
  String username  = "-";
  // SesionLogin();

   @override
  void initState() {
    super.initState();
    _sesionLogin(); // Panggil fungsi load saat inisialisasi
  }


  Future<void> _sesionLogin() async {
    WidgetsFlutterBinding.ensureInitialized();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      // _username = prefs.getString('username') ?? 'Tidak ada data';
      username = prefs.getString('nama_user') ?? 'Tidak ada data User';
      id_user = prefs.getString('id_user') ?? 'Tidak ada data User';
      kode_ruang = prefs.getString('kode_ruang') ?? 'Tidak ada data User';


    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold (
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: const BorderRadius.only(
                      bottomRight: Radius.circular(50),
                    ),
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 50),
                      ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 30),
                        title: Text('Hello $username !', style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: Colors.white
                        )),
                        subtitle: Text('Good Morning', style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.white54
                        )),
                        trailing: const CircleAvatar(
                          radius: 30,
                          backgroundImage: AssetImage('lib/images/avatar.jpg'),
                        ),
                      ),
                      const SizedBox(height: 30),                      
                    ],
                  ),
              ), 
              Container(
                // decoration: BoxDecoration(
                //     color: Theme.of(context).primaryColorLight,
                //     // borderRadius: const BorderRadius.only(
                //     //   bottomRight: Radius.circular(50),
                //     // ),
                //   ),
                child: GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 3,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 3,
                  childAspectRatio: 0.75,
                  children: [
                    Builder(
                      builder: (context) {
                        return MenuItem(
                          iconPath: 'lib/icons/request.png',
                          title: 'Permintaan Perbaikan',
                          onTap: () {
                            Navigator.push(
                            context,
                              MaterialPageRoute(builder:(_) => const PermintaanPerbaikan()),
                                      
                                    );
                          },
                        );
                      },
                    ),
                    Builder(
                      builder: (context) {
                        return MenuItem(
                          iconPath: 'lib/icons/duty_to_self.png',
                          title: 'Shift Sore/Malam',
                          onTap: () {
                            final now = DateTime.now();
                            // Contoh: Aktif hanya antara jam 08:00 sampai 17:00
                            // if (now.hour <= 8 && now.hour > 17) {
                            //   setState(() {
                            //     // isButtonEnabled = true;
                            //     Navigator.push(
                            // context,
                            //   MaterialPageRoute(builder:(_) => const MappingUser1()),                                    
                            // );
                            //   });
                            // } else {
                            //   setState(() {
                            //     // isButtonEnabled = false;
                            //   });
                            // }                            
                            Navigator.push(
                            context,
                              MaterialPageRoute(builder:(_) => const MappingUser1()),                                    
                            );
                          },
                        );
                      },
                    ),
                    Builder(
                      builder: (context) {
                        return MenuItem(
                          iconPath: 'lib/icons/duty_atasan_to_staff.png',
                          title: 'Penugasan Tim IPSRS',
                          onTap: () {
                            Navigator.push(
                            context,
                              MaterialPageRoute(builder:(_) => const ListMappingUserMulti()),
                                      
                                    );
                          },
                        );
                      },
                    ),
                    Builder(
                      builder: (context) {
                        return MenuItem(
                          iconPath: 'lib/icons/list_kerjaan.png',
                          title: 'Daftar Perbaikan',
                          onTap: () {


                            Navigator.push(
                            context,
                              MaterialPageRoute(builder:(_) => const ListPerbaikanBelumSelesai()),
                                      
                            );
                          },
                        );
                      },
                    ),
                    Builder(
                      builder: (context) {
                        return MenuItem(
                          iconPath: 'lib/icons/selayang.png',
                          title: 'List Service',
                          onTap: () {
                            Navigator.push(
                            context,
                              MaterialPageRoute(builder:(_) => const ListPemeliharaan()),
                                      
                            );
                          },
                        );
                      },
                    ),
                    Builder(
                      builder: (context) {
                        return MenuItem(
                          iconPath: 'lib/icons/genset.png',
                          title: 'Genset',
                          onTap: () {
                            Navigator.push(
                            context,
                              MaterialPageRoute(builder:(_) => const ListPemeliharaanGenset()),
                                      
                            );
                          },
                        );
                      },
                    ),
                  ],

                ),
                
              ),
                      
              
            ],

          ),

        ),
      ),
      );
  }
  
}