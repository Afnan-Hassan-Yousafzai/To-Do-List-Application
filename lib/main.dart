import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:to_do_list/home_page.dart';
import 'package:google_fonts/google_fonts.dart';

void main() async {
  //init hive
  await Hive.initFlutter();
  //open a box
  // ignore: unused_local_variable
  // await Hive.openBox('mybox');
  await Hive.openBox('mybox');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
      theme: ThemeData(
        // Aap poppins ki jagah montserrat ya inter bhi likh saktay hain
        textTheme: GoogleFonts.montserratTextTheme(
          Theme.of(context).textTheme.apply(
            bodyColor: Colors.white, // Default text color white rakhen
            displayColor: Colors.white,
          ),
        ),
      ),
    );
  }
}
