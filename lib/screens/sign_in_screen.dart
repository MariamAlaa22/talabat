// lib/screens/sign_in_screen.dart

import 'package:flutter/material.dart';
import 'shopping_home_screen.dart'; // استدعاء شاشة الهوم

// -------------------------------------------------------------
// 1. SignInScreen: The main StatefulWidget
// -------------------------------------------------------------
class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState(); 
}

// -------------------------------------------------------------
// 2. _SignInScreenState: The State Class
// -------------------------------------------------------------
class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>(); 
  
  // controllers لحقلين فقط: Email و Password
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // -----------------------------------------------------------
  // الدوال المسؤولة عن الـ Logic
  // -----------------------------------------------------------

  // دالة الإرسال الرئيسية (مربوطة بزر Sign In)
  void _submitSignInForm() {
    if (_formKey.currentState!.validate()) { 
      // إذا كل الحقول صالحة
      _showSuccessDialog();
    }
  }

  // دالة عرض رسالة النجاح
  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Welcome Back!'),
          // رسالة النجاح المختلفة لـ Sign-In (Requirement 56)
          content: const Text('Account sign-in successfully'), 
          actions: <Widget>[
            TextButton(
              child: const Text('Close'),
              onPressed: () {
                Navigator.pop(context); 
                _navigateToShoppingHome(); // الانتقال بنفس الـ Transition
              },
            ),
          ],
        );
      },
    );
  }

  // دالة الانتقال بالـ Fade Transition المطلوبة
  void _navigateToShoppingHome() {
    Navigator.pushReplacement( 
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 600),
        pageBuilder: (context, animation, secondaryAnimation) => 
            const ShoppingHomePage(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
      ),
    );
  }

  // -----------------------------------------------------------
  // الدوال المسؤولة عن بناء الـ Widgets والـ Validation
  // -----------------------------------------------------------

  // 1. Email (شرط: يحتوي على @)
  Widget _buildEmailField() {
    return TextFormField(
      controller: _emailController,
      decoration: const InputDecoration(labelText: 'Email'),
      keyboardType: TextInputType.emailAddress,
      validator: (value) {
        if (value == null || value.isEmpty || !value.contains('@')) {
          return 'Email must include @.'; 
        }
        return null;
      },
    );
  }

  // 2. Password (شرط: 6 حروف على الأقل)
  Widget _buildPasswordField() {
    return TextFormField(
      controller: _passwordController,
      obscureText: true, 
      decoration: const InputDecoration(labelText: 'Password'),
      validator: (value) {
        if (value == null || value.isEmpty || value.length < 6) {
          return 'Password must be at least 6 characters.'; 
        }
        return null;
      },
    );
  }

  // -----------------------------------------------------------
  // دالة الـ Build الرئيسية
  // -----------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign In')),
      body: SingleChildScrollView( 
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey, 
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // حقول الإدخال
              _buildEmailField(),
              const SizedBox(height: 20),
              _buildPasswordField(),
              const SizedBox(height: 30),
              // زر الإرسال
              ElevatedButton(
                onPressed: _submitSignInForm, 
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  backgroundColor: Colors.teal, // لون مختلف عشان يبدو "Smart"
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Sign In'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}