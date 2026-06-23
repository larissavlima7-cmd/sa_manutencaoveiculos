import 'package:flutter/material.dart';
import 'package:sa_manutencaoveiculos/screen/home_screen.dart';
void main (List<String> args){
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MaterialApp(
    title: "Controle de Manutenção de Veículos",
    debugShowCheckedModeBanner: false,
    theme: ThemeData(primarySwatch: Colors.deepPurple),
    home: HomeScreen(),
  ));
}
