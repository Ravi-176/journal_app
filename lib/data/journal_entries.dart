import 'package:intl/intl.dart';
import 'package:journal_app/data/journal_entry_model.dart';

List<JournalEntry> list = [JournalEntry(id: "1", title: "Mahatma Gandhi", 
content: "Do or Die", date: DateFormat("dd/MM/yyyy HH:mm").format(DateTime.now())),
JournalEntry(id: "2", title: "Swami Vivekananda", 
content: "Arise, Awake and Stop not until the goal is reached", 
date: DateFormat("dd/MM/yyyy HH:mm").format(DateTime.now())),
JournalEntry(id: "3", title: "Albert Einstein",
 content: "Life is like riding a bicycle. To keep your balance, you must keep moving.", 
 date: DateFormat("dd/MM/yyyy HH:mm").format(DateTime.now()) ),
JournalEntry(id: "4", title: "William Shakespeare",
 content: "All that glitters is not gold",
  date: DateFormat("dd/MM/yyyy HH:mm").format(DateTime.now()))];