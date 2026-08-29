import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:simpel_admin/screen/login_page.dart';
import 'package:provider/provider.dart';
// import 'package:simpel_admin/screen/login_page.dart';
import 'package:simpel_admin/provider/mst_user.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
// import 'package:audioplayers/audioplayers.dart;

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  initFirebase();
  initOneSignal();
  runApp(const MyApp());
}

Future<void> initFirebase() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
}

Future<void> initOneSignal() async {
  OneSignal.Debug.setLogLevel(OSLogLevel.verbose);
  // 
  // OneSignal.initialize("e11e6565-f0cb-4292-8433-f70544d8daef");
  OneSignal.initialize("1bf670cb-702d-432e-ab18-d5d4a7d00d1c");

  // Meminta izin notifikasi
  OneSignal.Notifications.requestPermission(true);
  OneSignal.Notifications.addForegroundWillDisplayListener((event) {
    event.preventDefault();
    event.notification.display();
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (context) => MstUser())],
      child: MaterialApp(title: 'Requet Service', home: Login()),
    );
  }
}
