import 'package:flutter/material.dart';
import 'package:journal_app/data/journal_entries.dart';
import 'package:journal_app/widgets/add_entry_bottom_sheet.dart';
import 'package:journal_app/widgets/journal_entry_card.dart';

class JournalHomeScreen extends StatefulWidget{
  const JournalHomeScreen({super.key});

  @override
  State<JournalHomeScreen> createState() => _JournalHomeScreenState();
}

class _JournalHomeScreenState extends State<JournalHomeScreen> {
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title:const Text("My Favourite Daily Quotes",
        style:TextStyle(fontSize: 24,
        fontWeight:FontWeight.bold)),),
      body: ListView.builder(
        itemCount: list.length,
        itemBuilder: (context,index){
          return JournalEntryCard(
            entry:list[index],
          );

          
        },
      ),
      floatingActionButton: FloatingActionButton(
      onPressed: (){
        showModalBottomSheet(
          context:context,
          isScrollControlled: true,
          shape:RoundedRectangleBorder(
            borderRadius:const BorderRadius.vertical(top:Radius.circular(20)),
          ),
          builder:(context){
            return AddEntryBottomSheet(
              onSave: (newEntry){
                 setState(() {
                     list.add(newEntry);
                  });
              },
            );
            
          }
        );
      },
      backgroundColor: const Color.fromARGB(255, 239, 235, 8),
      child:Icon(Icons.add,color:Colors.black)),
    );
  }
}