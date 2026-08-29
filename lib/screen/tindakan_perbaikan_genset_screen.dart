import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:intl/intl.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:simpel_admin/screen/dashboard.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/services.dart';
// import 'package:image_picker/image_picker.dart';

class TindakanPerbaikanGenset extends StatefulWidget{
  final dynamic dataValue;
  // final String message;

  TindakanPerbaikanGenset({required this.dataValue});



  // const TindakanPerbaikan({super.key});
  // const TindakanPerbaikan({Key? key, required this.dataValue}) : super(key: key);
  // String _username  = "";
  @override
   _TindakanPerbaikanGensetWidgetState createState() =>  _TindakanPerbaikanGensetWidgetState(); 
}

class _TindakanPerbaikanGensetWidgetState extends State<TindakanPerbaikanGenset>{
  
  final _formKey = GlobalKey<FormState>();
  final _namaBarangCtrl = TextEditingController();
  final _keluhanCtrl = TextEditingController();
  final _merkTypeCtrl = TextEditingController();
  final _noSeriCtrl = TextEditingController();
  final _tindakanPerbaikanCtrl = TextEditingController();
  final _jamMulaiCtrl = TextEditingController();
  final _jamSelesaiCtrl = TextEditingController();

  final _kebersihan_ruangCtrl = TextEditingController();
  final _kebersihan_ruang_catatanCtrl = TextEditingController();
  final _kebocoran_oliCtrl = TextEditingController();
  final _kebocoran_oli_catatanCtrl = TextEditingController();
  final _kebocoran_solarCtrl = TextEditingController();
  final _kebocoran_solar_catatanCtrl = TextEditingController();
  final _kebocoran_coolantCtrl = TextEditingController();
  final _kebocoran_coolant_catatanCtrl = TextEditingController();
  final _kondisi_baut_murCtrl = TextEditingController();
  final _kondisi_baut_mur_catatanCtrl = TextEditingController();
  final _kondisi_mountingCtrl = TextEditingController();
  final _kondisi_mounting_catatanCtrl = TextEditingController();
  final _kondisi_knalpotCtrl = TextEditingController();
  final _kondisi_knalpot_catatanCtrl = TextEditingController();

  final _level_oliCtrl = TextEditingController();
  final _level_oli_statusCtrl = TextEditingController();
  final _level_coolantCtrl = TextEditingController();
  final _level_coolant_statusCtrl = TextEditingController();
  final _level_solarCtrl = TextEditingController();
  final _level_solar_statusCtrl = TextEditingController();
  final _tekanan_oliCtrl = TextEditingController();
  final _tekanan_oli_statusCtrl = TextEditingController();
  final _suhu_mesinCtrl = TextEditingController();
  final _suhu_mesin_statusCtrl = TextEditingController();
  final _rpmCtrl = TextEditingController();
  final _rpm_statusCtrl = TextEditingController();

  final _tegangan_bateraiCtrl = TextEditingController();
  final _tegangan_baterai_catatanCtrl = TextEditingController();
  final _terminal_bateraiCtrl = TextEditingController();
  final _terminal_baterai_catatanCtrl = TextEditingController();
  final _charger_bateraiCtrl = TextEditingController();
  final _charger_baterai_catatanCtrl = TextEditingController();
  final _alternatorCtrl = TextEditingController();
  final _alternator_catatanCtrl = TextEditingController();
  final _panel_kontrolCtrl = TextEditingController();
  final _panel_kontrol_catatanCtrl = TextEditingController();
  final _lampu_indikatorCtrl = TextEditingController();
  final _lampu_indikator_catatanCtrl = TextEditingController();
  final _emergency_stopCtrl = TextEditingController();
  final _emergency_stop_catatanCtrl = TextEditingController();


  final _auto_startCtrl = TextEditingController();
  final _auto_start_catatanCtrl = TextEditingController();
  final _auto_transfer_atsCtrl = TextEditingController();
  final _auto_transfer_ats_catatanCtrl = TextEditingController();
  final _auto_return_plnCtrl = TextEditingController();
  final _auto_return_pln_catatanCtrl = TextEditingController();
  final _manual_startCtrl = TextEditingController();
  final _manual_start_catatanCtrl = TextEditingController();
  final _alarm_panelCtrl = TextEditingController();
  final _alarm_panel_catatanCtrl = TextEditingController();


final _tegangan_r_sCtrl = TextEditingController();
final _tegangan_s_tCtrl = TextEditingController();
final _tegangan_t_rCtrl = TextEditingController();
final _arus_rCtrl = TextEditingController();
final _arus_sCtrl = TextEditingController();
final _arus_tCtrl = TextEditingController();
final _frekuensiCtrl = TextEditingController();
final _faktor_dayaCtrl = TextEditingController();
final _bebanCtrl = TextEditingController();
final _lama_running_testCtrl = TextEditingController();

final _bersihkan_unitCtrl = TextEditingController();
final _bersihkan_radiatorCtrl = TextEditingController();
final _bersihkan_filter_udaraCtrl = TextEditingController();
final _kencangkan_terminal_listrikCtrl = TextEditingController();
final _kencangkan_bautCtrl = TextEditingController();
final _tambah_oliCtrl = TextEditingController();
final _tambah_coolantCtrl = TextEditingController();
final _isi_solarCtrl = TextEditingController();
final _uji_atsCtrl = TextEditingController();
final _uji_amfCtrl = TextEditingController();
final _running_test_tanpa_bebanCtrl = TextEditingController();
final _running_test_berbebanCtrl = TextEditingController();


final _foto_sebelum_pmCtrl = TextEditingController();
final _foto_sesudah_pmCtrl = TextEditingController();
final _foto_temuanCtrl = TextEditingController();

final _jenis_temuanCtrl = TextEditingController();
final _deskripsi_temuanCtrl = TextEditingController();
final _tindak_lanjut_temuanCtrl = TextEditingController();
final _target_penyelesaianCtrl = TextEditingController();
final _kesimpulan_flagCtrl = TextEditingController();
final _rekomendasiCtrl = TextEditingController();









  String _base64Image = '';
  String _base64Image2 = '';
  String _base64ImageTemuan = '';
  final ImagePicker _picker = ImagePicker();
  File? _image;
  File? _image2;
  File? _imageTemuan;


  // final ImagePicker _picker = ImagePicker();
  // File? _image;
  
  var  id_user;
  var  kode_ruang;
  String username  = "-";
  var nama_barang;
  var keluhan;
  var nama_file;
  // File? _image;
  File? selectedImage;
  File? selectedImage2;
  File? selectedImageTemuan;
  

  
  // String _base64Image = '';

  final String kd_permintaan_perbaikan="-";
  List<String> list_status = ['Masih_Garansi','Belum_Selesai','Selesai'];
    String itemSatusKerjaan = 'Belum_Selesai';

    List<String> list_jenis_tindakan_belum_selesai = ['-','Butuh suku cadang','Butuh menghubungi penyedia jasa untuk cek service','Rusak Tidak dapat diperbaiki rekomendasi usul hapus'];
    String item_jenis_tindakan_belum_selesai = '-';

      String? _selectedValue1;



// String? kebersihan_ruang;
// var kebersihan_ruang;
var kebersihan_ruang;
var kebersihan_ruang_catatan;
var kebocoran_oli;
var kebocoran_oli_catatan;
var kebocoran_solar;
var kebocoran_solar_catatan;
var kebocoran_coolant;
var kebocoran_coolant_catatan;
var kondisi_baut_mur;
var kondisi_baut_mur_catatan;
var kondisi_mounting;
var kondisi_mounting_catatan;
var kondisi_knalpot;
var kondisi_knalpot_catatan;

var level_oli;
var level_oli_status;
var level_coolant;
var level_coolant_status;
var level_solar;
var level_solar_status;
var tekanan_oli;
var tekanan_oli_status;
var suhu_mesin;
var suhu_mesin_status;
var rpm;
var rpm_status;

var tegangan_baterai;
var tegangan_baterai_catatan;
var terminal_baterai;
var terminal_baterai_catatan;
var charger_baterai;
var charger_baterai_catatan;
var alternator;
var alternator_catatan;
var panel_kontrol;
var panel_kontrol_catatan;
var lampu_indikator;
var lampu_indikator_catatan;
var emergency_stop;
var emergency_stop_catatan;


var auto_start;
var auto_start_catatan;
var auto_transfer_ats;
var auto_transfer_ats_catatan;
var auto_return_pln;
var auto_return_pln_catatan;
var manual_start;
var manual_start_catatan;
var alarm_panel;
var alarm_panel_catatan;


var tegangan_r_s;
var tegangan_s_t;
var tegangan_t_r;
var arus_r;
var arus_s;
var arus_t;
var frekuensi;
var faktor_daya;
var beban;
var lama_running_test;

bool bersihkan_unit = false;
bool bersihkan_radiator = false;
bool bersihkan_filter_udara = false;
bool kencangkan_terminal_listrik = false;
bool kencangkan_baut = false;
bool tambah_oli = false;
bool tambah_coolant = false;
bool isi_solar = false;
bool uji_ats = false;
bool uji_amf = false;
bool running_test_tanpa_beban = false;
bool running_test_berbeban = false;


var foto_sebelum_pm;
var foto_sesudah_pm;
var foto_temuan;

var jenis_temuan;
var deskripsi_temuan;

var tindak_lanjut_temuan;
var target_penyelesaian;

var kesimpulan_flag;
var rekomendasi;








  List<String> list_BaikTidakTidakBerlaku = ['Baik', 'Tidak', 'Tidak_Berlaku'];
  List<String> list_OkNG = ['Ok', 'NG'];
  List<String> list_FungsiTidak = ['Berfungsi', 'Tidak_Berfungsi'];
  List<String> list_JenisTemuan = ['Tidak_ada', 'Minor','Mayor','Kritis'];
  List<String> list_TindakLanjut = ['Perbaikan_oleh_IPSRS', 'Tidak_perlu_tindak_lanjut','Penggantian_Spare_Part','Kalibrasi','Vendor','Monitoring'];
  List<String> list_Kesimpulan = [' Layak_Operasi', 'Layak_dengan_Catatan','Tidak_Layak_Operasi'];

