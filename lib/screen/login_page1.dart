import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:simpel_admin/screen/dashboard.dart';

class Login extends StatefulWidget{
  const Login({super.key});

  @override
  // State<Login> createState() => _LoginwidgetState();  
   _LoginwidgetState createState() =>  _LoginwidgetState();
}

class _LoginwidgetState extends State<Login>{
  final _formKey = GlobalKey<FormState>();
  final _usernameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  // bool _obscurePassword = true;

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }
  void _submit() {
    if(_formKey.currentState?.validate() ?? false) {
      // Process data.
      final username = _usernameCtrl.text.trim();
      final password = _passwordCtrl.text;
      if (username == 'admin' && password == 'password') {
        // Successful login
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Login Sukses')),
        );
        Navigator.pushReplacement(
          context, 
          MaterialPageRoute(builder:(_) => const Dashboard()),
        );
      } else {
        // Show error
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Username atau Password Salah')),
        );
      }
    }
  }

  String? _validateUsername(String? value, String field) {
    if (value == null || value.trim().isEmpty) return '$field harus diisi';
    return null;
  }

  @override
  Widget build(BuildContext context) {
     return Scaffold(
       backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20.0),
        child: 
          Form(
            key: _formKey,
            child: Column(
              children: [
                Padding(
                  padding:  const EdgeInsets.only(top: 80.0, bottom: 0.0) ,
                  child: 
                    Center(
                      child: Image.asset(
                        'lib/images/loggo.jpeg',
                        width: 180,
                        height: 180,
                        fit: BoxFit.cover,
                      ),
                   ),
                ),

                Padding(
                  padding: const EdgeInsets.only(top: 40.0,bottom: 24.0),
                  child:                   
                    Text(
                      "SiMPel IPSRS ADMIN",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.roboto(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: const Color.fromARGB(255, 134, 5, 151),
                      ),
                    ),
                ),
                const SizedBox(height: 16),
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
                            controller: _usernameCtrl,
                            validator: (value) => _validateUsername(value, 'Username'),
                            decoration: InputDecoration(
                              labelText: 'Username',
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
                                Icons.person,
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
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08), // Shadow color
                            blurRadius: 16, // Softness of the shadow
                            offset: Offset(0, 6), // Position of the shadow
                          ),
                        ],
                      ),
                      child: TextFormField(
                        controller: _passwordCtrl,
                        // obscureText: _obscurePassword,
                        obscureText: true,
                        obscuringCharacter: "•",
                        validator: (value) => _validateUsername(value, 'Password'),
                        decoration: InputDecoration(
                          labelText: 'Password',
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
                            Icons.lock,
                            color: Color.fromARGB(255, 134, 5, 151),
                          ),
                          // suffixIcon: IconButton(
                            //   icon: Icon(
                            //     _obscurePassword ? Icons.visibility : Icons.visibility_off,
                            //     color: Color.fromARGB(255, 134, 5, 151),
                          //   ),
                          //   onPressed: () => setState(() {
                            //     _obscurePassword = !_obscurePassword;

                          //   }),
                        // ),
                        ),
                      ),
                    ),
                  ),
              
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _submit,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor:
                        const Color.fromARGB(255, 134, 5, 151),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                      ),
                      child: Text(
                        'Login',
                        style: GoogleFonts.roboto(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              
              ],
            ),

        ),
      ),
      
    );
  }
  
  
}