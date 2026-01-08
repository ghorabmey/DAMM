import 'package:flutter/material.dart';

import 'screens/auth/login_screen.dart';
import 'screens/admin/admin_home.dart';
import 'screens/teacher/teacher_home.dart';
import 'screens/student/student_home.dart';
import 'screens/student/student_card.dart';
import 'screens/student/timetable_screen.dart';
import 'models/student.dart';
import 'screens/student/student_profile_screen.dart';


void main() {
  runApp(const ProjetDamApp());
}

class ProjetDamApp extends StatelessWidget {
  const ProjetDamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'projetdam',
      theme: ThemeData(useMaterial3: true),
      initialRoute: '/login',

      routes: {
  '/login': (context) => const LoginScreen(),
  '/adminHome': (context) => const AdminHome(),
  '/teacherHome': (context) => const TeacherHome(),
  '/studentHome': (context) => const StudentHome(),
  '/studentCard': (context) => const StudentCardScreen(),
  '/timetable': (context) => TimetableScreen(),

},

    );
  }
}
