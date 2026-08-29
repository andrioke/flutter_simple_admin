import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; 
import 'package:dropdown_button2/dropdown_button2.dart';


class Pemeliharaan extends StatefulWidget{
  // const Pemeliharaan({super.key});
  final dynamic dataValue;
  // final String message;

    Pemeliharaan({required this.dataValue});


  
  @override
   _PemeliharaanWidgetState createState() =>  _PemeliharaanWidgetState(); 
}

class _PemeliharaanWidgetState extends State<Pemeliharaan>{
  final _formKey = GlobalKey<FormState>();
  TextEditingController _tanggalController = TextEditingController();
  TextEditingController _pelaporController = TextEditingController();
  TextEditingController _engineerController = TextEditingController();
  TextEditingController _namaAlatController = TextEditingController();
  TextEditingController _merkController = TextEditingController();
  TextEditingController _tipeController = TextEditingController();
  TextEditingController _serialNumberController = TextEditingController();
  TextEditingController _instalasiController = TextEditingController();
  TextEditingController _ruangController = TextEditingController();


  TextEditingController _alatDiKlaibrasiController = TextEditingController();
  TextEditingController _jenisStandartKalibrasiController = TextEditingController();
  TextEditingController _nilaiStandartKalibrasiController = TextEditingController();
  TextEditingController _hasilKalibrasiController = TextEditingController();


  List<String> list_kegiatan = ['Preventif', 'Koreksi'];
  String itemKegiatan = 'Preventif';

  List<String> list_YaTidak = ['Ya', 'Tidak'];
  // String itemHandHygiene = 'Tidak';
  // String itemAlatPelindungDiri = 'Tidak';
  // String itemSiapAlatBahanKerja = 'Tidak';
  // String itemOperasiAlatKalibrasi = 'Tidak';
  // String itemOperasiAlat = 'Tidak';
  // String itemKtd = 'Tidak';
  String? itemHandHygiene;
  String? itemAlatPelindungDiri;
  String? itemSiapAlatBahanKerja;
  String? itemOperasiAlatKalibrasi;
  String? itemOperasiAlat;
  String? itemKtd;

  // String? _selectedItem;
  // final List<String> _items = ['Apple', 'Banana', 'Cherry', 'Date'];

  @override
  void initState() {
    super.initState();
    // 2. Set nilai awal ke hari ini saat aplikasi dimuat
    String today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    _tanggalController.text = today;
  }


