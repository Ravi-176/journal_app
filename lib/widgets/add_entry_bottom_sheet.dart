import 'package:flutter/material.dart';
import 'package:journal_app/data/journal_entry_model.dart';
import 'package:intl/intl.dart';

class AddEntryBottomSheet extends StatefulWidget{
  final Function(JournalEntry) onSave;
  const AddEntryBottomSheet({required this.onSave,super.key});
  @override
  State<AddEntryBottomSheet> createState() => _AddEntryBottomSheet();
} 
  class _AddEntryBottomSheet extends State<AddEntryBottomSheet>{
    final TextEditingController _titleEditingController = TextEditingController();
    final TextEditingController _contentEditingController = TextEditingController();
 
    @override
    Widget build(BuildContext context){
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            padding: EdgeInsets.all(16),
            color:Colors.white,
            child:Column(
              children: [
                //Title
                TextField(
                  controller: _titleEditingController,
                  decoration:InputDecoration(
                    border:OutlineInputBorder(),
                    labelText: "Title",
                  )
                ),
               const SizedBox(height:20),
               TextField(
                controller:_contentEditingController,
                decoration:InputDecoration(
                  border:OutlineInputBorder(),
                  labelText: "Content",
                )
               ) ,
               const SizedBox(height:20),
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                OutlinedButton(
                  style:OutlinedButton.styleFrom(
                    backgroundColor: Colors.red,
                  ),
                  onPressed: (){
                    Navigator.pop(context);
                  }
                , child: Text('Cancel',style:TextStyle(color:Colors.white))),
                OutlinedButton(
                 style:OutlinedButton.styleFrom(
                  backgroundColor: Colors.green,
                 ) ,
                onPressed: (){
                  JournalEntry entry=JournalEntry(id:'5',title:_titleEditingController.text,
                  content:_contentEditingController.text,
                  date: DateFormat('dd/MM/yyyy HH:mm') .format(DateTime.now()));
                  widget.onSave(entry);
                 
                  Navigator.pop(context);
                }, child: Text("Save",
                style:TextStyle(color:Colors.white)))
               ],),
              
               
                
              ],)
          ),
        );
    }
  }
