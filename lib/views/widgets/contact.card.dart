import 'package:flutter/material.dart';
import '/models/contact_model.dart';
import'/db/db_helper.dart';
import '/views/edit_contact.dart';
// import '/views/home.dart';

class ContactCard extends StatelessWidget {
  final Function onRefresh;
  final Contact contact;

  const ContactCard({
    super.key,
    required this.contact,
    required this.onRefresh,
    });

  @override
  Widget build(BuildContext context) {
    return Card(
       child:Padding(
        padding: EdgeInsets.all(12),
        child:Row(
          children: [
            CircleAvatar(
             backgroundColor: Colors.lightBlue,
             child: Text(
               contact.name[0].toUpperCase(),
               style: TextStyle(
                 color: Colors.white,
                 fontWeight: FontWeight.bold,
               ),
             ),
           ),
            Expanded(
              child: Column(
                children: [
                  Text(contact.name),
                  Text(contact.phone.toString()),
                  Text(contact.email,overflow: TextOverflow.ellipsis,),
                ],
              ),
            ),

           IconButton(
             onPressed: () async {
              await DBHelper().deleteContact(contact);
              onRefresh();
             },
             icon: Icon(Icons.delete),
             ),

          IconButton(
            onPressed: () async {
             await Navigator.push(
              context,
              MaterialPageRoute(
                builder:(context) => EditContact(contact: contact,),
                ), 
              );
              onRefresh();
            }, 
            icon:Icon(Icons.edit_outlined),
            ),
            
          ],
        ),
       ),
    );
  }
}