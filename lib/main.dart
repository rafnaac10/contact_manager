import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:module12_storage/views/home.dart';



void main(){
  runApp(ContactManager());
}

class ContactManager extends StatefulWidget {
  const ContactManager({super.key});

  @override
  State<ContactManager> createState() => _ContactManagerState();
}

class _ContactManagerState extends State<ContactManager> {
  bool isDark = false;

  Future<void> loadTheme() async {
  final prefs = await SharedPreferences.getInstance();
  isDark = prefs.getBool('isDark') ?? false;
  setState(() {});
}

    @override
    void initState() {
      super.initState();
      loadTheme();
    }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      theme: ThemeData(
        brightness:Brightness.light,
      ),
      darkTheme:ThemeData(
        brightness: Brightness.dark,
      ),
      
      themeMode: 
      isDark
      ?ThemeMode.dark
      :ThemeMode.light,
      
      debugShowCheckedModeBanner: false,
      home: Home(onThemeChanged:loadTheme,),
    );
  }
}