
import 'package:flutter/material.dart';
import 'package:journal_app/data/journal_entry_model.dart';

class JournalEntryCard extends StatelessWidget{
  final JournalEntry entry;
  const JournalEntryCard({required this.entry,super.key});
  @override
  Widget build(BuildContext context){
    return Card(
        margin:const EdgeInsets.symmetric(horizontal:12,vertical:8),
        color: const Color.fromARGB(232, 253, 255, 133),

        child:Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children:[
               Text(entry.title,
                style:TextStyle(
                fontSize: 18,
                fontWeight:FontWeight.bold,
              )),
              const SizedBox(height:8),
              Text(entry.content,style:TextStyle(fontSize: 14,color:Colors.black87)),
              const SizedBox(height:8),
              Text(entry.date,
              style:TextStyle(fontSize: 14,color:Colors.grey))
            ]

          ),
        )
    );
  }
}