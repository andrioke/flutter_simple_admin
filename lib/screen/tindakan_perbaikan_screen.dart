import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:intl/intl.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:simpel_admin/screen/dashboard.dart';
// import 'package:image_picker/image_picker.dart';

class TindakanPerbaikan extends StatefulWidget{
  final dynamic dataValue;
  // final String message;

  TindakanPerbaikan({required this.dataValue});

  // const TindakanPerbaikan({super.key});
  // const TindakanPerbaikan({Key? key, required this.dataValue}) : super(key: key);
  // String _username  = "";
  @override
   _TindakanPerbaikanWidgetState createState() =>  _TindakanPerbaikanWidgetState(); 
}

class _TindakanPerbaikanWidgetState extends State<TindakanPerbaikan>{
  
  final _formKey = GlobalKey<FormState>();
  final _namaBarangCtrl = TextEditingController();
  final _keluhanCtrl = TextEditingController();
  final _merkTypeCtrl = TextEditingController();
  final _noSeriCtrl = TextEditingController();
  final _tindakanPerbaikanCtrl = TextEditingController();
  final _jamMulaiCtrl = TextEditingController();
  final _jamSelesaiCtrl = TextEditingController();

  String _base64Image = '';
  final ImagePicker _picker = ImagePicker();
  File? _image;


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
  
  // String _base64Image = '';

  final String kd_permintaan_perbaikan="-";
  List<String> list_status = ['Masih_Garansi','Belum_Selesai','Selesai'];
    String itemSatusKerjaan = 'Belum_Selesai';

    List<String> list_jenis_tindakan_belum_selesai = ['-','Butuh suku cadang','Butuh menghubungi penyedia jasa untuk cek service','Rusak Tidak dapat diperbaiki rekomendasi usul hapus'];
    String item_jenis_tindakan_belum_selesai = '-';

      String? _selectedValue1;


    // String valued = '';




