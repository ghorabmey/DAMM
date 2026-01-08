import 'package:flutter/material.dart';

class AddMarks extends StatefulWidget {
  const AddMarks({super.key});

  @override
  State<AddMarks> createState() => _AddMarksState();
}

class _AddMarksState extends State<AddMarks> {
  final TextEditingController markController = TextEditingController();

  String selectedCourse = 'Maths';
  String message = '';

  final List<String> courses = ['Maths', 'Informatique', 'Physique'];

  void saveMark() {
    final text = markController.text.trim();
    final value = double.tryParse(text);

    if (value == null || value < 0 || value > 20) {
      setState(() {
        message = 'Note invalide (0 à 20)';
      });
      return;
    }

    setState(() {
      message = 'Note $value /20 enregistrée pour $selectedCourse ✅';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajouter une note')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Étudiant: Student 1',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // ✅ CHOIX DE LA MATIÈRE
            DropdownButtonFormField<String>(
              value: selectedCourse,
              decoration: const InputDecoration(
                labelText: 'Matière',
                border: OutlineInputBorder(),
              ),
              items: courses
                  .map(
                    (course) => DropdownMenuItem(
                      value: course,
                      child: Text(course),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedCourse = value!;
                });
              },
            ),

            const SizedBox(height: 12),

            TextField(
              controller: markController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Note /20',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: saveMark,
                child: const Text('Enregistrer'),
              ),
            ),

            const SizedBox(height: 12),
            Text(
              message,
              style: TextStyle(
                color: message.contains('✅') ? Colors.green : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

