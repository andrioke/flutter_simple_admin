import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:simpel_admin/screen/mapping_user_multi_screen.dart';

class ListMappingUserMulti extends StatefulWidget {
  const ListMappingUserMulti({super.key});
  @override
  _ListMappingUserMultiWidgetState createState() =>
      _ListMappingUserMultiWidgetState();
}

class _ListMappingUserMultiWidgetState extends State<ListMappingUserMulti> {
  var username;
  var id_user;
  var kode_ruang;
  List _get = [];
  var response;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _sesionLogin();
    _getData();
  }

  Future _getData() async {
    setState(() => _isLoading = true);
    try {
      response = await http.post(
        Uri.parse(
            "https://siimut.rsudprambanan.com/sim_pel/api/list_permintaan_perbaikan_user1.php"),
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
      username = prefs.getString('nama_user') ?? 'Tidak ada data User';
      id_user = prefs.getString('id_user') ?? 'Tidak ada data User';
      kode_ruang = prefs.getString('kode_ruang') ?? 'Tidak ada data User';
    });
  }

  Future<void> _submit(String kd_permintaan_perbaikan) async {
    print("cek simpan");
    print(kd_permintaan_perbaikan);
    _getData();
  }

  Future<void> _submit_update(kd_permintaan_perbaikan) async {
    var response;
    final url =
        'https://siimut.rsudprambanan.com/sim_pel/api/simpan_user1_permintaan_perbaikan.php';
    response = await http.post(
      Uri.parse(url),
      body: jsonEncode({
        'id_user': id_user,
        'kd_permintaan_perbaikan': kd_permintaan_perbaikan
      }),
    );

    var result = await json.decode(response.body);
    _getData();
    setState(() {});
  }

  // ===================== MODERN UI =====================

  static const Color _primaryColor = Color(0xFF6C63FF);
  static const Color _accentColor = Color(0xFFFF6584);
  static const Color _surfaceColor = Color(0xFFF8F9FE);
  static const Color _cardColor = Colors.white;
  static const Color _textPrimary = Color(0xFF2D3142);
  static const Color _textSecondary = Color(0xFF9C9EB9);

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
                      "Penugasan Tim Pelaksana",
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
    final namaBarang = item['nama_barang'] ?? 'No Item';
    final keluhan = item['keluhan'] ?? 'No Keluhan';
    final namaFile = item['nama_file'] ?? '';
    final imageUrl =
        "https://siimut.rsudprambanan.com/sim_pel/assets/image/$namaFile";
    final hasImage = namaFile.isNotEmpty;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MappingUserMultiScreen(
                dataValue:
                    "${item['kd_permintaan_perbaikan']}",
              ),
            ),
          );
          _getData();
        },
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
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // --- Left accent bar ---
                Container(
                  width: 6,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [_primaryColor, _accentColor],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      bottomLeft: Radius.circular(20),
                    ),
                  ),
                ),
                // --- Image ---
                if (hasImage)
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(14),
                      bottomLeft: Radius.circular(14),
                    ),
                    child: Container(
                      width: 100,
                      color: _surfaceColor,
                      child: Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            _buildImagePlaceholder(),
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Center(
                            child: SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(
                                        _primaryColor.withOpacity(0.3)),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  )
                else
                  Container(
                    width: 100,
                    decoration: BoxDecoration(
                      color: _surfaceColor,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(14),
                        bottomLeft: Radius.circular(14),
                      ),
                    ),
                    child: _buildImagePlaceholder(),
                  ),
                // --- Content ---
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 16, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Nama Barang
                        Text(
                          namaBarang,
                          style: GoogleFonts.poppins(
                            color: _textPrimary,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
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
                            height: 1.4,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 12),
                        // Bottom row: status chip + arrow
                        Row(
                          children: [
                            _buildStatusChip("Menunggu"),
                            const Spacer(),
                            Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color: _primaryColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.arrow_forward_rounded,
                                color: _primaryColor,
                                size: 16,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3E0),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFFFF9800),
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: GoogleFonts.poppins(
              color: const Color(0xFFE65100),
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.image_outlined,
          size: 32,
          color: _textSecondary.withOpacity(0.4),
        ),
        const SizedBox(height: 4),
        Text(
          "No Image",
          style: GoogleFonts.poppins(
            color: _textSecondary.withOpacity(0.4),
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}