import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_fonts/google_fonts.dart';
// import 'package:sim_pel/provider/permintaan_perbaikan_provider.dart';
// import 'package:sim_pel/provider/permintaan_perbaikan.dart';
// import 'dart:io';
// import '../../services/image_service.dart';
import 'package:simpel_admin/helper/get_helper.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

// import 'package:provider/provider.dart';
// import 'dart:convert';

// import 'package:http/http.dart' as http;

class PermintaanPerbaikan extends StatefulWidget{
  const PermintaanPerbaikan({super.key});
  // String _username  = "";
  @override
   _PermintaanPerbaikanWidgetState createState() =>  _PermintaanPerbaikanWidgetState();
  
}

class _PermintaanPerbaikanWidgetState extends State<PermintaanPerbaikan>{
  var username;
  var  id_user;
  var  kode_ruang;
      List _get = [];
      var response;

  // var listPermintaanPerbaikan;
  // ScrollController _controller;
  // Future<List<Post>> postsFuture = getPosts();
  // static Future<List<Post>> getPosts() async {
  //   var url = Uri.parse("https://siimut.rsudprambanan.com/sim_pel/api/list_permintaan_perbaikan_open.php");
  //   final response = await http.get(url, headers: {"Content-Type": "application/json"});
  //   final List body = json.decode(response.body);
  //   return body.map((e) => Post.fromJson(e)).toList();
  // }

  
   @override
  void initState() {
    super.initState();
    _sesionLogin(); // Panggil fungsi load saat inisialisasi
    print("cek ulang");
      _getData();
  }

//method untuk merequest/mengambil data dari internet


    Future _getData() async {
        setState(() => _isLoading = true);
        try {
        response = await http.post(
                  Uri.parse("https://siimut.rsudprambanan.com/sim_pel/api/list_permintaan_perbaikan_open.php"),
                   body: (jsonEncode({'id_user': 'id'})),
         );

        if (response.statusCode == 200) {
            final data = jsonDecode(response.body);
            setState(() {
                _get = data;
                _isLoading = false;
            });
          } else {
            setState(() => _isLoading = false);
          }
        } catch (e) {
          print(e);
          setState(() => _isLoading = false);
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


    });
  }


Future<void> _submit(String kd_permintaan_perbaikan) async {
  //  print("cek simpan");
  //  print(kd_permintaan_perbaikan);
   _getData();
  }

