import 'package:flutter/material.dart';
import 'sign_up_page.dart';
import 'forgot_password.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // اللوجو الصغير فوق
              const Icon(Icons.directions_car_filled, size: 60, color: Color(0xFF4CAF50)),
              const SizedBox(height: 30),
              const Text(
                'Welcome Back\nReady to hit the road.',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF2E2E2E)),
              ),
              const SizedBox(height: 40),
              // حقل الإيميل
              TextField(
                decoration: InputDecoration(
                  labelText: 'Email/Phone Number',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 20),
              // حقل الباسورد
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  suffixIcon: const Icon(Icons.visibility_off_outlined),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              // نسيت كلمة السر
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const ForgotPasswordPage()));
                  },
                  child: const Text('Forgot Password', style: TextStyle(color: Colors.grey)),
                ),
              ),
              const SizedBox(height: 20),
              // زرار Login
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4CAF50),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  child: const Text('Log in', style: TextStyle(color: Colors.white, fontSize: 18)),
                ),
              ),
              const SizedBox(height: 15),
              // زرار Sign Up
              SizedBox(
                width: double.infinity,
                height: 55,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const SignUpPage()));
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF4CAF50)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  child: const Text('Sign up', style: TextStyle(color: Color(0xFF4CAF50), fontSize: 18)),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Center(child: Text('Or', style: TextStyle(color: Colors.grey))),
              ),
              // أزرار Apple و Google
              SocialButton(icon: Icons.apple, label: 'Apple pay'),
              const SizedBox(height: 15),
              SocialButton(icon: Icons.g_mobiledata, label: 'Google Pay', isGoogle: true),
            ],
          ),
        ),
      ),
    );
  }
}

// ويدجت صغير للأزرار الاجتماعية عشان منكررش الكود
class SocialButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isGoogle;
  const SocialButton({super.key, required this.icon, required this.label, this.isGoogle = false});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: Icon(icon, color: Colors.black, size: 30),
        label: Text(label, style: const TextStyle(color: Colors.black, fontSize: 16)),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFF1F1F1),
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
      ),
    );
  }
}