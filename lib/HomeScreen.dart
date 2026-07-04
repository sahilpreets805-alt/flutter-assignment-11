import 'package:flutter/material.dart';
import 'main.dart';
import 'EntryScreen.dart';
import 'JournalCard.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  List<Journal> entries = [];
  void open_screen() async {
    final Journal? newEntry = await Navigator.push<Journal>(
      context,
      MaterialPageRoute(
        builder: (context) => const EntryScreen(),
      ),
    );

    if (newEntry != null) {
      setState(() {
        entries.add(newEntry);
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlueAccent,
        title: const Text("My Journal",style: TextStyle(fontSize: 20,color: Colors.white),),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: open_screen,
        child: const Icon(Icons.add),
      ),
      body: entries.isEmpty
          ? const Center(
        child: Text(
          "No Entries Available",
          style: TextStyle(fontSize: 18),
        ),
      )
          : ListView.builder(
        itemCount: entries.length,
        itemBuilder: (context, index) {
          return JournalCard(
            entry: entries[index],
          );
        },
      ),
    );
  }
}