  @override
  void initState() {
     super.initState();
     _sesionLogin(); // Panggil fungsi load saat inisialisasi
     _get_data_perbaikan();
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
                  // var nama_barang = dataPerbaikan['dataPerbaikan']['nama_barang'];
                  // var keluhan = dataPerbaikan['dataPerbaikan']['keluhan'];
                  // var nama_file = dataPerbaikan['dataPerbaikan']['nama_file'];
                  
                  
                  // Map<String, dynamic> decodedJson = jsonDecode(datauser);
                  // 2. Ubah Map menjadi Object Model
                  // User user = User.fromJson(decodedJson);
                  // print('Nama: ${user.name}');
                  // print('Kota: ${user.address.city}');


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

  // Future<void> _convertToBase64() async {
  //   if (_image != null) {
  //     List<int> imageBytes = await   _image!.readAsBytes(); // Read bytes asynchronously
  //     setState(() {
  //       _base64Image = base64Encode(imageBytes); // Encode bytes to base64 string
  //     });
  //      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('base64 $_base64Image')));
  //     // print('Base64 Image String: $_base64Image');
  //   }
  //   }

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


Future<void> _submit() async {
    if(_formKey.currentState?.validate() ?? false) {
      // Process data.
      final nama_barang = _namaBarangCtrl.text.trim();
      final tindakan_perbaikan = _tindakanPerbaikanCtrl.text;
      final kd_permintaan_perbaikan = widget.dataValue;
      final jam_mulai = _jamMulaiCtrl.text;
      final jam_selesai = _jamSelesaiCtrl.text;
      var response;
      // _convertToBase64();
      if (_base64Image.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Please select an image first')));
      return;
    }
    // 'image': _base64Image,
    // 'image': 'iVBORw0KGgoAAAANSUhEUgAAABgAAAAYCAYAAADgdz34AAAABHNCSVQICAgIfAhkiAAAAAlwSFlzAAAApgAAAKYB3X3/OAAAABl0RVh0U29mdHdhcmUAd3d3Lmlua3NjYXBlLm9yZ5vuPBoAAANCSURBVEiJtZZPbBtFFMZ/M7ubXdtdb1xSFyeilBapySVU8h8OoFaooFSqiihIVIpQBKci6KEg9Q6H9kovIHoCIVQJJCKE1ENFjnAgcaSGC6rEnxBwA04Tx43t2FnvDAfjkNibxgHxnWb2e/u992bee7tCa00YFsffekFY+nUzFtjW0LrvjRXrCDIAaPLlW0nHL0SsZtVoaF98mLrx3pdhOqLtYPHChahZcYYO7KvPFxvRl5XPp1sN3adWiD1ZAqD6XYK1b/dvE5IWryTt2udLFedwc1+9kLp+vbbpoDh+6TklxBeAi9TL0taeWpdmZzQDry0AcO+jQ12RyohqqoYoo8RDwJrU+qXkjWtfi8Xxt58BdQuwQs9qC/afLwCw8tnQbqYAPsgxE1S6F3EAIXux2oQFKm0ihMsOF71dHYx+f3NND68ghCu1YIoePPQN1pGRABkJ6Bus96CutRZMydTl+TvuiRW1m3n0eDl0vRPcEysqdXn+jsQPsrHMquGeXEaY4Yk4wxWcY5V/9scqOMOVUFthatyTy8QyqwZ+kDURKoMWxNKr2EeqVKcTNOajqKoBgOE28U4tdQl5p5bwCw7BWquaZSzAPlwjlithJtp3pTImSqQRrb2Z8PHGigD4RZuNX6JYj6wj7O4TFLbCO/Mn/m8R+h6rYSUb3ekokRY6f/YukArN979jcW+V/S8g0eT/N3VN3kTqWbQ428m9/8k0P/1aIhF36PccEl6EhOcAUCrXKZXXWS3XKd2vc/TRBG9O5ELC17MmWubD2nKhUKZa26Ba2+D3P+4/MNCFwg59oWVeYhkzgN/JDR8deKBoD7Y+ljEjGZ0sosXVTvbc6RHirr2reNy1OXd6pJsQ+gqjk8VWFYmHrwBzW/n+uMPFiRwHB2I7ih8ciHFxIkd/3Omk5tCDV1t+2nNu5sxxpDFNx+huNhVT3/zMDz8usXC3ddaHBj1GHj/As08fwTS7Kt1HBTmyN29vdwAw+/wbwLVOJ3uAD1wi/dUH7Qei66PfyuRj4Ik9is+hglfbkbfR3cnZm7chlUWLdwmprtCohX4HUtlOcQjLYCu+fzGJH2QRKvP3UNz8bWk1qMxjGTOMThZ3kvgLI5AzFfo379UAAAAASUVORK5CYII=',
      final url = 'https://siimut.rsudprambanan.com/sim_pel/api/simpan_perbaikan.php';
      response = await http.post(
                  Uri.parse(url),
                  // headers: {'Content-Type': 'application/json'},
                   body: jsonEncode(
                    {
                      'id_user': id_user,
                      'kd_permintaan_perbaikan': kd_permintaan_perbaikan,
                      'tindakan_perbaikan' : tindakan_perbaikan,
                      'jam_mulai' : jam_mulai,
                      'jam_selesai' : jam_selesai,
                      'image': _base64Image,                      
                      'kd_status_perbaikan' : itemSatusKerjaan,
                      'name': 'uploaded_image_${DateTime.now().millisecondsSinceEpoch}.png',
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

//                 setState(() {
//                   _namaBarangCtrl.text = '';
//                   _namaBarangCtrl.text = '';
//                   selectedImage = null;
//        _namaBarangCtrl.clear();
//         _keluhanCtrl.clear();
//           _formKey.currentState?.reset();
//               _formKey.currentState!.reset();
// _namaBarangCtrl.clear();
//         _keluhanCtrl.clear();
//           dispose();
//       });
        //  _namaBarangCtrl.clear();
        // _keluhanCtrl.clear();
          // _formKey.currentState?.reset();
              // _formKey.currentState!.reset();
// _namaBarangCtrl.clear();
        // _keluhanCtrl.clear();
                // dispose();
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
      backgroundColor: const Color(0xFFF5F7FA),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // ========== MODERN HEADER WITH GRADIENT ==========
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF7C3AED), Color(0xFF4F46E5)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(32),
                    bottomRight: Radius.circular(32),
                  ),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 48),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                            onPressed: () => Navigator.pop(context),
                          ),
                          const Spacer(),
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: Colors.white.withOpacity(0.2),
                            child: const Icon(Icons.person, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Tindakan Perbaikan',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Halo, $username',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 28),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // ========== FORM CONTENT ==========
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- Section: Informasi Barang ---
                    _buildSectionLabel('Informasi Barang'),
                    const SizedBox(height: 8),
                    _buildCard(
                      child: Column(
                        children: [
                          _buildReadOnlyField(
                            controller: _namaBarangCtrl,
                            label: 'Nama Barang',
                            icon: Icons.inventory_2_outlined,
                            maxLines: 2,
                          ),
                          const SizedBox(height: 12),
                          _buildTextField(
                            controller: _merkTypeCtrl,
                            label: 'Merk / Type',
                            icon: Icons.label_outline,
                          ),
                          const SizedBox(height: 12),
                          _buildTextField(
                            controller: _noSeriCtrl,
                            label: 'No Seri',
                            icon: Icons.qr_code_rounded,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // --- Section: Keluhan ---
                    _buildSectionLabel('Keluhan'),
                    const SizedBox(height: 8),
                    _buildCard(
                      child: Column(
                        children: [
                          _buildReadOnlyField(
                            controller: _keluhanCtrl,
                            label: 'Keluhan',
                            icon: Icons.report_problem_outlined,
                            maxLines: 3,
                          ),
                          if (nama_file != null && nama_file.toString().isNotEmpty) ...[
                            const SizedBox(height: 12),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.grey.shade200),
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    color: Colors.grey.shade50,
                                    width: double.infinity,
                                    child: const Row(
                                      children: [
                                        Icon(Icons.image_outlined, size: 16, color: Colors.grey),
                                        SizedBox(width: 6),
                                        Text('Lampiran Gambar', style: TextStyle(fontSize: 12, color: Colors.grey)),
                                      ],
                                    ),
                                  ),
                                  Image.network(
                                    "https://siimut.rsudprambanan.com/sim_pel/assets/image/${nama_file}",
                                    fit: BoxFit.contain,
                                    width: double.infinity,
                                    height: 180,
                                    errorBuilder: (_, __, ___) => Container(
                                      height: 100,
                                      color: Colors.grey.shade100,
                                      child: const Center(child: Text('Gambar tidak tersedia', style: TextStyle(color: Colors.grey))),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // --- Section: Waktu Perbaikan ---
                    _buildSectionLabel('Waktu Perbaikan'),
                    const SizedBox(height: 8),
                    _buildCard(
                      child: Row(
                        children: [
                          Expanded(child: _buildTimePickerField(controller: _jamMulaiCtrl, label: 'Jam Mulai', icon: Icons.play_circle_outline)),
                          const SizedBox(width: 12),
                          Expanded(child: _buildTimePickerField(controller: _jamSelesaiCtrl, label: 'Jam Selesai', icon: Icons.stop_circle_outlined)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // --- Section: Tindakan Perbaikan ---
                    _buildSectionLabel('Tindakan Perbaikan'),
                    const SizedBox(height: 8),
                    _buildCard(
                      child: _buildTextField(
                        controller: _tindakanPerbaikanCtrl,
                        label: 'Deskripsi Tindakan',
                        icon: Icons.build_outlined,
                        maxLines: 4,
                        validator: true,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // --- Section: Status Perbaikan ---
                    _buildSectionLabel('Status Perbaikan'),
                    const SizedBox(height: 8),
                    _buildCard(
                      child: _buildDropdown(
                        value: itemSatusKerjaan,
                        items: list_status,
                        label: 'Pilih Status',
                        icon: Icons.assignment_turned_in_outlined,
                        onChanged: (value) {
                          setState(() => itemSatusKerjaan = value!);
                        },
                      ),
                    ),
                    if (itemSatusKerjaan == 'Belum_Selesai') ...[
                      const SizedBox(height: 12),
                      _buildCard(
                        child: _buildDropdown(
                          value: item_jenis_tindakan_belum_selesai,
                          items: list_jenis_tindakan_belum_selesai,
                          label: 'Jenis Tindakan',
                          icon: Icons.more_horiz_outlined,
                          onChanged: (value) {
                            setState(() => item_jenis_tindakan_belum_selesai = value!);
                          },
                        ),
                      ),
                    ],
                    const SizedBox(height: 20),

                    // --- Section: Upload Foto ---
                    _buildSectionLabel('Upload Foto Hasil'),
                    const SizedBox(height: 8),
                    _buildCard(
                      child: GestureDetector(
                        onTap: _showImagePicker,
                        child: Container(
                          height: 200,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: Colors.purple.shade200,
                              width: 1.5,
                              strokeAlign: BorderSide.strokeAlignInside,
                            ),
                          ),
                          child: selectedImage == null
                              ? Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color: Colors.purple.shade50,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(Icons.camera_alt_rounded, size: 36, color: Colors.purple.shade300),
                                    ),
                                    const SizedBox(height: 12),
                                    Text('Tap untuk upload foto', style: TextStyle(fontSize: 15, color: Colors.grey.shade600, fontWeight: FontWeight.w500)),
                                    const SizedBox(height: 4),
                                    Text('Ambil dari kamera atau galeri', style: TextStyle(fontSize: 12, color: Colors.grey.shade400)),
                                  ],
                                )
                              : Stack(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(16),
                                      child: Image.file(selectedImage!, fit: BoxFit.cover, width: double.infinity, height: 200),
                                    ),
                                    Positioned(
                                      top: 8,
                                      right: 8,
                                      child: Container(
                                        decoration: const BoxDecoration(color: Colors.black54, shape: BoxShape.circle),
                                        child: IconButton(
                                          icon: const Icon(Icons.close, color: Colors.white, size: 20),
                                          onPressed: () => setState(() { selectedImage = null; _image = null; _base64Image = ''; }),
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 8,
                                      right: 8,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(20)),
                                        child: const Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(Icons.check_circle, color: Colors.greenAccent, size: 16),
                                            SizedBox(width: 4),
                                            Text('Foto terpilih', style: TextStyle(color: Colors.white, fontSize: 12)),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),

                    // --- SUBMIT BUTTON ---
                    Container(
                      width: double.infinity,
                      height: 56,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF7C3AED), Color(0xFF4F46E5)],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF7C3AED).withOpacity(0.4),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.save_rounded, color: Colors.white),
                            SizedBox(width: 8),
                            Text('SIMPAN', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ========== HELPER WIDGETS ==========

  Widget _buildSectionLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: Color(0xFF374151),
          letterSpacing: 0.3,
        ),
      ),
    );
  }

  Widget _buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildReadOnlyField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
  }) {
    return Theme(
      data: Theme.of(context).copyWith(
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey.shade50,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade200),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade200),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.purple.shade300, width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
      child: TextFormField(
        controller: controller,
        readOnly: true,
        maxLines: maxLines,
        minLines: maxLines > 1 ? 1 : 1,
        style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Color(0xFF6B7280), fontSize: 14),
          prefixIcon: Icon(icon, size: 22, color: Colors.purple.shade300),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
    bool validator = false,
  }) {
    return Theme(
      data: Theme.of(context).copyWith(
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey.shade50,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade200),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade200),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.purple.shade300, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.redAccent),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        minLines: 1,
        style: const TextStyle(fontSize: 14, color: Color(0xFF1F2937)),
        validator: validator ? (value) => _validateUsername(value, label) : null,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Color(0xFF6B7280), fontSize: 14),
          prefixIcon: Icon(icon, size: 22, color: Colors.purple.shade300),
        ),
      ),
    );
  }

  Widget _buildTimePickerField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return Theme(
      data: Theme.of(context).copyWith(
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey.shade50,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade200),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade200),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.purple.shade300, width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
      child: TextFormField(
        controller: controller,
        readOnly: true,
        style: const TextStyle(fontSize: 14, color: Color(0xFF1F2937)),
        onTap: () async {
          TimeOfDay? pickedTime = await showTimePicker(
            context: context,
            initialTime: TimeOfDay.now(),
            builder: (context, child) {
              return MediaQuery(
                data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
                child: child ?? Container(),
              );
            },
          );
          if (pickedTime != null) {
            setState(() {
              controller.text = "${pickedTime.hour.toString().padLeft(2, '0')}:${pickedTime.minute.toString().padLeft(2, '0')}:00";
            });
          }
        },
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Color(0xFF6B7280), fontSize: 14),
          prefixIcon: Icon(icon, size: 22, color: Colors.purple.shade300),
          suffixIcon: Icon(Icons.access_time_rounded, size: 18, color: Colors.grey.shade400),
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String value,
    required List<String> items,
    required String label,
    required IconData icon,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: Icon(Icons.keyboard_arrow_down_rounded, color: Colors.purple.shade300),
          hint: Row(
            children: [
              Icon(icon, size: 22, color: Colors.purple.shade300),
              const SizedBox(width: 12),
              Text(label, style: const TextStyle(color: Color(0xFF6B7280), fontSize: 14)),
            ],
          ),
          items: items.map((item) {
            return DropdownMenuItem(
              value: item,
              child: Padding(
                padding: const EdgeInsets.only(left: 34),
                child: Text(item, style: const TextStyle(color: Color(0xFF1F2937), fontSize: 14)),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}