    List<dynamic> dataComboTeknisi = [];
    String? selectedValue;
    bool loading = true;


    List<dynamic> dataComboSupervisor = [];
    String? selectedValueSupervisor;
    bool loadingSupervisor = true;


    // String valued = '';




  @override
  void initState() {
     super.initState();
     _sesionLogin(); // Panggil fungsi load saat inisialisasi
     _get_data_perbaikan();
     getDataComboTeknisi();
    //  _jamMulaiCtrl.text = '';
  }
  
   @override
  void dispose() {
    // _namaBarangCtrl.dispose();
    // _keluhanCtrl.dispose();
    super.dispose();
  }
  // File? selectedImage;

  Future<void> _sesionLogin() async {
    WidgetsFlutterBinding.ensureInitialized();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      username = prefs.getString('nama_user') ?? 'Tidak ada data User';
      id_user = prefs.getString('id_user') ?? 'Tidak ada data User';
      kode_ruang = prefs.getString('kode_ruang') ?? 'Tidak ada data User';
    });
  }


Future<void> getDataComboTeknisi() async {
    try {
      final response = await http.get(
        Uri.parse('https://siimut.rsudprambanan.com/sim_pel/api/mst_user_ipsrs.php'),
      );

      if (response.statusCode == 200) {
        setState(() {
          dataComboTeknisi = jsonDecode(response.body);
          dataComboSupervisor = jsonDecode(response.body);
          loading = false;
          loadingSupervisor = false;
        });
      }
    } catch (e) {
      setState(() {
        loading = false;
        loadingSupervisor = false;
      });

      debugPrint('Error: $e');
    }
  }
  
  Future<void> _get_data_perbaikan() async{
    
    var response;
    var dataPerbaikan;
  
        // hasil = false;         
    try{

      response = await http.post(
        Uri.parse("https://siimut.rsudprambanan.com/sim_pel/api/get_data_permintaan_perbaikan.php?"),
        // headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'kd_permintaan_perbaikan': widget.dataValue.trim()}),
                   );

              if (response.statusCode == 200) {
                  dataPerbaikan = await json.decode(response.body);

                  var status = dataPerbaikan['status'];

                  if (status == 'success'){
                      // status = dataPerbaikan['status'];
                      setState(() {
                        _namaBarangCtrl.text = dataPerbaikan['dataPerbaikan']['nama_barang'];
                        _keluhanCtrl.text =  dataPerbaikan['dataPerbaikan']['keluhan'];
                        nama_file = dataPerbaikan['dataPerbaikan']['nama_file'];
                        });
                      nama_barang = dataPerbaikan['dataPerbaikan']['nama_barang'];
                   keluhan = dataPerbaikan['dataPerbaikan']['keluhan'];
                   
                  } else {
                     nama_barang = "kosong";
                   keluhan = "kosong";
                  nama_file = "kosong";
                  }

              } else {
                print('status tidak 200');
                // hasil = false;  
              }
             }catch(e){
                 print(e); // else print the error then return false      
              }
        //  return hasil;
        }


  String? _validateUsername(String? value, String field) {
    if (value == null || value.trim().isEmpty) return '$field harus diisi';
    return null;
  }


Future<void> _convertToBase64() async {
    if (_image != null) {
      List<int> imageBytes = await   _image!.readAsBytes(); // Read bytes asynchronously
      setState(() {
        _base64Image = base64Encode(imageBytes); // Encode bytes to base64 string
      });
      // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('base64 $_base64Image')));
      // print('Base64 Image String: $_base64Image');
    }
  }

Future<void> _convertToBase642() async {
    if (_image2 != null) {
      List<int> imageBytes = await   _image2!.readAsBytes(); // Read bytes asynchronously
      setState(() {
        _base64Image2 = base64Encode(imageBytes); // Encode bytes to base64 string
      });
      // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('base64 $_base64Image')));
      // print('Base64 Image String: $_base64Image');
    }
  }

