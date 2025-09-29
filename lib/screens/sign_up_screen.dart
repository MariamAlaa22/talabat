// lib/screens/sign_up_screen.dart

import 'package:flutter/material.dart';
// يجب ان يكون الملف ده موجود في lib/screens
import 'shopping_home_screen.dart'; 

// -------------------------------------------------------------
// 1. SignUpScreen: The main StatefulWidget (الهيكل الخارجي)
// -------------------------------------------------------------
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  // ده اللي بيصنع الـ State اللي بيحفظ بيانات الشاشة
  State<SignUpScreen> createState() => _SignUpScreenState(); 
}

// -------------------------------------------------------------
// 2. _SignUpScreenState: The State Class (الـ Logic والـ UI)
// -------------------------------------------------------------
class _SignUpScreenState extends State<SignUpScreen> {
  // مفتاح Form لتمكين الـ validation
  final _formKey = GlobalKey<FormState>(); 
  
  // Controllers: للوصول إلى محتوى الحقول
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  // -----------------------------------------------------------
  // الدوال المسؤولة عن الـ Logic
  // -----------------------------------------------------------

  // دالة الإرسال الرئيسية (مربوطة بزر Create Account)
  void _submitSignUpForm() {
    // تشغيل الـ validation على كل الحقول
    if (_formKey.currentState!.validate()) { 
      // إذا كل الحقول صالحة
      _showSuccessDialog();
    }
  }

  // دالة عرض رسالة النجاح (Dialog)
  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Success!'),
          content: const Text('Account created successfully'), // متطلب الـ PDF
          actions: <Widget>[
            TextButton(
              child: const Text('Close'),
              onPressed: () {
                Navigator.pop(context); // قفل الـ Dialog
                _navigateToShoppingHome(); // الانتقال بالـ Transition
              },
            ),
          ],
        );
      },
    );
  }

  // دالة الانتقال بالـ Fade Transition المطلوبة (Requirement 3)
  void _navigateToShoppingHome() {
    Navigator.pushReplacement( 
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 600),
        pageBuilder: (context, animation, secondaryAnimation) => 
            const ShoppingHomePage(), // الشاشة الهدف
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          // تطبيق تأثير الـ Fade In/Out
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
      ),
    );
  }

  // -----------------------------------------------------------
  // الدوال المسؤولة عن بناء الـ Widgets والـ Validation (Requirement 2-A)
  // -----------------------------------------------------------

  // 1. Full Name (شرط: أول حرف UpperCase)
  Widget _buildFullNameField() {
    return TextFormField(
      controller: _fullNameController,
      decoration: const InputDecoration(labelText: 'Full Name'),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your full name.';
        }
        // التحقق من أن أول حرف UpperCase (Requirement 46)
        if (value.trim().isNotEmpty && value.trim()[0] != value.trim()[0].toUpperCase()) {
          return 'First letter must be uppercase.'; 
        }
        return null;
      },
    );
  }

  // 2. Email (شرط: يحتوي على @)
  Widget _buildEmailField() {
    return TextFormField(
      controller: _emailController,
      decoration: const InputDecoration(labelText: 'Email'),
      keyboardType: TextInputType.emailAddress,
      validator: (value) {
        // التحقق من وجود @ (Requirement 47)
        if (value == null || value.isEmpty || !value.contains('@')) {
          return 'Email must include @.'; 
        }
        return null;
      },
    );
  }

  // 3. Password (شرط: 6 حروف على الأقل)
  Widget _buildPasswordField() {
    return TextFormField(
      controller: _passwordController,
      obscureText: true, 
      decoration: const InputDecoration(labelText: 'Password'),
      validator: (value) {
        // التحقق من الطول (Requirement 48)
        if (value == null || value.isEmpty || value.length < 6) {
          return 'Password must be at least 6 characters.'; 
        }
        return null;
      },
    );
  }

  // 4. Confirm Password (شرط: يطابق الباسورد)
  Widget _buildConfirmPasswordField() {
    return TextFormField(
      controller: _confirmPasswordController,
      obscureText: true,
      decoration: const InputDecoration(labelText: 'Confirm Password'),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please confirm your password.';
        }
        // مقارنة بالقيمة المدخلة في حقل الباسورد (Requirement 49)
        if (value != _passwordController.text) {
          return 'Must match password.'; 
        }
        return null;
      },
    );
  }

  // -----------------------------------------------------------
  // دالة الـ Build الرئيسية (الشكل العام)
  // -----------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up')),
      body: SingleChildScrollView( 
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey, 
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // حقول الإدخال
              _buildFullNameField(),
              const SizedBox(height: 20),
              _buildEmailField(),
              const SizedBox(height: 20),
              _buildPasswordField(),
              const SizedBox(height: 20),
              _buildConfirmPasswordField(),
              const SizedBox(height: 30),
              // زر الإرسال
              ElevatedButton(
                onPressed: _submitSignUpForm, 
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Create Account'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}