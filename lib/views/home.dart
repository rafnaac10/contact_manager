import 'package:flutter/material.dart';
import 'settings_page.dart';
import 'add_contact.dart';
import '../db/db_helper.dart';
import '../models/contact_model.dart';
import '../views/widgets/contact.card.dart';



class Home extends StatefulWidget {
  final Function onThemeChanged;
  const Home({
    super.key,
    required this.onThemeChanged,
    });

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Contact> contacts = [];
  List<Contact> filteredContacts =[];

  loadContacts () async{
    contacts = await DBHelper().getContacts();
    filteredContacts=contacts;
    setState(() {});
  }

 @override 
 void initState(){
  super.initState();
  loadContacts();
 }
 
 void searchContacts(String value){
  filteredContacts = contacts.where((contact){
    return contact.name
    .toLowerCase()
    .contains(value.toLowerCase(),);
  }).toList();
  setState(() {});
 }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Text('Contact Manager'),
        leading:Icon(Icons.phone),
        actions: [
          IconButton(
            onPressed: ()async{
            await Navigator.push(
              context, 
              MaterialPageRoute(
                builder: (context) => Settings(),
                ),
              );
              widget.onThemeChanged();
            }, 
            icon: Icon(Icons.settings),
            ),
        ],
      ),

      body:Padding(
        padding: EdgeInsets.only(bottom:20, left:25, right:25, top:35 ),
        child: Column(
          children: [
            TextField(
              cursorColor: Colors.lightBlue,
              onChanged: (value) {
                searchContacts(value);
              },
              decoration: InputDecoration(
                hintText: 'Search Contacts',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  ),
                  focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide(
                color: Colors.lightBlue,
                width: 2,
              ),
            ),
              ),
            ),

            SizedBox(height: 15),
          Expanded(
            child: contacts.isEmpty
            ?Center(
              child:Icon(
                Icons.phone,
                size: 50,
                ),
            )
            :ListView.builder(
              itemCount: filteredContacts.length,
              itemBuilder: (context,index){
                Contact contact = filteredContacts[index];
              
              return ContactCard(
                contact:contact,
                onRefresh:loadContacts,
                );
              }
              ),
            ),

          ],
        ),
        ),

        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.blue,
          onPressed: ()async{
            await Navigator.push(
              context, 
              MaterialPageRoute(
                builder: (context) => AddContact(),
                ),
              );

              loadContacts();
          },
          child: Icon(Icons.add),

          ),
    );
  }
}