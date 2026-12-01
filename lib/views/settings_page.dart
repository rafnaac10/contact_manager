import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();

}

class _SettingsState extends State<Settings> {

  bool isDark = false;
  Future<void> setTheme() async{
   final prefs= await SharedPreferences.getInstance();
   await prefs.setBool(
    'isDark',
    isDark,
    );
  }

  Future<void> loadTheme() async{
    final prefs=await SharedPreferences.getInstance();

    isDark = prefs.getBool('isDark') ?? false;
    setState(() {});
  }
  @override
  void initState(){
    super.initState();
    loadTheme();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
      ),
      body: Padding(
        padding:EdgeInsets.all(30),
        child: Column(
          children: [
            SizedBox(height:20),
           
           SwitchListTile(
              title: Text(
                'Dark Mode',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            
              secondary: Icon(
                Icons.dark_mode,
                color: Colors.lightBlue,
              ),
              activeTrackColor: Colors.lightBlue,
              value: isDark,
              onChanged: (value) async {
                setState(() {
                  isDark = value;
                });
                await setTheme();
              },
            ),

            SizedBox(height: 40),

            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color:Colors.blue),
              ),
              child:Column(
                children: [
                  Row(
                    children: [
                      Text(
                        'About',
                        style: TextStyle(
                          fontSize: 20,
                        ),
                        ),
                    ],
                  ),
                  SizedBox(height:10),
                  Row(
                    children: [
                      Icon(Icons.info),
                      SizedBox(width:10),
                      Text(
                        'Contact Manager , v1.0',
                        style: TextStyle(
                          fontSize: 15,
                          
                        ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        ),
    );
  }
}