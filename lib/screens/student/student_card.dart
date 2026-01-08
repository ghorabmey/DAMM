import 'package:flutter/material.dart';
import '../../models/student.dart';

class StudentCardScreen extends StatelessWidget {
  final Student student;
  const StudentCardScreen({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Carte Étudiant')),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("${student.firstName} ${student.lastName}",
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(student.email),
                const SizedBox(height: 8),
                Text("Groupe: ${student.group}"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