  @override
  Widget build(BuildContext context) {
   return Scaffold(
    backgroundColor: Colors.white,
      body : SingleChildScrollView(
        // padding: const EdgeInsets.only(bottom: 20.0),
        padding: EdgeInsets.all(20),       
        child: 
          Form(
            key: _formKey,
            child: Column(              
              mainAxisAlignment: MainAxisAlignment.spaceEvenly, //
              children:  [
                Row(
                  children: [
                    Expanded(
                      //  padding: EdgeInsets.all(16.0), //
                        // height: 16,
                        child: Text("INSTALASI PEMELIHARAAN SARANA DAN PRASARANA",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.red,
                            decorationStyle: TextDecorationStyle.wavy,
                            decorationThickness: 2.0,
                          ),
                        ),
                      ),                    
                  ],
                ),

                Row(
                  children: [                    
                    Expanded(
                      // padding: EdgeInsets.all(16.0), //
                        child: Text("RSUD PRAMBANAN",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.red,
                            decorationStyle: TextDecorationStyle.wavy,
                            decorationThickness: 2.0,
                          ),
                        ),
                    ),
                  ],
                ),

                Row(
                  children: [
                    Expanded(
                        child: Text("LEMBAR KERJA",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.red,
                            decorationStyle: TextDecorationStyle.wavy,
                            decorationThickness: 2.0,
                          ),
                        ),
                    ),
                  ],
                ),

                Row(
                  children: [                   
                    Expanded(
                        child: Text("NO : LK.2026.02.P1010",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.red,
                            decorationStyle: TextDecorationStyle.wavy,
                            decorationThickness: 2.0,
                          ),
                        ),
                    ),
                  ],
                ),

                Row(
                  children: [   
                    const SizedBox(height: 16),               
                    Expanded(
                      child: TextFormField(
                        controller: _tanggalController, 
                        readOnly: true, 
                        decoration: const InputDecoration(
                          labelText: 'Tanggal',
                          border: OutlineInputBorder(),
                          // prefixIcon: Icon(Icons.calendar_today),
                          isDense: true, // important for reducing default height
                          contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Wajib diisi';
                            return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 16), // Jarak antara input
                    Expanded(
                      child: DropdownButton(
                        hint: Text("Select Kegiatan"),
                        value: itemKegiatan,
                        items: list_kegiatan.map((value) {
                          return DropdownMenuItem(
                            child: Text(value),
                            value: value,
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                             itemKegiatan = value!;
                          });
                        },
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [                  
                    Expanded(
                      child: TextFormField(
                        controller: _pelaporController, 
                        decoration: const InputDecoration(
                          labelText: 'Pelapor',
                          border: OutlineInputBorder(),
                          // prefixIcon: Icon(Icons.calendar_today),
                          isDense: true, // important for reducing default height
                          contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Wajib diisi';
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 16), // Jarak antara input
                    Expanded(
                      child: TextFormField(
                        controller: _engineerController, 
                        decoration: const InputDecoration(
                          labelText: 'Engineer',
                          border: OutlineInputBorder(),
                          // prefixIcon: Icon(Icons.calendar_today),
                          isDense: true, // important for reducing default height
                          contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Wajib diisi';
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text("DATA ALAT",
                      style: TextStyle(
                          decoration: TextDecoration.underline, // or lineThrough, overline
                        ),
                    ),
                  ],

                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [                  
                    Expanded(
                      child: TextFormField(
                        controller: _namaAlatController, 
                        decoration: const InputDecoration(
                          labelText: 'Nama Alat',
                          border: OutlineInputBorder(),
                          // prefixIcon: Icon(Icons.calendar_today),
                          isDense: true, // important for reducing default height
                          contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Wajib diisi';
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 16), // Jarak antara input
                    Expanded(
                      child: TextFormField(
                        controller: _serialNumberController, 
                        decoration: const InputDecoration(
                          labelText: 'Serial Number',
                          border: OutlineInputBorder(),
                          // prefixIcon: Icon(Icons.calendar_today),
                          isDense: true, // important for reducing default height
                          contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Wajib diisi';
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
               	const SizedBox(height: 10),           
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [                  
                    Expanded(
                      child: TextFormField(
                        controller: _merkController, 
                        decoration: const InputDecoration(
                          labelText: 'Merk',
                          border: OutlineInputBorder(),
                          // prefixIcon: Icon(Icons.calendar_today),
                          isDense: true, // important for reducing default height
                          contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Wajib diisi';
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 16), // Jarak antara input
                    Expanded(
                      child: TextFormField(
                        controller: _instalasiController, 
                        decoration: const InputDecoration(
                          labelText: 'Instalasi',
                          border: OutlineInputBorder(),
                          // prefixIcon: Icon(Icons.calendar_today),
                          isDense: true, // important for reducing default height
                          contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Wajib diisi';
                          return null;
                        },
                      ),
                    ),
                  ],
                ),              
              	const SizedBox(height: 10),           
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [                  
                    Expanded(
                      child: TextFormField(
                        controller: _tipeController, 
                        decoration: const InputDecoration(
                          labelText: 'Tipe',
                          border: OutlineInputBorder(),
                          isDense: true, // important for reducing default height
                          contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),
                          // prefixIcon: Icon(Icons.calendar_today),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Wajib diisi';
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 16), // Jarak antara input
                    Expanded(
                      child: TextFormField(
                        controller: _ruangController, 
                        decoration: const InputDecoration(
                          labelText: 'Ruang',
                          border: OutlineInputBorder(),
                           isDense: true, // important for reducing default height
                            contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),
                            // ... other decoration properties
                          // prefixIcon: Icon(Icons.calendar_today),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Wajib diisi';
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
              
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text("PERSIAPAN",
                        style: TextStyle(
                            decoration: TextDecoration.underline, // or lineThrough, overline
                          ),
                      ),
                    ],

                  ),
                          
                Row(
                  children: [   
                    const SizedBox(height: 16),               
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: itemHandHygiene,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Hand Hygiene', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_YaTidak.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              itemHandHygiene = newValue;
                            });
                          },
                        ),
                      ),
                      // const SizedBox(width: 16), 
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: itemSiapAlatBahanKerja,
                          isExpanded: true, 
                          hint: const Text('Choose an item'), // Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Siapkan ALat & Bahan Kerja', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.fromLTRB(12.0, 10.0, 12.0, 10.0), // Custom internal padding
                          ),
                          items: list_YaTidak.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              itemSiapAlatBahanKerja = newValue;
                            });
                          },
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 10),           
                Row(
                  children: [   
                    const SizedBox(height: 16),                                  
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: itemAlatPelindungDiri,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Alat Pelindung Diri', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_YaTidak.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              itemAlatPelindungDiri = newValue;
                            });
                          },
                        ),
                      ),
                      // const SizedBox(width: 16), 
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: itemOperasiAlatKalibrasi,
                          isExpanded: true, 
                          hint: const Text('Choose an item'), // Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Operasionalkan Alat Kalibrasi', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.fromLTRB(12.0, 10.0, 12.0, 10.0), // Custom internal padding
                          ),
                          items: list_YaTidak.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              itemOperasiAlatKalibrasi = newValue;
                            });
                          },
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 10),           
                // const SizedBox(height: 16),               
                Row(
                  children: [   
                    const SizedBox(height: 16),               
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: itemKtd,
                          hint: const Text('Choose an item'), 
                           isExpanded: true, 
                          isDense: true, // important for reducing default height
                          // contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),// Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'KTD', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.zero, // Adds a border around the field
                          ),
                          items: list_YaTidak.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              itemKtd = newValue;
                            });
                          },
                        ),
                      ),
                      // const SizedBox(width: 16), 
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: itemOperasiAlat,
                          isExpanded: true, 
                          hint: const Text('Choose an item'), // Text displayed when no value is selected
                          decoration: const InputDecoration(
                            labelText: 'Operasionalkan Alat', // The floating label text
                            border: OutlineInputBorder(), 
                            contentPadding: EdgeInsets.fromLTRB(12.0, 10.0, 12.0, 10.0), // Custom internal padding
                          ),
                          items: list_YaTidak.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value), // The text shown in the dropdown list and on the button after selection
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              itemOperasiAlat = newValue;
                            });
                          },
                        ),
                      ),
                  ],
                ),
                // pengukuran alat kalibrasi
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text("PENGUKURAN KALIBRASI",
                        style: TextStyle(
                            decoration: TextDecoration.underline, // or lineThrough, overline
                          ),
                      ),
                    ],

                  ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [                  
                    Expanded(
                      child: TextFormField(
                        controller: _alatDiKlaibrasiController, 
                        decoration: const InputDecoration(
                          labelText: 'Alat Kalibrasi',
                          border: OutlineInputBorder(),
                          isDense: true, // important for reducing default height
                          contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),
                          // prefixIcon: Icon(Icons.calendar_today),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Wajib diisi';
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 16), // Jarak antara input
                    Expanded(
                      child: TextFormField(
                        controller: _jenisStandartKalibrasiController, 
                        decoration: const InputDecoration(
                          labelText: 'Jenis Standart',
                          border: OutlineInputBorder(),
                           isDense: true, // important for reducing default height
                            contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),
                            // ... other decoration properties
                          // prefixIcon: Icon(Icons.calendar_today),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Wajib diisi';
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),           
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [                  
                    Expanded(
                      child: TextFormField(
                        controller: _nilaiStandartKalibrasiController, 
                        decoration: const InputDecoration(
                          labelText: 'Nilai Standart',
                          border: OutlineInputBorder(),
                          isDense: true, // important for reducing default height
                          contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),
                          // prefixIcon: Icon(Icons.calendar_today),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Wajib diisi';
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 16), // Jarak antara input
                    Expanded(
                      child: TextFormField(
                        controller: _hasilKalibrasiController, 
                        decoration: const InputDecoration(
                          labelText: 'Hasil',
                          border: OutlineInputBorder(),
                           isDense: true, // important for reducing default height
                            contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 0),
                            // ... other decoration properties
                          // prefixIcon: Icon(Icons.calendar_today),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Wajib diisi';
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
              
              ],
            ),
          ),
      ),

   );
  }

}

