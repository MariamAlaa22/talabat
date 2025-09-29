// lib/screens/welcome_screen.dart

import 'package:flutter/material.dart';
// ✅ إضافة الـ imports دي عشان يشوف الشاشات الجديدة
import 'sign_up_screen.dart'; 
import 'sign_in_screen.dart';
// ... كود الـ class بتاع WelcomeScreen

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. AppBar بعنوان التطبيق
      appBar: AppBar(
        title: const Text(
          'Shopping App Intro',
          style: TextStyle(
            fontFamily: 'Suwannaphum',
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.blueGrey,
      ),
      // 2. Body مع Center عشان كل العناصر تكون في المنتصف
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child:// داخل دالة build() في WelcomeScreen

Column(
  mainAxisAlignment: MainAxisAlignment.spaceAround, 
  children: <Widget>[
    _buildImagesRow(), 
    const SizedBox(height: 30), // زيادة التباعد هنا
    _buildTitleText(), 
    const SizedBox(height: 50), // زيادة التباعد قبل الأزرار
    _buildButtonsRow(context), 
  ],
),
        ),
      ),
    );
  }

  // ===================================================
  // ✅ الدوال الفرعية (Methods) لازم تكون داخل الـ class هنا
  // ===================================================

  // خطوة 2: بناء صف الصورتين (Two Images in a Row)
// في دالة _buildImagesRow()

Widget _buildImagesRow() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      // تدوير الحواف باستخدام ClipRRect
      ClipRRect(
        borderRadius: BorderRadius.circular(15.0), // نصف قطر التدوير
        child: const SizedBox(
          height: 120, // زودنا الحجم شوية
          width: 120, 
          child: Image(
            image: AssetImage('assets/images/local_product.jpg'),
            fit: BoxFit.cover,
          ),
        ),
      ),
      // تدوير حواف الصورة الثانية بنفس الطريقة
      ClipRRect(
        borderRadius: BorderRadius.circular(15.0),
        child: const SizedBox(
          height: 120, // زودنا الحجم شوية
          width: 120,
          child: Image(
            image: NetworkImage('https://images.unsplash.com/photo-1541596993953-970dd2ffdbdb?q=80&w=1468&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'), 
            fit: BoxFit.cover,
          ),
        ),
      ),
    ],
  );
}

  // خطوة 3: بناء النص بالخط المخصص (Custom Styled Text)
  Widget _buildTitleText() {
    return const Text(
      'Explore Our Shop',
      style: TextStyle(
        fontFamily: 'Suwannaphum', // اسم الـ family اللي ضفناه
        fontSize: 32, // Custom font size
        fontWeight: FontWeight.w900, // Bold
        color: Colors.deepPurple, // Colored
      ),
    );
  }

  // خطوة 4: بناء صف الأزرار (Row of Buttons) والـ Navigation
  Widget _buildButtonsRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // زر Sign-up
        ElevatedButton(
          onPressed: () {
            // Navigator: بينقل لصفحة الـ Sign Up
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SignUpScreen(),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
            backgroundColor: Colors.blueAccent,
            shape: RoundedRectangleBorder( 
      borderRadius: BorderRadius.circular(10), // حواف دائرية للزر
    ),
          ),
          child: const Text(
            'Sign-up',
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
        ),

        // زر Sign-in
        ElevatedButton(
          onPressed: () {
            // Navigator: بينقل لصفحة الـ Sign In
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SignInScreen(),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
            backgroundColor: Colors.green,
            shape: RoundedRectangleBorder( 
      borderRadius: BorderRadius.circular(10), // حواف دائرية للزر
    ),
          ),
          child: const Text(
            'Sign-in',
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
        ),
      ],
    );
  }
}
