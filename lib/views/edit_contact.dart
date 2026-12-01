import 'package:flutter/material.dart';
import '../models/contact_model.dart';
import '../db/db_helper.dart';

class EditContact extends StatefulWidget {

  final Contact contact;

  const EditContact ({ 
    super.key,
    required this.contact,
    });

  @override
  State<EditContact> createState() => _EditContactState();
}

class _EditContactState extends State<EditContact> {
  
  
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();

  @override
  void initState(){
    super.initState();

    nameController.text=widget.contact.name;
    phoneController.text = widget.contact.phone.toString();
    emailController.text = widget.contact.email;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('edit Contact'),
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
                      Contact updatedContact = Contact(
                        id: widget.contact.id,
                        name: nameController.text, 
                        phone: int.parse(phoneController.text), 
                        email: emailController.text,
                        );
                        await DBHelper().updateContact(updatedContact);
                        Navigator.pop(context);
                      },
                        child: Text('Update Contact'),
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