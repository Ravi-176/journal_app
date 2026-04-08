

import 'package:flutter/material.dart';
import 'package:journal_app/screens/journal_home_screen.dart';

class JournalApp extends StatelessWidget{
  const JournalApp({super.key});
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title:'My Favourite Daily Quotes',
      debugShowCheckedModeBanner: false,
      home:  JournalHomeScreen(),
    );
  }
}