import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:lost_and_found_app/pages/student_login_page.dart';
import 'package:lost_and_found_app/pages/student_signup_page.dart';
import 'package:lost_and_found_app/pages/lost_item_details_page.dart';
import 'package:lost_and_found_app/pages/student_home_page.dart';
import 'package:lost_and_found_app/pages/lost_item_bin_catalog.dart';
import 'package:lost_and_found_app/pages/student_profile_page.dart';

import "package:lost_and_found_app/utils/routs.dart";
import 'package:lost_and_found_app/providers/lost_item_form_provider.dart';
import "package:firebase_core/firebase_core.dart";

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LostItemFormProvider()),
      ],
      child: MaterialApp(
        title: 'Lost and Found',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: _buildAuthStateWidget(),
        routes: {
          MyRouts.studentLoginRout: (context) => StudentLoginPage(),
          MyRouts.studentSignupRout: (context) => StudentSignupPage(),
          MyRouts.studentProfileRout: (context) => StudentProfilePage(),
          MyRouts.studentHomeRout: (context) => StudentHomePage(),
          MyRouts.lostItemDetailsRout: (context) => LostItemDetailsPage(),
          MyRouts.lostItemBinCatalogRout: (context) => LostItemBinCatalog(),
        },
      ),
    );
  }

  Widget _buildAuthStateWidget() {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasData) {
          return StudentHomePage();
        }
        return StudentLoginPage();
      },
    );
  }
}
