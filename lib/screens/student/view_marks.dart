import 'package:flutter/material.dart';

class ViewMarks extends StatelessWidget {
  const ViewMarks({super.key});

  @override
  Widget build(BuildContext context) {
    // Données temporaires (Sprint 2)
    final marks = [
      {'course': 'Maths', 'mark': '15/20'},
      {'course': 'Informatique', 'mark': '17/20'},
      {'course': 'Physique', 'mark': '13/20'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Mes notes')),
      body: ListView.builder(
        itemCount: marks.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.book),
              title: Text(marks[index]['course']!),
              trailing: Text(
                marks[index]['mark']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          );
        },
      ),
    );
  }
}
