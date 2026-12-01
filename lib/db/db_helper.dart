import 'package:module12_storage/models/contact_model.dart';
import 'package:sqflite/sqflite.dart';


class DBHelper {
Database? database;

Future getDatabase () async{
database = await openDatabase(
  'contact.db',
   version: 1,
   onCreate:(db,version) async{
    await db.execute(
      '''
      CREATE TABLE contact(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT,
      phone INTEGER,
      email TEXT
      )
      '''
    );
   }
);
  return database;
}

Future insertContact(Contact contact)async{//create
  Database db = await getDatabase();
  await db.insert(
    'contact', 
    contact.toMap(),
    );
}

Future getContacts()async{//read
  Database db = await getDatabase();

  List<Map<String,dynamic>> contactList = 
  await db.query('contact');

 return contactList 
 .map((e)
 =>Contact(
   id: e['id'],
   name: e['name'],
   phone: e['phone'],
   email: e['email'],
    
  ))
  .toList();
}

 Future updateContact(Contact contact)async{
  Database db = await getDatabase();

  await db.update(
    'contact',
    contact.toMap(),
    where: 'id=?',
    whereArgs: [contact.id],
  );

}

Future deleteContact(Contact contact) async{
  Database db = await getDatabase();
await db.delete(
  'contact',
  where: 'id=?',
  whereArgs: [contact.id],
);

}


}