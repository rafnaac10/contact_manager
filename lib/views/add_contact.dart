import 'package:flutter/material.dart';
import '../db/db_helper.dart';
import '../models/contact_model.dart';

class AddContact extends StatefulWidget {
  const AddContact({super.key});

  @override
  State<AddContact> createState() => _AddContactState();
}

class _AddContactState extends State<AddContact> {

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Contact'),
      ),

      body:
         Padding(
          padding: const EdgeInsets.all(20),
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.lightBlue,
              )
            ),
            child:Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    hintText: 'Name',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    )
                  ),
                ),
          
                SizedBox(height: 10),
          
                 TextField(
                  controller: phoneController,
                  decoration: InputDecoration(
                    hintText: 'Phone Number',
                    prefixIcon: Icon(Icons.call),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    )
                  ),
                ),
          
                SizedBox(height: 10),
          
                 TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    hintText: 'Email(Optional)',
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    )
                  ),
                ),

                SizedBox(height: 20),

                Row(
                  children: [
                    Expanded(
                      child:ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.lightBlue,
                        ),
                        onPressed: ()async {
                        if(nameController.text.isEmpty){
                         ScaffoldMessenger.of(context).showSnackBar(
                           SnackBar(content: Text('Please enter a name')),
                         );
                         return;
                       }

                       if(phoneController.text.isEmpty||phoneController.text.length<10){
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('please enter a valid Phone number')),
                          );
                          return;
                       }

                      if(int.tryParse(phoneController.text) == null){
                        ScaffoldMessenger.of(context).showSnackBar(
                         SnackBar(content: Text('Phone number must contain only digits')),
                       );
                       return;
                      }
                       RegExp emailRegex =
                             RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

                      if(emailController.text.isNotEmpty && !emailRegex.hasMatch(emailController.text)){
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Please enter a valid email')),
                        );
                        return;
                      } 
                          Contact contact = Contact(
                          name:nameController.text,
                          email:emailController.text,
                          phone:int.tryParse(phoneController.text) ?? 0,
                        );
                        await DBHelper().insertContact(contact);
                       
                        Navigator.pop(context);
                       },
                        child: Text('Save Contact'),
                        ),
  
                      ),
                  ],
                  ),

              ],
          
            ),
          ),
        ),
      
    );
  }
}