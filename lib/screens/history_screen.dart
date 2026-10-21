import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../models/emission_record.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {

  late Future<List<EmissionRecord>> records;

  @override
  void initState() {
    super.initState();
    loadRecords();
  }

  void loadRecords() {
    records = StorageService.getRecords();
  }

  void clearAll() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Clear History?"),
        content: const Text(
          "Are you sure you want to delete all carbon emission records?",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              "Clear",
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await StorageService.clearHistory();

      if (!mounted) return;

      setState(() {
        loadRecords();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("History Cleared Successfully"),
        ),
      );
    }
  }

  void deleteSingle(int index) async {
    await StorageService.deleteRecord(index);

    if (!mounted) return;

    setState(() {
      loadRecords();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Record Deleted"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("History"),
        actions: [

          IconButton(
            icon: const Icon(Icons.delete_forever),
            onPressed: clearAll,
          )

        ],
      ),

      body: FutureBuilder<List<EmissionRecord>>(

        future: records,

        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data!;

          if (data.isEmpty) {
            return const Center(
              child: Text("No History Found"),
            );
          }

          return ListView.builder(

            itemCount: data.length,

            itemBuilder: (context, index) {

              final record = data[index];

              return Card(

                margin: const EdgeInsets.all(10),

                child: ListTile(

                  leading: const Icon(Icons.eco, color: Colors.green),

                  title: Text(
                    "${record.emission.toStringAsFixed(2)} kg CO₂",
                  ),

                  subtitle: Text(record.date),

                  trailing: IconButton(

                    icon: const Icon(Icons.delete, color: Colors.red),

                    onPressed: () {
                      deleteSingle(index);
                    },

                  ),

                ),

              );

            },

          );

        },

      ),

    );

  }
}