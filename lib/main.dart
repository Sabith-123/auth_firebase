import 'package:auth_firebase_flutter/authgate.dart';
import 'package:auth_firebase_flutter/firebase_options.dart';
import 'package:auth_firebase_flutter/login_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); //this line is important incase there is no initilize app will return error
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(firbase_auth());
}

class firbase_auth extends StatelessWidget {
  const firbase_auth({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Authgate());
  }
}
