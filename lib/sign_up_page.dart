import 'package:flutter/material.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const Icon(Icons.directions_car_filled, size: 50, color: Color(0xFF4CAF50)),
              const SizedBox(height: 20),
              const Text('Sign Up', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              _buildField('Full Name'),
              const SizedBox(height: 15),
              _buildField('Email Address'),
              const SizedBox(height: 15),
              _buildField('Password', isPass: true),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity, height: 55,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF4CAF50), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))),
                  child: const Text('Sign up', style: TextStyle(color: Colors.white)),
                ),
              ),
              const SizedBox(height: 15),
              TextButton(onPressed: () => Navigator.pop(context), child: const Text('Already have an account? Login', style: TextStyle(color: Color(0xFF4CAF50)))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(String hint, {bool isPass = false}) {
    return TextField(
      obscureText: isPass,
      decoration: InputDecoration(labelText: hint, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
    );
  }
}