Future<void> _convertToBase64Temuan() async {
    if (_imageTemuan != null) {
      List<int> imageBytes = await   _imageTemuan!.readAsBytes(); // Read bytes asynchronously
      setState(() {
        _base64ImageTemuan = base64Encode(imageBytes); // Encode bytes to base64 string
      });
      // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('base64 $_base64Image')));
      // print('Base64 Image String: $_base64Image');
    }
  }        

  void _showImagePicker() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text("Ambil dari Kamera"),
                onTap: () async {
                  // final file = await ImageService().pickFromCamera();
                  //final file = await pickFromCamera();
                  //if (file != null) {
                  //  setState(() => selectedImage = file);
                  //}
                  
                  final XFile? image = await _picker.pickImage(source: ImageSource.camera);
                   if (image != null) {
                    setState(() {
                      _image = File(image.path);
                      selectedImage = File(image.path);

                    });
                    _convertToBase64();

                     //final List<int> imageBytes = await image.readAsBytes();

                    // Konversi byte menjadi string base64
                    //final String base64Image = base64Encode(imageBytes);

                    // setState(() {
                    //   _base64Image = base64Image;
                    // });
                   }

                  Navigator.pop(context);
                },                
              ),
              ListTile(
                leading: const Icon(Icons.photo),
                title: const Text("Pilih dari Galeri"),
                onTap: () async {
                  // final file = await ImageService().pickFromGallery();
                  // final file = await pickFromGallery();                  
                  // if (file != null) {
                  //   setState(() => selectedImage = file);
                  // }

                  final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
                  if (pickedFile != null) {
                    setState(() {
                      _image = File(pickedFile.path);
                      selectedImage = File(pickedFile.path);

                    });
                    _convertToBase64();
                  }
                  
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showImagePicker2() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text("Ambil dari Kamera"),
                onTap: () async {
                  // final file = await ImageService().pickFromCamera();
                  //final file = await pickFromCamera();
                  //if (file != null) {
                  //  setState(() => selectedImage = file);
                  //}
                  
                  final XFile? image = await _picker.pickImage(source: ImageSource.camera);
                   if (image != null) {
                    setState(() {
                      _image2 = File(image.path);
                      selectedImage2 = File(image.path);

                    });
                    _convertToBase642();

                     //final List<int> imageBytes = await image.readAsBytes();

                    // Konversi byte menjadi string base64
                    //final String base64Image = base64Encode(imageBytes);

                    // setState(() {
                    //   _base64Image = base64Image;
                    // });
                   }

                  Navigator.pop(context);
                },                
              ),
              ListTile(
                leading: const Icon(Icons.photo),
                title: const Text("Pilih dari Galeri"),
                onTap: () async {
                  // final file = await ImageService().pickFromGallery();
                  // final file = await pickFromGallery();                  
                  // if (file != null) {
                  //   setState(() => selectedImage = file);
                  // }

                  final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
                  if (pickedFile != null) {
                    setState(() {
                      _image2 = File(pickedFile.path);
                      selectedImage2 = File(pickedFile.path);

                    });
                    _convertToBase642();
                  }
                  
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
  void _showImagePickerTemuan() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text("Ambil dari Kamera"),
                onTap: () async {
                  // final file = await ImageService().pickFromCamera();
                  //final file = await pickFromCamera();
                  //if (file != null) {
                  //  setState(() => selectedImage = file);
                  //}
                  
                  final XFile? image = await _picker.pickImage(source: ImageSource.camera);
                   if (image != null) {
                    setState(() {
                      _imageTemuan = File(image.path);
                      selectedImageTemuan = File(image.path);

                    });
                    _convertToBase64Temuan();

                     //final List<int> imageBytes = await image.readAsBytes();

                    // Konversi byte menjadi string base64
                    //final String base64Image = base64Encode(imageBytes);

                    // setState(() {
                    //   _base64Image = base64Image;
                    // });
                   }

                  Navigator.pop(context);
                },                
              ),
              ListTile(
                leading: const Icon(Icons.photo),
                title: const Text("Pilih dari Galeri"),
                onTap: () async {
                  // final file = await ImageService().pickFromGallery();
                  // final file = await pickFromGallery();                  
                  // if (file != null) {
                  //   setState(() => selectedImage = file);
                  // }

                  final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
                  if (pickedFile != null) {
                    setState(() {
                      _imageTemuan = File(pickedFile.path);
                      selectedImageTemuan = File(pickedFile.path);

                    });
                    _convertToBase64Temuan();
                  }
                  
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }



Future<void> _submit() async {
    if(_formKey.currentState?.validate() ?? false) {
      // Process data.
      final nama_barang = _namaBarangCtrl.text.trim();
      final tindakan_perbaikan = _tindakanPerbaikanCtrl.text;
      final kd_permintaan_perbaikan = widget.dataValue;
      final jam_mulai = _jamMulaiCtrl.text;
      final jam_selesai = _jamSelesaiCtrl.text;
      var response;


      final kebersihan_ruang_catatan = _kebersihan_ruang_catatanCtrl.text;
      final kebocoran_oli_catatan = _kebocoran_oli_catatanCtrl.text;
      final kebocoran_solar_catatan = _kebocoran_solar_catatanCtrl.text;
      final kebocoran_coolant_catatan = _kebocoran_coolant_catatanCtrl.text;
      final kondisi_baut_mur_catatan = _kondisi_baut_mur_catatanCtrl.text;
      final kondisi_mounting_catatan = _kondisi_mounting_catatanCtrl.text;
      final kondisi_knalpot_catatan = _kondisi_knalpot_catatanCtrl.text;

      final level_oli = _level_oliCtrl.text;
    // level_oli_status
    final level_coolant = _level_coolantCtrl.text;
    // level_coolant_status
    final level_solar = _level_solarCtrl.text;
    // level_solar_status
    final tekanan_oli = _tekanan_oliCtrl.text;
    // tekanan_oli_status
    final suhu_mesin = _suhu_mesinCtrl.text;
    // suhu_mesin_status
    final rpm = _rpmCtrl.text;
    // rpm_status

    // tegangan_baterai
    final tegangan_baterai_catatan = _tegangan_baterai_catatanCtrl.text;
    // terminal_baterai
    final terminal_baterai_catatan = _terminal_baterai_catatanCtrl.text;
    // charger_baterai
    final charger_baterai_catatan = _charger_baterai_catatanCtrl.text;
    // alternator
    final alternator_catatan = _alternator_catatanCtrl.text;
    // panel_kontrol
    final panel_kontrol_catatan = _panel_kontrol_catatanCtrl.text;
    // lampu_indikator
    final lampu_indikator_catatan = _lampu_indikator_catatanCtrl.text;
    // emergency_stop
    final emergency_stop_catatan = _emergency_stop_catatanCtrl.text;


    // auto_start
    final auto_start_catatan = _auto_start_catatanCtrl.text;
    // auto_transfer_ats
    final auto_transfer_ats_catatan = _auto_transfer_ats_catatanCtrl.text;
    // auto_return_pln
    final auto_return_pln_catatan = _auto_return_pln_catatanCtrl.text;
    // manual_start
    final manual_start_catatan = _manual_start_catatanCtrl.text;
    // alarm_panel
    final alarm_panel_catatan = _alarm_panel_catatanCtrl.text;


    final tegangan_r_s = _tegangan_r_sCtrl.text;
    final tegangan_s_t = _tegangan_s_tCtrl.text;
    final tegangan_t_r = _tegangan_t_rCtrl.text;
    final arus_r = _arus_rCtrl.text;
    final arus_s = _arus_sCtrl.text;
    final arus_t = _arus_tCtrl.text;
    final frekuensi = _frekuensiCtrl.text;
    final faktor_daya = _faktor_dayaCtrl.text;
    final beban = _bebanCtrl.text;
    final lama_running_test = _lama_running_testCtrl.text;

    // bersihkan_unit
    // bersihkan_radiator
    // bersihkan_filter_udara
    // kencangkan_terminal_listrik
    // kencangkan_baut
    // tambah_oli
    // tambah_coolant
    // isi_solar
    // uji_ats
    // uji_amf
    // running_test_tanpa_beban
    // running_test_berbeban


// foto_sebelum_pm
// foto_sesudah_pm
// foto_temuan

// jenis_temuan
 final deskripsi_temuan  = _deskripsi_temuanCtrl.text;

// tindak_lanjut_temuan
 final target_penyelesaian = _target_penyelesaianCtrl.text;

// kesimpulan_flag
 final rekomendasi = _rekomendasiCtrl.text;














      // _convertToBase64();
      // if (_base64Image.isEmpty) {
      //  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Please select an image first')));
      //  return;
      // }
       if (_base64Image.isEmpty) {
        // _base64Image = 'iVBORw0KGgoAAAANSUhEUgAAABgAAAAYCAYAAADgdz34AAAABHNCSVQICAgIfAhkiAAAAAlwSFlzAAAApgAAAKYB3X3/OAAAABl0RVh0U29mdHdhcmUAd3d3Lmlua3NjYXBlLm9yZ5vuPBoAAANCSURBVEiJtZZPbBtFFMZ/M7ubXdtdb1xSFyeilBapySVU8h8OoFaooFSqiihIVIpQBKci6KEg9Q6H9kovIHoCIVQJJCKE1ENFjnAgcaSGC6rEnxBwA04Tx43t2FnvDAfjkNibxgHxnWb2e/u992bee7tCa00YFsffekFY+nUzFtjW0LrvjRXrCDIAaPLlW0nHL0SsZtVoaF98mLrx3pdhOqLtYPHChahZcYYO7KvPFxvRl5XPp1sN3adWiD1ZAqD6XYK1b/dvE5IWryTt2udLFedwc1+9kLp+vbbpoDh+6TklxBeAi9TL0taeWpdmZzQDry0AcO+jQ12RyohqqoYoo8RDwJrU+qXkjWtfi8Xxt58BdQuwQs9qC/afLwCw8tnQbqYAPsgxE1S6F3EAIXux2oQFKm0ihMsOF71dHYx+f3NND68ghCu1YIoePPQN1pGRABkJ6Bus96CutRZMydTl+TvuiRW1m3n0eDl0vRPcEysqdXn+jsQPsrHMquGeXEaY4Yk4wxWcY5V/9scqOMOVUFthatyTy8QyqwZ+kDURKoMWxNKr2EeqVKcTNOajqKoBgOE28U4tdQl5p5bwCw7BWquaZSzAPlwjlithJtp3pTImSqQRrb2Z8PHGigD4RZuNX6JYj6wj7O4TFLbCO/Mn/m8R+h6rYSUb3ekokRY6f/YukArN979jcW+V/S8g0eT/N3VN3kTqWbQ428m9/8k0P/1aIhF36PccEl6EhOcAUCrXKZXXWS3XKd2vc/TRBG9O5ELC17MmWubD2nKhUKZa26Ba2+D3P+4/MNCFwg59oWVeYhkzgN/JDR8deKBoD7Y+ljEjGZ0sosXVTvbc6RHirr2reNy1OXd6pJsQ+gqjk8VWFYmHrwBzW/n+uMPFiRwHB2I7ih8ciHFxIkd/3Omk5tCDV1t+2nNu5sxxpDFNx+huNhVT3/zMDz8usXC3ddaHBj1GHj/As08fwTS7Kt1HBTmyN29vdwAw+/wbwLVOJ3uAD1wi/dUH7Qei66PfyuRj4Ik9is+hglfbkbfR3cnZm7chlUWLdwmprtCohX4HUtlOcQjLYCu+fzGJH2QRKvP3UNz8bWk1qMxjGTOMThZ3kvgLI5AzFfo379UAAAAASUVORK5CYII=';
        _base64Image = 'iVBORw0KGgoAAAANSUhEUgAAABgAAAAYCAYAAADgdz34AAAABHNCSVQICAgIfAhkiAAAAAlwSFlzAAAApgAAAKYB3X3/OAAAABl0RVh0U29mdHdhcmUAd3d3Lmlua3NjYXBlLm9yZ5vuPBoAAANCSURBVEiJtZZPbBtFFMZ/M7ubXdtdb1xSFyeilBapySVU8h8OoFaooFSqiihIVIpQBKci6KEg9Q6H9kovIHoCIVQJJCKE1ENFjnAgcaSGC6rEnxBwA04Tx43t2FnvDAfjkNibxgHxnWb2e/u992bee7tCa00YFsffekFY+nUzFtjW0LrvjRXrCDIAaPLlW0nHL0SsZtVoaF98mLrx3pdhOqLtYPHChahZcYYO7KvPFxvRl5XPp1sN3adWiD1ZAqD6XYK1b/dvE5IWryTt2udLFedwc1+9kLp+vbbpoDh+6TklxBeAi9TL0taeWpdmZzQDry0AcO+jQ12RyohqqoYoo8RDwJrU+qXkjWtfi8Xxt58BdQuwQs9qC/afLwCw8tnQbqYAPsgxE1S6F3EAIXux2oQFKm0ihMsOF71dHYx+f3NND68ghCu1YIoePPQN1pGRABkJ6Bus96CutRZMydTl+TvuiRW1m3n0eDl0vRPcEysqdXn+jsQPsrHMquGeXEaY4Yk4wxWcY5V/9scqOMOVUFthatyTy8QyqwZ+kDURKoMWxNKr2EeqVKcTNOajqKoBgOE28U4tdQl5p5bwCw7BWquaZSzAPlwjlithJtp3pTImSqQRrb2Z8PHGigD4RZuNX6JYj6wj7O4TFLbCO/Mn/m8R+h6rYSUb3ekokRY6f/YukArN979jcW+V/S8g0eT/N3VN3kTqWbQ428m9/8k0P/1aIhF36PccEl6EhOcAUCrXKZXXWS3XKd2vc/TRBG9O5ELC17MmWubD2nKhUKZa26Ba2+D3P+4/MNCFwg59oWVeYhkzgN/JDR8deKBoD7Y+ljEjGZ0sosXVTvbc6RHirr2reNy1OXd6pJsQ+gqjk8VWFYmHrwBzW/n+uMPFiRwHB2I7ih8ciHFxIkd/3Omk5tCDV1t+2nNu5sxxpDFNx+huNhVT3/zMDz8usXC3ddaHBj1GHj/As08fwTS7Kt1HBTmyN29vdwAw+/wbwLVOJ3uAD1wi/dUH7Qei66PfyuRj4Ik9is+hglfbkbfR3cnZm7chlUWLdwmprtCohX4HUtlOcQjLYCu+fzGJH2QRKvP3UNz8bWk1qMxjGTOMThZ3kvgLI5AzFfo379UAAAAASUVORK5CYII=';
      }
       if (_base64Image2.isEmpty) {
        _base64Image2 = 'iVBORw0KGgoAAAANSUhEUgAAABgAAAAYCAYAAADgdz34AAAABHNCSVQICAgIfAhkiAAAAAlwSFlzAAAApgAAAKYB3X3/OAAAABl0RVh0U29mdHdhcmUAd3d3Lmlua3NjYXBlLm9yZ5vuPBoAAANCSURBVEiJtZZPbBtFFMZ/M7ubXdtdb1xSFyeilBapySVU8h8OoFaooFSqiihIVIpQBKci6KEg9Q6H9kovIHoCIVQJJCKE1ENFjnAgcaSGC6rEnxBwA04Tx43t2FnvDAfjkNibxgHxnWb2e/u992bee7tCa00YFsffekFY+nUzFtjW0LrvjRXrCDIAaPLlW0nHL0SsZtVoaF98mLrx3pdhOqLtYPHChahZcYYO7KvPFxvRl5XPp1sN3adWiD1ZAqD6XYK1b/dvE5IWryTt2udLFedwc1+9kLp+vbbpoDh+6TklxBeAi9TL0taeWpdmZzQDry0AcO+jQ12RyohqqoYoo8RDwJrU+qXkjWtfi8Xxt58BdQuwQs9qC/afLwCw8tnQbqYAPsgxE1S6F3EAIXux2oQFKm0ihMsOF71dHYx+f3NND68ghCu1YIoePPQN1pGRABkJ6Bus96CutRZMydTl+TvuiRW1m3n0eDl0vRPcEysqdXn+jsQPsrHMquGeXEaY4Yk4wxWcY5V/9scqOMOVUFthatyTy8QyqwZ+kDURKoMWxNKr2EeqVKcTNOajqKoBgOE28U4tdQl5p5bwCw7BWquaZSzAPlwjlithJtp3pTImSqQRrb2Z8PHGigD4RZuNX6JYj6wj7O4TFLbCO/Mn/m8R+h6rYSUb3ekokRY6f/YukArN979jcW+V/S8g0eT/N3VN3kTqWbQ428m9/8k0P/1aIhF36PccEl6EhOcAUCrXKZXXWS3XKd2vc/TRBG9O5ELC17MmWubD2nKhUKZa26Ba2+D3P+4/MNCFwg59oWVeYhkzgN/JDR8deKBoD7Y+ljEjGZ0sosXVTvbc6RHirr2reNy1OXd6pJsQ+gqjk8VWFYmHrwBzW/n+uMPFiRwHB2I7ih8ciHFxIkd/3Omk5tCDV1t+2nNu5sxxpDFNx+huNhVT3/zMDz8usXC3ddaHBj1GHj/As08fwTS7Kt1HBTmyN29vdwAw+/wbwLVOJ3uAD1wi/dUH7Qei66PfyuRj4Ik9is+hglfbkbfR3cnZm7chlUWLdwmprtCohX4HUtlOcQjLYCu+fzGJH2QRKvP3UNz8bWk1qMxjGTOMThZ3kvgLI5AzFfo379UAAAAASUVORK5CYII=';
      }
       if (_base64ImageTemuan.isEmpty) {
         _base64ImageTemuan = 'iVBORw0KGgoAAAANSUhEUgAAABgAAAAYCAYAAADgdz34AAAABHNCSVQICAgIfAhkiAAAAAlwSFlzAAAApgAAAKYB3X3/OAAAABl0RVh0U29mdHdhcmUAd3d3Lmlua3NjYXBlLm9yZ5vuPBoAAANCSURBVEiJtZZPbBtFFMZ/M7ubXdtdb1xSFyeilBapySVU8h8OoFaooFSqiihIVIpQBKci6KEg9Q6H9kovIHoCIVQJJCKE1ENFjnAgcaSGC6rEnxBwA04Tx43t2FnvDAfjkNibxgHxnWb2e/u992bee7tCa00YFsffekFY+nUzFtjW0LrvjRXrCDIAaPLlW0nHL0SsZtVoaF98mLrx3pdhOqLtYPHChahZcYYO7KvPFxvRl5XPp1sN3adWiD1ZAqD6XYK1b/dvE5IWryTt2udLFedwc1+9kLp+vbbpoDh+6TklxBeAi9TL0taeWpdmZzQDry0AcO+jQ12RyohqqoYoo8RDwJrU+qXkjWtfi8Xxt58BdQuwQs9qC/afLwCw8tnQbqYAPsgxE1S6F3EAIXux2oQFKm0ihMsOF71dHYx+f3NND68ghCu1YIoePPQN1pGRABkJ6Bus96CutRZMydTl+TvuiRW1m3n0eDl0vRPcEysqdXn+jsQPsrHMquGeXEaY4Yk4wxWcY5V/9scqOMOVUFthatyTy8QyqwZ+kDURKoMWxNKr2EeqVKcTNOajqKoBgOE28U4tdQl5p5bwCw7BWquaZSzAPlwjlithJtp3pTImSqQRrb2Z8PHGigD4RZuNX6JYj6wj7O4TFLbCO/Mn/m8R+h6rYSUb3ekokRY6f/YukArN979jcW+V/S8g0eT/N3VN3kTqWbQ428m9/8k0P/1aIhF36PccEl6EhOcAUCrXKZXXWS3XKd2vc/TRBG9O5ELC17MmWubD2nKhUKZa26Ba2+D3P+4/MNCFwg59oWVeYhkzgN/JDR8deKBoD7Y+ljEjGZ0sosXVTvbc6RHirr2reNy1OXd6pJsQ+gqjk8VWFYmHrwBzW/n+uMPFiRwHB2I7ih8ciHFxIkd/3Omk5tCDV1t+2nNu5sxxpDFNx+huNhVT3/zMDz8usXC3ddaHBj1GHj/As08fwTS7Kt1HBTmyN29vdwAw+/wbwLVOJ3uAD1wi/dUH7Qei66PfyuRj4Ik9is+hglfbkbfR3cnZm7chlUWLdwmprtCohX4HUtlOcQjLYCu+fzGJH2QRKvP3UNz8bWk1qMxjGTOMThZ3kvgLI5AzFfo379UAAAAASUVORK5CYII=';
      }
    // 'image': _base64Image,
    // 'image': 'iVBORw0KGgoAAAANSUhEUgAAABgAAAAYCAYAAADgdz34AAAABHNCSVQICAgIfAhkiAAAAAlwSFlzAAAApgAAAKYB3X3/OAAAABl0RVh0U29mdHdhcmUAd3d3Lmlua3NjYXBlLm9yZ5vuPBoAAANCSURBVEiJtZZPbBtFFMZ/M7ubXdtdb1xSFyeilBapySVU8h8OoFaooFSqiihIVIpQBKci6KEg9Q6H9kovIHoCIVQJJCKE1ENFjnAgcaSGC6rEnxBwA04Tx43t2FnvDAfjkNibxgHxnWb2e/u992bee7tCa00YFsffekFY+nUzFtjW0LrvjRXrCDIAaPLlW0nHL0SsZtVoaF98mLrx3pdhOqLtYPHChahZcYYO7KvPFxvRl5XPp1sN3adWiD1ZAqD6XYK1b/dvE5IWryTt2udLFedwc1+9kLp+vbbpoDh+6TklxBeAi9TL0taeWpdmZzQDry0AcO+jQ12RyohqqoYoo8RDwJrU+qXkjWtfi8Xxt58BdQuwQs9qC/afLwCw8tnQbqYAPsgxE1S6F3EAIXux2oQFKm0ihMsOF71dHYx+f3NND68ghCu1YIoePPQN1pGRABkJ6Bus96CutRZMydTl+TvuiRW1m3n0eDl0vRPcEysqdXn+jsQPsrHMquGeXEaY4Yk4wxWcY5V/9scqOMOVUFthatyTy8QyqwZ+kDURKoMWxNKr2EeqVKcTNOajqKoBgOE28U4tdQl5p5bwCw7BWquaZSzAPlwjlithJtp3pTImSqQRrb2Z8PHGigD4RZuNX6JYj6wj7O4TFLbCO/Mn/m8R+h6rYSUb3ekokRY6f/YukArN979jcW+V/S8g0eT/N3VN3kTqWbQ428m9/8k0P/1aIhF36PccEl6EhOcAUCrXKZXXWS3XKd2vc/TRBG9O5ELC17MmWubD2nKhUKZa26Ba2+D3P+4/MNCFwg59oWVeYhkzgN/JDR8deKBoD7Y+ljEjGZ0sosXVTvbc6RHirr2reNy1OXd6pJsQ+gqjk8VWFYmHrwBzW/n+uMPFiRwHB2I7ih8ciHFxIkd/3Omk5tCDV1t+2nNu5sxxpDFNx+huNhVT3/zMDz8usXC3ddaHBj1GHj/As08fwTS7Kt1HBTmyN29vdwAw+/wbwLVOJ3uAD1wi/dUH7Qei66PfyuRj4Ik9is+hglfbkbfR3cnZm7chlUWLdwmprtCohX4HUtlOcQjLYCu+fzGJH2QRKvP3UNz8bWk1qMxjGTOMThZ3kvgLI5AzFfo379UAAAAASUVORK5CYII=',
// print('cek');
// print(widget.dataValue.trim());    
// print('cek2');

      final url = 'https://siimut.rsudprambanan.com/sim_pel/api/simpan_pemeliharaan_genset.php';
      response = await http.post(
                  Uri.parse(url),
                  // headers: {'Content-Type': 'application/json'},
                   body: jsonEncode(
                    {
                      'id_user': id_user,
                      'kd_permintaan_perbaikan': kd_permintaan_perbaikan,
                      'kd_kegiatan_perbaikan':  widget.dataValue.trim(),
                      // 'kd_permintaan_perbaikan': kd_permintaan_perbaikan,
                       'kebersihan_ruang': kebersihan_ruang, 
                        'kebersihan_ruang_catatan': kebersihan_ruang_catatan,
                        'kebocoran_oli': kebocoran_oli,
                        'kebocoran_oli_catatan': kebocoran_oli_catatan,
                        'kebocoran_solar': kebocoran_solar,
                        'kebocoran_coolant': kebocoran_coolant,
                        'kebocoran_coolant_catatan': kebocoran_coolant_catatan,
                        'kondisi_baut_mur': kondisi_baut_mur,
                        'kondisi_baut_mur_catatan': kondisi_baut_mur_catatan,
                        'kondisi_mounting': kondisi_mounting,
                        'kondisi_mounting_catatan': kondisi_mounting_catatan,
                        'kondisi_knalpot': kondisi_knalpot,
                        'kondisi_knalpot_catatan': kondisi_knalpot_catatan,
                        'level_oli': level_oli,
                        'level_coolant': level_coolant,
                        'level_solar': level_solar,
                        'tekanan_oli': tekanan_oli,
                        'suhu_mesin': suhu_mesin,
                        'rpm': rpm,
                        'tegangan_baterai': tegangan_baterai,
                        'tegangan_baterai_catatan': tegangan_baterai_catatan,
                        'terminal_baterai': terminal_baterai,
                        'terminal_baterai_catatan': terminal_baterai_catatan,
                        'charger_baterai': charger_baterai,
                        'charger_baterai_catatan': charger_baterai_catatan,
                        'alternator': alternator,
                        'alternator_catatan': alternator_catatan,
                        'panel_kontrol': panel_kontrol,
                        'panel_kontrol_catatan': panel_kontrol_catatan,
                        'lampu_indikator': lampu_indikator,
                        'lampu_indikator_catatan': lampu_indikator_catatan,
                        'emergency_stop': emergency_stop,
                        'emergency_stop_catatan': emergency_stop_catatan,
                        'auto_start': auto_start,
                        'auto_start_catatan': auto_start_catatan,
                        'auto_transfer_ats': auto_transfer_ats,
                        'auto_transfer_ats_catatan': auto_transfer_ats_catatan,
                        'auto_return_pln': auto_return_pln,
                        'auto_return_pln_catatan': auto_return_pln_catatan,
                        'manual_start': manual_start,
                        'manual_start_catatan': manual_start_catatan,
                        'alarm_panel': alarm_panel,
                        'alarm_panel_catatan': alarm_panel_catatan,
                        'tegangan_r_s': tegangan_r_s,
                        'tegangan_s_t': tegangan_s_t,
                        'tegangan_t_r': tegangan_t_r,
                        'arus_r': arus_r,
                        'arus_s': arus_s,
                        'arus_t': arus_t,
                        'frekuensi': frekuensi,
                        'faktor_daya': faktor_daya,
                        'beban': beban,
                        'lama_running_test': lama_running_test,
                        'bersihkan_unit': bersihkan_unit,
                        'bersihkan_radiator': bersihkan_radiator,
                        'bersihkan_filter_udara': bersihkan_filter_udara,
                        'kencangkan_terminal_listrik': kencangkan_terminal_listrik,
                        'kencangkan_baut': kencangkan_baut,
                        'tambah_oli': tambah_oli,
                        'tambah_coolant': tambah_coolant,
                        'isi_solar': isi_solar,
                        'uji_ats': uji_ats,
                        'uji_amf': uji_amf,
                        'running_test_tanpa_beban': running_test_tanpa_beban,
                        'running_test_berbeban': running_test_berbeban,
                        'jenis_temuan': jenis_temuan,
                        'deskripsi_temuan': deskripsi_temuan,
                        'tindak_lanjut_temuan': tindak_lanjut_temuan,
                        'target_penyelesaian': target_penyelesaian,
                        'kesimpulan_flag': kesimpulan_flag,
                        'rekomendasi': rekomendasi,
                        'jam_mulai' : jam_mulai,
                        'jam_selesai' : jam_selesai,
                        'imageSebelum' : _base64Image,
                        'imageSesudah' : _base64Image2,
                        'imageTemuan' : _base64ImageTemuan

                      // 'tindakan_perbaikan' : tindakan_perbaikan,
                      // 'jam_mulai' : jam_mulai,
                      // 'jam_selesai' : jam_selesai,
                      // 'image': _base64Image,                      
                      // 'kd_status_perbaikan' : itemSatusKerjaan,
                      // 'name': 'uploaded_image_${DateTime.now().millisecondsSinceEpoch}.png',
                      }
                    ),
                   );

    var result;
     result = await json.decode(response.body);
// print(result);     
    //  ScaffoldMessenger.of(context).showSnackBar(
    //                    SnackBar(content: Text(' $result')),
    //             );

    if (response.statusCode == 200 && result['status'] == 'success') {
      ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('SIMPAN BERHASIL')),
                );

       Navigator.pushReplacement(
          context, 
          MaterialPageRoute(builder:(_) => const Dashboard()),
          // MaterialPageRoute(builder:(_) => const PermintaanPerbaikan()),
          
           );


    } else {
      ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('SIMPAN GAGAL')),
                );
    }


    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body : SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20.0),
        child: 
          Form(
            key: _formKey,
            child: Column(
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
                        subtitle: Text('Good Morning ', style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.white54
                        )),
                        trailing: const CircleAvatar(
                          radius: 30,
                          backgroundImage: AssetImage('lib/images/avatar.jpg'),
                        ),
                      ),
                      const SizedBox(height: 30)
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                


                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          Text("A. Informasi Aset",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.red,
                            decorationStyle: TextDecorationStyle.wavy,
                            decorationThickness: 2.0,
                          ),
                          


                      ),
                    ),
                ),
                ),


                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: true,
                            // initialValue: "${nama_barang}",
                            controller: _namaBarangCtrl,
                            validator: (value) => _validateUsername(value, 'Nama Barang'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'Nama Barang ',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.inventory,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),
                              
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _merkTypeCtrl,
                            validator: (value) => _validateUsername(value, 'Merk Type'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 1, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 1, //
                            decoration: InputDecoration(
                              labelText: 'Merk / Type ',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.inventory,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),
                

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _noSeriCtrl,
                            validator: (value) => _validateUsername(value, 'No Seri'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 1, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 1, //
                            decoration: InputDecoration(
                              labelText: 'No Seri ',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.inventory,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: true,
                            controller: _keluhanCtrl,
                            validator: (value) => _validateUsername(value, 'Keluhan'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'Keluhan',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                // Icons.inventory,
                                Icons.alarm_on_sharp,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),



                 Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          loading
                      ? const Center(
                          child: CircularProgressIndicator(),
                        )
                      : DropdownButtonFormField<String>(
                          decoration: const InputDecoration(
                            labelText: 'Pilih Teknisi',
                            border: OutlineInputBorder(),
                          ),

                          value: selectedValue,

                          items: dataComboTeknisi.map<DropdownMenuItem<String>>((item) {
                            return DropdownMenuItem<String>(
                              value: item['id_user'].toString(),
                              child: Text(item['nama_user'].toString()),
                            );
                          }).toList(),

                          onChanged: (value) {
                            setState(() {
                              selectedValue = value;
                            });

                            print('ID terpilih: $value');
                          },
                        ),
                      ),
                    ),
                ),


                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          loadingSupervisor
                      ? const Center(
                          child: CircularProgressIndicator(),
                        )
                      : DropdownButtonFormField<String>(
                          decoration: const InputDecoration(
                            labelText: 'Pilih Supervisor',
                            border: OutlineInputBorder(),
                          ),

                          value: selectedValueSupervisor  ,

                          items: dataComboSupervisor.map<DropdownMenuItem<String>>((item) {
                            return DropdownMenuItem<String>(
                              value: item['id_user'].toString(),
                              child: Text(item['nama_user'].toString()),
                            );
                          }).toList(),

                          onChanged: (value) {
                            setState(() {
                              selectedValueSupervisor = value;
                            });

                            print('ID terpilih: $value');
                          },
                        ),
                      ),
                    ),
                ),             
                
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            controller: _jamMulaiCtrl,
                            readOnly: true,
                            onTap: () async {
                              TimeOfDay? pickedTime = await showTimePicker(
                                 context: context, initialTime: TimeOfDay.now(),
                                 builder: (context, child) {
                                  return MediaQuery(
                                    data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
                                  child: child ?? Container(),
                                  );
                                },
                                 );
                              if (pickedTime != null){
                                // DateTime parseTime = DateFormat.jm().parse(pickedTime.format(context).toString());
                                // String formattime = DateFormat("HH:mm:ss").format(parseTime);
                                setState(() {
                                  // _jamMulaiCtrl.text = formattime;
                                   _jamMulaiCtrl.text = "${pickedTime.hour}:${pickedTime.minute}:00";
                                });
                              } else {
                                print(pickedTime);
                              }
                            },
                            
                            // validator: (value) => _validateUsername(value, 'Keluhan'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 1, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 1, //
                            decoration: InputDecoration(
                              labelText: 'Jam Mulai',
                              // icon: Icon(Icons.timer),
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                // Icons.inventory,
                                Icons.timer,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),


                      ),
                    ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            controller: _jamSelesaiCtrl,
                            readOnly: true,
                            onTap: () async {
                              TimeOfDay? pickedTime = await showTimePicker(
                                 context: context, initialTime: TimeOfDay.now(),
                                 builder: (context, child) {
                                  return MediaQuery(
                                    data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
                                  child: child ?? Container(),
                                  );
                                },
                                 );
                              if (pickedTime != null){
                                // DateTime parseTime = DateFormat.jm().parse(pickedTime.format(context).toString());
                                // String formattime = DateFormat("HH:mm:ss").format(parseTime);
                                setState(() {
                                  // _jamMulaiCtrl.text = formattime;
                                   _jamSelesaiCtrl.text = "${pickedTime.hour}:${pickedTime.minute}:00";
                                });
                              } else {
                                print(pickedTime);
                              }
                            },
                            
                            // validator: (value) => _validateUsername(value, 'Keluhan'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 1, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 1, //
                            decoration: InputDecoration(
                              labelText: 'Jam Selesai',
                              // icon: Icon(Icons.timer),
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                // Icons.inventory,
                                Icons.timer,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),


                      ),
                    ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _tindakanPerbaikanCtrl,
                            validator: (value) => _validateUsername(value, 'Tindakan Perbaikan'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'Tindakan Perbaikan ',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.inventory,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),


                

                
                
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          Text("B. Checklist Preventive Maintenance",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.red,
                            decorationStyle: TextDecorationStyle.wavy,
                            decorationThickness: 2.0,
                          ),
                          


                      ),
                    ),
                  ),
                ),


                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          Text("1. Pemeriksaan Visual",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.red,
                            decorationStyle: TextDecorationStyle.wavy,
                            decorationThickness: 2.0,
                          ),
                          


                      ),
                    ),
                  ),
                ),


              //kebersihan
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: kebersihan_ruang,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Kebersihan Ruang', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_BaikTidakTidakBerlaku.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              kebersihan_ruang = newValue;
                            });
                          },
                        ),
                          
                          


                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _kebersihan_ruang_catatanCtrl,
                            validator: (value) => _validateUsername(value, 'Tindakan Perbaikan'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'catatan Kebersihan Ruang ',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.note_add_rounded ,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: kebocoran_oli,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Kebocoran Oli', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_BaikTidakTidakBerlaku.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              kebocoran_oli = newValue;
                            });
                          },
                        ),
                          
                          


                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _kebocoran_oli_catatanCtrl,
                            validator: (value) => _validateUsername(value, 'Tindakan Perbaikan'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'catatan Kebocoran Oli ',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.note_add_rounded ,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),

             
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: kebocoran_solar,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Kebocoran Solar', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_BaikTidakTidakBerlaku.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              kebocoran_solar = newValue;
                            });
                          },
                        ),
                          
                          


                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _kebocoran_solar_catatanCtrl,
                            validator: (value) => _validateUsername(value, 'Tindakan Perbaikan'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'catatan Kebocoran Solar ',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.note_add_rounded ,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: kebocoran_coolant,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Kebocoran coolant', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_BaikTidakTidakBerlaku.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              kebocoran_coolant = newValue;
                            });
                          },
                        ),
                          
                          


                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _kebocoran_coolant_catatanCtrl,
                            validator: (value) => _validateUsername(value, 'Tindakan Perbaikan'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'catatan Kebocoran Coolant ',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.note_add_rounded ,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: kondisi_baut_mur,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Kondisi Baut/Mur', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_BaikTidakTidakBerlaku.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              kondisi_baut_mur = newValue;
                            });
                          },
                        ),
                          
                          


                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _kondisi_baut_mur_catatanCtrl,
                            validator: (value) => _validateUsername(value, 'Tindakan Perbaikan'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'catatan Kondisi Baut/Mur ',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.note_add_rounded ,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: kondisi_mounting,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Kondisi Mounting', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_BaikTidakTidakBerlaku.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              kondisi_mounting = newValue;
                            });
                          },
                        ),
                          
                          


                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _kondisi_mounting_catatanCtrl,
                            validator: (value) => _validateUsername(value, 'Tindakan Perbaikan'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'catatan Kondisi Mounting',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.note_add_rounded ,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: kondisi_knalpot,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Kondisi Knalpot', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_BaikTidakTidakBerlaku.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              kondisi_knalpot = newValue;
                            });
                          },
                        ),
                          
                          


                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _kondisi_knalpot_catatanCtrl,
                            validator: (value) => _validateUsername(value, 'Tindakan Perbaikan'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'catatan Kondisi Knalpot',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.note_add_rounded ,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),


                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          Text("2. Pemeriksaan Mesin",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.red,
                            decorationStyle: TextDecorationStyle.wavy,
                            decorationThickness: 2.0,
                          ),
                          


                      ),
                    ),
                  ),
                ),
               

                //bagian 2
                // level oli
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            controller: _level_oliCtrl,

                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),

                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*'),
                              ),
                            ],

                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Level oli wajib diisi';
                              }

                              if (double.tryParse(value) == null) {
                                return 'Masukkan angka yang valid';
                              }

                              return null;
                            },

                            minLines: 1,
                            maxLines: 1,

                            decoration: InputDecoration(
                              labelText: 'Level Oli',
                              hintText: 'Contoh: 75.5',

                              hintStyle: const TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16,
                              ),

                              filled: true,
                              fillColor: Colors.white,

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),

                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),

                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),

                              prefixIcon: const Icon(
                                Icons.inventory,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          )
                      ),
                    ),
                ),

                // level coolanc
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          
                          TextFormField(
                            readOnly: false,
                            controller: _level_coolantCtrl,

                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),

                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*'),
                              ),
                            ],

                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Level coolant wajib diisi';
                              }

                              if (double.tryParse(value) == null) {
                                return 'Masukkan angka yang valid';
                              }

                              return null;
                            },

                            minLines: 1,
                            maxLines: 1,

                            decoration: InputDecoration(
                              labelText: 'Level Coolant',
                              hintText: 'Contoh: 75.5',

                              hintStyle: const TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16,
                              ),

                              filled: true,
                              fillColor: Colors.white,

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),

                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),

                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),

                              prefixIcon: const Icon(
                                Icons.inventory,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          )


                      ),
                    ),
                ),
                //level solar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          
                          TextFormField(
                            readOnly: false,
                            controller: _level_solarCtrl,

                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),

                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*'),
                              ),
                            ],

                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Level solar wajib diisi';
                              }

                              if (double.tryParse(value) == null) {
                                return 'Masukkan angka yang valid';
                              }

                              return null;
                            },

                            minLines: 1,
                            maxLines: 1,

                            decoration: InputDecoration(
                              labelText: 'Level Solar',
                              hintText: 'Contoh: 75.5',

                              hintStyle: const TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16,
                              ),

                              filled: true,
                              fillColor: Colors.white,

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),

                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),

                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),

                              prefixIcon: const Icon(
                                Icons.inventory,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          )


                      ),
                    ),
                ),

                //tekanan oli
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          
                          TextFormField(
                            readOnly: false,
                            controller: _tekanan_oliCtrl,

                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),

                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*'),
                              ),
                            ],

                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Tekanan oli wajib diisi';
                              }

                              if (double.tryParse(value) == null) {
                                return 'Masukkan angka yang valid';
                              }

                              return null;
                            },

                            minLines: 1,
                            maxLines: 1,

                            decoration: InputDecoration(
                              labelText: 'Tekanan Oli',
                              hintText: 'Contoh: 75.5',

                              hintStyle: const TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16,
                              ),

                              filled: true,
                              fillColor: Colors.white,

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),

                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),

                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),

                              prefixIcon: const Icon(
                                Icons.inventory,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          )


                      ),
                    ),
                ),
                //suhu mesin
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          
                          TextFormField(
                            readOnly: false,
                            controller: _suhu_mesinCtrl,

                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),

                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*'),
                              ),
                            ],

                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Suhu mesin wajib diisi';
                              }

                              if (double.tryParse(value) == null) {
                                return 'Masukkan angka yang valid';
                              }

                              return null;
                            },

                            minLines: 1,
                            maxLines: 1,

                            decoration: InputDecoration(
                              labelText: 'Suhu Mesin',
                              hintText: 'Contoh: 75.5',

                              hintStyle: const TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16,
                              ),

                              filled: true,
                              fillColor: Colors.white,

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),

                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),

                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),

                              prefixIcon: const Icon(
                                Icons.inventory,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          )


                      ),
                    ),
                ),
                //rpm
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          
                          TextFormField(
                            readOnly: false,
                            controller: _rpmCtrl,

                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),

                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*'),
                              ),
                            ],

                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'RPM wajib diisi';
                              }

                              if (double.tryParse(value) == null) {
                                return 'Masukkan angka yang valid';
                              }

                              return null;
                            },

                            minLines: 1,
                            maxLines: 1,

                            decoration: InputDecoration(
                              labelText: 'RPM',
                              hintText: 'Contoh: 1500.0',

                              hintStyle: const TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16,
                              ),

                              filled: true,
                              fillColor: Colors.white,

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),

                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),

                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),

                              prefixIcon: const Icon(
                                Icons.inventory,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          )


                      ),
                    ),
                ),                
                
                //3 sistem kelistrikan
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          Text("3. Sistem Kelistrikan",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.red,
                            decorationStyle: TextDecorationStyle.wavy,
                            decorationThickness: 2.0,
                          ),
                          


                      ),
                    ),
                  ),
                ),
                //Tegangan baterai
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: tegangan_baterai,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Tegangan Baterai', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_OkNG.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              tegangan_baterai = newValue;
                            });
                          },
                        ),
                          
                          


                      ),
                    ),
                  ),
                //Tegangan baterai catatan
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _tegangan_baterai_catatanCtrl,
                            validator: (value) => _validateUsername(value, 'Tegangan Baterai'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'catatan Tegangan Baterai ',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.note_add_rounded ,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),
                //Terminal baterai
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: terminal_baterai,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Terminal Baterai', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_OkNG.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              terminal_baterai = newValue;
                            });
                          },
                        ),
                          
                          


                      ),
                    ),
                  ),
                //Terminal baterai catatan
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _terminal_baterai_catatanCtrl,
                            validator: (value) => _validateUsername(value, 'Terminal Baterai'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'catatan Terminal Baterai ',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.note_add_rounded ,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),
                //Charger baterai
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: charger_baterai,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Charger Baterai', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_OkNG.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              charger_baterai = newValue;
                            });
                          },
                        ),
                          
                          


                      ),
                    ),
                  ),
                //Charger baterai cattaan
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _charger_baterai_catatanCtrl,
                            validator: (value) => _validateUsername(value, 'Charger Baterai'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'catatan Charger Baterai ',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.note_add_rounded ,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),
                //Alternator	
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: alternator,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Alternator', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_OkNG.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              alternator = newValue;
                            });
                          },
                        ),
                          
                          


                      ),
                    ),
                  ),
                //Alternator	 catatan
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _alternator_catatanCtrl,
                            validator: (value) => _validateUsername(value, 'Alternator'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'catatan Alternator ',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.note_add_rounded ,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),
                //Panel kontrol
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: panel_kontrol,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Panel Kontrol', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_OkNG.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              panel_kontrol = newValue;
                            });
                          },
                        ),
                          
                          


                      ),
                    ),
                  ),
                //Panel kontrol catatan
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _panel_kontrol_catatanCtrl,
                            validator: (value) => _validateUsername(value, 'Panel Kontrol'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'catatan Panel Kontrol ',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.note_add_rounded ,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),
                //Lampu indikator
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: lampu_indikator,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Lampu Indikator', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_OkNG.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              lampu_indikator = newValue;
                            });
                          },
                        ),
                          
                          


                      ),
                    ),
                  ),
                //Lampu indikator
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _lampu_indikator_catatanCtrl,
                            validator: (value) => _validateUsername(value, 'Lampu Indikator'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'catatan Lampu Indikator ',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.note_add_rounded ,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),
                //Emergency Stop
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: emergency_stop,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Emergency Stop', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_OkNG.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              emergency_stop = newValue;
                            });
                          },
                        ),
                          
                          


                      ),
                    ),
                  ),
                //Emergency Stop
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _emergency_stop_catatanCtrl,
                            validator: (value) => _validateUsername(value, 'Emergency Stop'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'catatan Emergency Stop ',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.note_add_rounded ,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),
           
                //4. ATS / AMF
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          Text("4. ATS / AMF",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.red,
                            decorationStyle: TextDecorationStyle.wavy,
                            decorationThickness: 2.0,
                          ),
                          


                      ),
                    ),
                  ),
                ),
                //Auto Start
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: auto_start,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Auto Start', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_FungsiTidak.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              auto_start = newValue;
                            });
                          },
                        ),
                          
                          


                      ),
                    ),
                  ),
                //Auto Start catatan
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _auto_start_catatanCtrl,
                            validator: (value) => _validateUsername(value, 'Auto Start'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'catatan Auto Start ',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.note_add_rounded ,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),
                //Auto Transfer ATS
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: auto_transfer_ats,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Auto Transfer ATS', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_FungsiTidak.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              auto_transfer_ats = newValue;
                            });
                          },
                        ),
                          
                          


                      ),
                    ),
                  ),
                //Auto Transfer ATS cattaan
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _auto_transfer_ats_catatanCtrl,
                            validator: (value) => _validateUsername(value, 'Auto Transfer ATS'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'catatan Auto Transfer ATS ',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.note_add_rounded ,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),
                //Auto Return PLN
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: auto_return_pln,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Auto Return PLN', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_FungsiTidak.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              auto_return_pln = newValue;
                            });
                          },
                        ),
                          
                          


                      ),
                    ),
                  ),
                //Auto Return PLN catatan
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _auto_return_pln_catatanCtrl,
                            validator: (value) => _validateUsername(value, 'Auto Return PLN'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'catatan Auto Return PLN ',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.note_add_rounded ,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),
                //Manual Start	
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: manual_start,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Manual Start', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_FungsiTidak.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              manual_start = newValue;
                            });
                          },
                        ),
                          
                          


                      ),
                    ),
                  ),
                // Manual Start	catatan
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _manual_start_catatanCtrl,
                            validator: (value) => _validateUsername(value, 'Manual Start'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'catatan Manual Start ',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.note_add_rounded ,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),
                //Alarm Panel
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: alarm_panel,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Alarm Panel', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_FungsiTidak.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              alarm_panel = newValue;
                            });
                          },
                        ),
                          
                          


                      ),
                    ),
                  ),
                //Alarm Panel catatan
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _alarm_panel_catatanCtrl,
                            validator: (value) => _validateUsername(value, 'Alarm Panel'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'catatan Alarm Panel ',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.note_add_rounded ,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),
           
                //5. Pengujian Operasional
                 Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          Text("5. Pengujian Operasional",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.red,
                            decorationStyle: TextDecorationStyle.wavy,
                            decorationThickness: 2.0,
                          ),
                          


                      ),
                    ),
                  ),
                ),
                //Tegangan R-S
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          
                          TextFormField(
                            readOnly: false,
                            controller: _tegangan_r_sCtrl,

                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),

                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*'),
                              ),
                            ],

                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Tegangan R-S wajib diisi';
                              }

                              if (double.tryParse(value) == null) {
                                return 'Masukkan angka yang valid';
                              }

                              return null;
                            },

                            minLines: 1,
                            maxLines: 1,

                            decoration: InputDecoration(
                              labelText: 'Tegangan R-S (Volt)',
                              hintText: 'Contoh: 75.5',

                              hintStyle: const TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16,
                              ),

                              filled: true,
                              fillColor: Colors.white,

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),

                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),

                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),

                              prefixIcon: const Icon(
                                Icons.inventory,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          )


                      ),
                    ),
                ),
                //Tegangan S-T
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          
                          TextFormField(
                            readOnly: false,
                            controller: _tegangan_s_tCtrl,

                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),

                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*'),
                              ),
                            ],

                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Tegangan S-T wajib diisi';
                              }

                              if (double.tryParse(value) == null) {
                                return 'Masukkan angka yang valid';
                              }

                              return null;
                            },

                            minLines: 1,
                            maxLines: 1,

                            decoration: InputDecoration(
                              labelText: 'Tegangan S-T (Volt)',
                              hintText: 'Contoh: 75.5',

                              hintStyle: const TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16,
                              ),

                              filled: true,
                              fillColor: Colors.white,

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),

                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),

                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),

                              prefixIcon: const Icon(
                                Icons.inventory,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          )


                      ),
                    ),
                ),
                //Tegangan T-R
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          
                          TextFormField(
                            readOnly: false,
                            controller: _tegangan_t_rCtrl,

                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),

                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*'),
                              ),
                            ],

                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Tegangan T-R wajib diisi';
                              }

                              if (double.tryParse(value) == null) {
                                return 'Masukkan angka yang valid';
                              }

                              return null;
                            },

                            minLines: 1,
                            maxLines: 1,

                            decoration: InputDecoration(
                              labelText: 'Tegangan T-R (Volt)',
                              hintText: 'Contoh: 75.5',

                              hintStyle: const TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16,
                              ),

                              filled: true,
                              fillColor: Colors.white,

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),

                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),

                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),

                              prefixIcon: const Icon(
                                Icons.inventory,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          )


                      ),
                    ),
                ),
                // Arus R
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          
                          TextFormField(
                            readOnly: false,
                            controller: _arus_rCtrl,

                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),

                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*'),
                              ),
                            ],

                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Arus R wajib diisi';
                              }

                              if (double.tryParse(value) == null) {
                                return 'Masukkan angka yang valid';
                              }

                              return null;
                            },

                            minLines: 1,
                            maxLines: 1,

                            decoration: InputDecoration(
                              labelText: 'Arus R (Ampere)',
                              hintText: 'Contoh: 75.5',

                              hintStyle: const TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16,
                              ),

                              filled: true,
                              fillColor: Colors.white,

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),

                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),

                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),

                              prefixIcon: const Icon(
                                Icons.inventory,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          )


                      ),
                    ),
                ),
                //Arus S
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          
                          TextFormField(
                            readOnly: false,
                            controller: _arus_sCtrl,

                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),

                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*'),
                              ),
                            ],

                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Arus S wajib diisi';
                              }

                              if (double.tryParse(value) == null) {
                                return 'Masukkan angka yang valid';
                              }

                              return null;
                            },

                            minLines: 1,
                            maxLines: 1,

                            decoration: InputDecoration(
                              labelText: 'Arus S (Ampere)',
                              hintText: 'Contoh: 75.5',

                              hintStyle: const TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16,
                              ),

                              filled: true,
                              fillColor: Colors.white,

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),

                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),

                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),

                              prefixIcon: const Icon(
                                Icons.inventory,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          )


                      ),
                    ),
                ),
                //Arus T
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          
                          TextFormField(
                            readOnly: false,
                            controller: _arus_tCtrl,

                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),

                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*'),
                              ),
                            ],

                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Arus T wajib diisi';
                              }

                              if (double.tryParse(value) == null) {
                                return 'Masukkan angka yang valid';
                              }

                              return null;
                            },

                            minLines: 1,
                            maxLines: 1,

                            decoration: InputDecoration(
                              labelText: 'Arus T (Ampere)',
                              hintText: 'Contoh: 75.5',

                              hintStyle: const TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16,
                              ),

                              filled: true,
                              fillColor: Colors.white,

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),

                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),

                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),

                              prefixIcon: const Icon(
                                Icons.inventory,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          )


                      ),
                    ),
                ),
                //Frekuensi
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          
                          TextFormField(
                            readOnly: false,
                            controller: _frekuensiCtrl,

                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),

                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*'),
                              ),
                            ],

                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Frekuensi wajib diisi';
                              }

                              if (double.tryParse(value) == null) {
                                return 'Masukkan angka yang valid';
                              }

                              return null;
                            },

                            minLines: 1,
                            maxLines: 1,

                            decoration: InputDecoration(
                              labelText: 'Frekuensi (Hz)',
                              hintText: 'Contoh: 50.0',

                              hintStyle: const TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16,
                              ),

                              filled: true,
                              fillColor: Colors.white,

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),

                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),

                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),

                              prefixIcon: const Icon(
                                Icons.inventory,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          )


                      ),
                    ),
                ),
                //Faktor Daya
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          
                          TextFormField(
                            readOnly: false,
                            controller: _faktor_dayaCtrl,

                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),

                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*'),
                              ),
                            ],

                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Faktor daya wajib diisi';
                              }

                              if (double.tryParse(value) == null) {
                                return 'Masukkan angka yang valid';
                              }

                              return null;
                            },

                            minLines: 1,
                            maxLines: 1,

                            decoration: InputDecoration(
                              labelText: 'Faktor Daya',
                              hintText: 'Contoh: 0.8',

                              hintStyle: const TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16,
                              ),

                              filled: true,
                              fillColor: Colors.white,

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),

                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),

                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),

                              prefixIcon: const Icon(
                                Icons.inventory,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          )


                      ),
                    ),
                ),
                //Beban	
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          
                          TextFormField(
                            readOnly: false,
                            controller: _bebanCtrl,

                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),

                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*'),
                              ),
                            ],

                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Beban wajib diisi';
                              }

                              if (double.tryParse(value) == null) {
                                return 'Masukkan angka yang valid';
                              }

                              return null;
                            },

                            minLines: 1,
                            maxLines: 1,

                            decoration: InputDecoration(
                              labelText: 'Beban (%)',
                              hintText: 'Contoh: 100',

                              hintStyle: const TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16,
                              ),

                              filled: true,
                              fillColor: Colors.white,

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),

                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),

                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),

                              prefixIcon: const Icon(
                                Icons.inventory,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          )


                      ),
                    ),
                ),
                //Lama Running Test
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          
                          TextFormField(
                            readOnly: false,
                            controller: _lama_running_testCtrl,

                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),

                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*'),
                              ),
                            ],

                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Lama Running Test wajib diisi';
                              }

                              if (double.tryParse(value) == null) {
                                return 'Masukkan angka yang valid';
                              }

                              return null;
                            },

                            minLines: 1,
                            maxLines: 1,

                            decoration: InputDecoration(
                              labelText: 'Lama Running Test (Menit)',
                              hintText: 'Contoh: 100',

                              hintStyle: const TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16,
                              ),

                              filled: true,
                              fillColor: Colors.white,

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),

                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),

                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),

                              prefixIcon: const Icon(
                                Icons.inventory,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          )


                      ),
                    ),
                ),
 
                //C. Tindakan Preventive

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          Text("C. Tindakan Preventive",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.red,
                            decorationStyle: TextDecorationStyle.wavy,
                            decorationThickness: 2.0,
                          ),
                          


                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          Text("Checklist pekerjaan yang dilakukan:",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.red,
                            decorationStyle: TextDecorationStyle.wavy,
                            decorationThickness: 2.0,
                          ),
                          


                      ),
                    ),
                  ),
                ),                
                //Membersihkan unit
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                        
                          CheckboxListTile(
                            title: const Text('Bersihkan Unit'),
                            value: bersihkan_unit,
                            onChanged: (value) {
                              setState(() {
                                bersihkan_unit = value ?? false;
                              });
                            },
                          ),

                    ),
                  ),
                ),                
                //Membersihkan radiator
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                        
                          CheckboxListTile(
                            title: const Text('Bersihkan Radiator'),
                            value: bersihkan_radiator,
                            onChanged: (value) {
                              setState(() {
                                bersihkan_radiator = value ?? false;
                              });
                            },
                          ),

                    ),
                  ),
                ),                
                //Membersihkan filter udara
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                        
                          CheckboxListTile(
                            title: const Text('Bersihkan Filter Udara'),
                            value: bersihkan_filter_udara,
                            onChanged: (value) {
                              setState(() {
                                bersihkan_filter_udara = value ?? false;
                              });
                            },
                          ),

                    ),
                  ),
                ),
                //Mengencangkan terminal listrik
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                        
                          CheckboxListTile(
                            title: const Text('Kencangkan Terminal Listrik'),
                            value: kencangkan_terminal_listrik,
                            onChanged: (value) {
                              setState(() {
                                kencangkan_terminal_listrik = value ?? false;
                              });
                            },
                          ),

                    ),
                  ),
                ),                
                // Mengencangkan baut
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                        
                          CheckboxListTile(
                            title: const Text('Kencangkan Baut'),
                            value: kencangkan_baut,
                            onChanged: (value) {
                              setState(() {
                                kencangkan_baut = value ?? false;
                              });
                            },
                          ),

                    ),
                  ),
                ),
                //Menambah oli
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                        
                          CheckboxListTile(
                            title: const Text('Tambah Oli'),
                            value: tambah_oli,
                            onChanged: (value) {
                              setState(() {
                                tambah_oli = value ?? false;
                              });
                            },
                          ),

                    ),
                  ),
                ),
                //Menambah coolant
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                        
                          CheckboxListTile(
                            title: const Text('Tambah Coolant'),
                            value: tambah_coolant,
                            onChanged: (value) {
                              setState(() {
                                tambah_coolant = value ?? false;
                              });
                            },
                          ),

                    ),
                  ),
                ),
                //Mengisi solar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                        
                          CheckboxListTile(
                            title: const Text('Isi Solar'),
                            value: isi_solar,
                            onChanged: (value) {
                              setState(() {
                                isi_solar = value ?? false;
                              });
                            },
                          ),

                    ),
                  ),
                ),
                //Menguji ATS
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                        
                          CheckboxListTile(
                            title: const Text('Uji ATS'),
                            value: uji_ats,
                            onChanged: (value) {
                              setState(() {
                                uji_ats = value ?? false;
                              });
                            },
                          ),

                    ),
                  ),
                ),                                
                //Menguji AMF
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                        
                          CheckboxListTile(
                            title: const Text('Uji AMF'),
                            value: uji_amf,
                            onChanged: (value) {
                              setState(() {
                                uji_amf = value ?? false;
                              });
                            },
                          ),

                    ),
                  ),
                ),                                                
                //Running test tanpa beban
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                        
                          CheckboxListTile(
                            title: const Text('Running Test Tanpa Beban'),
                            value: running_test_tanpa_beban,
                            onChanged: (value) {
                              setState(() {
                                running_test_tanpa_beban = value ?? false;
                              });
                            },
                          ),

                    ),
                  ),
                ),                                                                
                // Running test berbeban
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                        
                          CheckboxListTile(
                            title: const Text('Running Test Berbeban'),
                            value: running_test_berbeban,
                            onChanged: (value) {
                              setState(() {
                                running_test_berbeban = value ?? false;
                              });
                            },
                          ),

                    ),
                  ),
                ),                                                                
                //Dokumentasi Digital
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          Text("D. Dokumentasi Digital",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.red,
                            decorationStyle: TextDecorationStyle.wavy,
                            decorationThickness: 2.0,
                          ),
                          


                      ),
                    ),
                  ),
                ),
                
                //foto sebelum
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                        GestureDetector(
                          onTap: _showImagePicker,
                          child: Container(
                            height: 220,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Colors.grey.shade400),
                            ),
                            child: selectedImage == null
                              ? const Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.add_a_photo, size: 40),
                                      SizedBox(height: 8),
                                      Text("Tap untuk upload foto"),
                                    ],
                                  ),
                              )
                              : ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Image.file(
                                    selectedImage!,
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                  ),
                                ),
                              ),
                        ),
                      ),
                    ),
                ),
                //foto sesudah
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                        GestureDetector(
                          onTap: _showImagePicker2,
                          child: Container(
                            height: 220,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Colors.grey.shade400),
                            ),
                            child: selectedImage2 == null
                              ? const Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.add_a_photo, size: 40),
                                      SizedBox(height: 8),
                                      Text("Tap untuk upload foto"),
                                    ],
                                  ),
                              )
                              : ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Image.file(
                                    selectedImage2!,
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                  ),
                                ),
                              ),
                        ),
                      ),
                    ),
                ),
                //foto temuan
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                        GestureDetector(
                          onTap: _showImagePickerTemuan,
                          child: Container(
                            height: 220,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Colors.grey.shade400),
                            ),
                            child: selectedImageTemuan == null
                              ? const Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.add_a_photo, size: 40),
                                      SizedBox(height: 8),
                                      Text("Tap untuk upload foto"),
                                    ],
                                  ),
                              )
                              : ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Image.file(
                                    selectedImageTemuan!,
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                  ),
                                ),
                              ),
                        ),
                      ),
                    ),
                ),

                //E. Temuan Jenis Temuan
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          Text("E. Temuan Jenis Temuan",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.red,
                            decorationStyle: TextDecorationStyle.wavy,
                            decorationThickness: 2.0,
                          ),
                          


                      ),
                    ),
                  ),
                ),
                //Jenis Temuan
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: jenis_temuan,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Jenis Temuan', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_JenisTemuan.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              jenis_temuan = newValue;
                            });
                          },
                        ),
                          
                          


                      ),
                    ),
                  ),
                //deskripsi_temuan
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: false,
                            // initialValue: "${nama_barang}",
                            controller: _deskripsi_temuanCtrl,
                            validator: (value) => _validateUsername(value, 'Deskripsi Temuan'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'Deskripsi Temuan',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.note_add_rounded ,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),
           

                //F. Tindak Lanjut
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          Text("F. Tindak Lanjut",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.red,
                            decorationStyle: TextDecorationStyle.wavy,
                            decorationThickness: 2.0,
                          ),
                          


                      ),
                    ),
                  ),
                ),
                //tindak_lanjut_temuan
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: tindak_lanjut_temuan,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Tindak Lanjut Temuan', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_TindakLanjut.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              tindak_lanjut_temuan = newValue;
                            });
                          },
                        ),
                          
                          


                      ),
                    ),
                  ),
                //Rekomendasi
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: true,
                            // initialValue: "${nama_barang}",
                            controller: _target_penyelesaianCtrl,
                            // validator: (value) => _validateUsername(value, 'Target Penyelesaian'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'Target Penyelesaian',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.inventory,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),
               
                //G. Kesimpulan

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          Text("G. Kesimpulan",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.red,
                            decorationStyle: TextDecorationStyle.wavy,
                            decorationThickness: 2.0,
                          ),
                          


                      ),
                    ),
                  ),
                ),
                //kesimpulan_flag
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: DropdownButtonFormField<String>(
                          value: kesimpulan_flag,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Tindak Lanjut Temuan', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_Kesimpulan.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              kesimpulan_flag = newValue;
                            });
                          },
                        ),
                          
                          


                      ),
                    ),
                  ),
                //rekomendasi
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                          TextFormField(
                            readOnly: true,
                            // initialValue: "${nama_barang}",
                            controller: _rekomendasiCtrl,
                            // validator: (value) => _validateUsername(value, 'Rekomendasi'),
                             keyboardType: TextInputType.multiline, // Memungkinkan tombol enter untuk baris baru
                             minLines: 3, // Mengatur tinggi awal menjadi 3 baris
                              maxLines: 3, //
                            decoration: InputDecoration(
                              labelText: 'Rekomendadi',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 134, 5, 151),
                                fontSize: 16
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: const BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.inventory,
                                color: Color.fromARGB(255, 134, 5, 151),
                              ),
                            ),
                          ),
                      ),
                    ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8.0),
                  child: 
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15), // Shadow color
                              blurRadius: 20, // Softness of the shadow
                              offset: Offset(-4, 16), // Position of the shadow
                            ),
                          ],
                        ),
                        child: 
                         ElevatedButton(
                          onPressed: _submit,
                          child: const Text("SIMPAN"),
                        ),
                      ),
                    ),
                ),
               
              ],
            )
          ),

      )
    );
  }
}