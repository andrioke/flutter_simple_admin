import 'package:flutter/material.dart';

class Login extends StatefulWidget{
  const Login({super.key});

  @override
  // State<Login> createState() => _LoginwidgetState();  
   _LoginwidgetState createState() =>  _LoginwidgetState();
}

class _LoginwidgetState extends State<Login>{
  @override
  Widget build(BuildContext context) {
     return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        decoration: 
          BoxDecoration(
                     /*image: DecorationImage(
                         image: AssetImage(
                             'assets/images/sekolah.png'),
                             fit: BoxFit.fill,
                          ),*/                   
            gradient: LinearGradient(
              begin: Alignment.topCenter, 
              colors: [
                Color.fromRGBO(154, 233, 178, 10),
                Color.fromRGBO(173, 187, 238, 1),
              ]
            )
          ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SizedBox(
              height: 50,
            ),
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    height: 200,
                    margin: EdgeInsets.symmetric(horizontal: 50),
                      decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                          'lib/images/loggo.jpeg'),
                          fit: BoxFit.fill,
                      ),                                                   
                      borderRadius: BorderRadius.circular(50),
                      color: Color.fromRGBO(154, 233, 178, 1)
                    )
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 40,
            ),
          Expanded(
            child: Container(
              decoration: 
                BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(50),
                  topRight: Radius.circular(50))
				        ),
              child: 
                Padding(
                  padding: EdgeInsets.all(30),
                  child : 
                    SingleChildScrollView(
                      child: 
                        Column(
                          children: 
                            <Widget>[
                              SizedBox(
                                height: 10,
                              ),
                              Container(
                                margin: const EdgeInsets.all(20.0), // Jarak 20px ke semua tepi
                                decoration: 
                                  BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(40),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Color.fromRGBO(100, 100, 100, 100),
                                               //blurRadius: 20,
                                        offset: Offset(0, 0)
                                      )
                                    ]
                                  ),
                                child: 
                                  Form(
                                    child: 
                                      Column(
                                        children: 
                                          <Widget>[
                                            Container(
                                              width: double.infinity,
                                              padding: EdgeInsets.all(10),
                                              decoration: 
                                                BoxDecoration(
                                                  border: Border(
                                                    bottom: 
                                                      BorderSide(
                                                        color: Colors.black
                                                      )
                                                    ),
                                                ),
                                                child: 
                                                  TextFormField(
                                                    // controller: user,
                                                    decoration: 
                                                      InputDecoration(
                                                        hintText: "Username",
                                                        hintStyle:
                                                          TextStyle(
                                                              color: Colors.black
                                                          ),
                                                        border: InputBorder.none
                                                      ),
                                                  ),

                                            ),
                                            Container(
                                              width: double.infinity,
                                              padding: EdgeInsets.all(10),
                                              decoration: 
                                                BoxDecoration(
                                                  border: 
                                                    Border(
                                                     bottom: BorderSide(
                                                        color: Colors.black
                                                     )
                                                    )
                                                ),
                                              child: 
                                                TextFormField(
                                                  //  controller: pass,
                                                  obscureText: true,
                                                  decoration: 
                                                    InputDecoration(
                                                      hintText: "Password",
                                                      hintStyle:
                                                        TextStyle(
                                                          color: Colors.black),
                                                          border: InputBorder.none),
                                                          keyboardType: TextInputType.visiblePassword,
                                                ),
                                            ),
                                          
                                          ],
                                      ),
                                  ),
                              ),
                            ],
                        ),

                    )
                ),

            ),
          ),
          
          ],
        ),
      ),
      
    );
  }
  
  
}