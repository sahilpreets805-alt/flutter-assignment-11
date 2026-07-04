import 'package:flutter/material.dart';
import 'main.dart';
class JournalCard extends StatelessWidget {
  final Journal entry;
  const JournalCard({
    super.key,
    required this.entry,
  });
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(entry.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold,),),
            const SizedBox(height: 10),
            Text(entry.description),
            const SizedBox(height: 10),
            Text("Date: ${entry.date.day}/${entry.date.month}/${entry.date.year}",),
          ],
        ),
      ),
    );
  }
}