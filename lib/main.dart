// lib/main.dart
import 'package:flutter/material.dart';
// مهم جداً: نعمل import للشاشة الأولى اللي عملناها
import 'screens/welcome_screen.dart'; 

// 1. الدالة الأساسية (Entry Point)
void main() {
  // بتشغل الـ Widget الرئيسي للتطبيق (اللي هو MyApp)
  runApp(const MyApp());
}

// 2. الـ Widget الرئيسي (MyApp)
// بنستخدم StatelessWidget لأنه بيحتوي على إعدادات ثابتة للتطبيق كله
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp هو اللي بيوفر كل الخصائص والميزات بتاعة Material Design
    return MaterialApp(
      title: 'Sprints Shopping App', // اسم التطبيق اللي بيظهر في الـ Task Manager
      theme: ThemeData(
        primarySwatch: Colors.blue,
        // هنا بنحط اسم الخط اللي عرفناه في pubspec.yaml عشان يبقى هو الخط الافتراضي
        fontFamily: 'Suwannaphum', 
      ),
      
      // 3. تحديد أول شاشة تظهر (Home Screen)
      // بنقول لـ Flutter: "أول ما التطبيق يشتغل، ابدأ من شاشة WelcomeScreen"
      home: const WelcomeScreen(), 
      
      // بنشيل الـ Debug Banner اللي بيظهر فوق اليمين
      debugShowCheckedModeBanner: false,
    );
  }
}