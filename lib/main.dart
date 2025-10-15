import 'package:flutter/material.dart';
import 'package:flutter_api1/login.dart';
import 'package:flutter_api1/screens/admin/dataWargaPage.dart';
import 'package:flutter_api1/screens/warga/warga.dart';
void main(){
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Iuran Warga',
      initialRoute: '/',
      routes: {
        '/': (context) => Login(),
        '/dataWarga': (context) => Datawargapage(),
        '/warga': (context) => WargaPage(),
      },
    );
  }
}