Future<void> _submit_update(kd_permintaan_perbaikan) async {
    /*// if(_formKey.currentState?.validate() ?? false) {*/
      // Process data.
      var response;
      final url = 'https://siimut.rsudprambanan.com/sim_pel/api/update_permitaan_perbaikan_post.php';
// print("cek kd");
// print(kd_permintaan_perbaikan);       
      response = await http.post(
                  Uri.parse(url),
                  // headers: {'Content-Type': 'application/json'},
                   body: jsonEncode(
                    {
                      'id_user_respon_post': id_user,
                      'kd_permintaan_perbaikan': kd_permintaan_perbaikan
                      }
                    ),
                   );


    var result;
     result = await json.decode(response.body);
     _getData();
     setState(() {print("load");});
// print(result);
// print("cek update");     
    //if (response.statusCode == 200 && result['status'] == 'success') {
      // ScaffoldMessenger.of(context).showSnackBar(
      //                 const SnackBar(content: Text('SIMPAN BERHASIL')),
      //           );
      //setState(() {print("load");});
         
    //} else {
      // ScaffoldMessenger.of(context).showSnackBar(
      //                 const SnackBar(content: Text('SIMPAN GAGAL')),
      //           );
    //}

    // }
  }

  // ===================== MODERN UI =====================

  // Warna tema modern
  static const Color _primaryColor = Color(0xFF6C63FF);
  static const Color _accentColor = Color(0xFFFF6584);
  static const Color _surfaceColor = Color(0xFFF8F9FE);
  static const Color _cardColor = Colors.white;
  static const Color _textPrimary = Color(0xFF2D3142);
  static const Color _textSecondary = Color(0xFF9C9EB9);
  bool _isLoading = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: _surfaceColor,
        appBar: _buildModernAppBar(),
        body: RefreshIndicator(
          onRefresh: _getData,
          color: _primaryColor,
          child: _isLoading
              ? _buildLoadingState()
              : _get.isEmpty
                  ? _buildEmptyState()
                  : _buildModernList(),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildModernAppBar() {
    return PreferredSize(
      preferredSize: const Size.fromHeight(100),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [_primaryColor, Color(0xFF8B83FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0x336C63FF),
              blurRadius: 20,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.only(
            top: MediaQuery.of(context).padding.top + 8,
            left: 20,
            right: 20,
            bottom: 20,
          ),
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_rounded,
                      color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Permintaan Perbaikan",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${_get.length} permintaan tersedia",
                      style: GoogleFonts.poppins(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  icon: const Icon(Icons.refresh_rounded,
                      color: Colors.white),
                  onPressed: _getData,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 50,
            height: 50,
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(_primaryColor),
              strokeWidth: 3,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            "Memuat data...",
            style: GoogleFonts.poppins(
              color: _textSecondary,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.inbox_rounded,
            size: 80,
            color: _textSecondary.withOpacity(0.4),
          ),
          const SizedBox(height: 16),
          Text(
            "Belum ada permintaan",
            style: GoogleFonts.poppins(
              color: _textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Semua permintaan akan muncul di sini",
            style: GoogleFonts.poppins(
              color: _textSecondary,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernList() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
      physics: const BouncingScrollPhysics(),
      itemCount: _get.length,
      itemBuilder: (context, index) {
        return _buildModernCard(index);
      },
    );
  }

  Widget _buildModernCard(int index) {
    final item = _get[index];
    final namaBarang = item['nama_barang_lokasi'] ?? 'No Item';
    final keluhan = item['keluhan'] ?? 'No Keluhan';
    final namaFile = item['nama_file'] ?? '';
    final imageUrl =
        "https://siimut.rsudprambanan.com/sim_pel/assets/image/$namaFile";
    final hasImage = namaFile.isNotEmpty;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: GestureDetector(
        onTap: () => _submit_update(item['kd_permintaan_perbaikan']),
        child: Container(
          decoration: BoxDecoration(
            color: _cardColor,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: _primaryColor.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // --- Image ---
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                child: Container(
                  height: 180,
                  color: _surfaceColor,
                  child: hasImage
                      ? Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.network(
                              imageUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  _buildImagePlaceholder(),
                              loadingBuilder:
                                  (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return Center(
                                  child: SizedBox(
                                    width: 30,
                                    height: 30,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.5,
                                      valueColor:
                                          AlwaysStoppedAnimation<Color>(
                                              _primaryColor.withOpacity(0.3)),
                                    ),
                                  ),
                                );
                              },
                            ),
                            // Gradient overlay
                            Positioned(
                              bottom: 0,
                              left: 0,
                              right: 0,
                              height: 60,
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withOpacity(0.4),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        )
                      : _buildImagePlaceholder(),
                ),
              ),
              // --- Content ---
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Nama Barang
                    Text(
                      namaBarang,
                      style: GoogleFonts.poppins(
                        color: _textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    // Keluhan
                    Text(
                      keluhan,
                      style: GoogleFonts.poppins(
                        color: _textSecondary,
                        fontSize: 13,
                        height: 1.5,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 14),
                    // Bottom row: status chip + arrow
                    Row(
                      children: [
                        _buildStatusChip("Menunggu"),
                        const Spacer(),
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [_primaryColor, Color(0xFF8B83FF)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: _primaryColor.withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ],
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

  Widget _buildStatusChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3E0),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: const Color(0xFFFFE0B2),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFFFF9800),
              boxShadow: [
                BoxShadow(
                  color: Color(0x33FF9800),
                  blurRadius: 4,
                  offset: Offset(0, 1),
                ),
              ],
            ),
          ),
          const SizedBox(width: 7),
          Text(
            label,
            style: GoogleFonts.poppins(
              color: const Color(0xFFE65100),
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            _surfaceColor,
            _primaryColor.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: _primaryColor.withOpacity(0.08),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.image_search_rounded,
              size: 24,
              color: _primaryColor.withOpacity(0.3),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Tidak ada gambar",
            style: GoogleFonts.poppins(
              color: _textSecondary.withOpacity(0.5),
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}