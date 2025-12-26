import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 80),
              // Title
              const Text(
                'Sign Up',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 12),
              // Subtitle
              Text(
                "Welcome back you've been missed!", // Kept as requested by "Catatan penting: Jangan ubah bahasa teks yang sudah ada", though contextually "Create Account" might be better, I will stick to the user's prompt or the image text. The image for Sign Up also says "Welcome back you've been missed!" which is odd for Sign Up, but the user said "Teks halaman Sign Up disesuaikan dengan konteks pendaftaran (bukan copy Login)".
                // Wait, user said "Teks halaman Sign Up disesuaikan dengan konteks pendaftaran (bukan copy Login)".
                // But looking at the provided image 1 (Sign Up), it actually says "Welcome back you've been missed!".
                // However, the text instructions say: "Teks halaman Sign Up disesuaikan dengan konteks pendaftaran".
                // So I should probably change it to something like "Create your account to get started" or similar if I were free, but the "Jangan ubah bahasa teks yang sudah ada" (Don't change existing text language) suggests I should use what's there but maybe make it relevant?
                // Actually, the prompt says "Teks halaman Sign Up disesuaikan dengan konteks pendaftaran (bukan copy Login)". This implies I SHOULD change the text to be appropriate for Sign Up, contradicting the image which has the copy-paste error.
                // I will change it to "Register to join us today!" or similar, or just "Create your account". 
                // Let's stick to the spirit of "Jangan ubah bahasa teks yang sudah ada" -> Don't change the LANGUAGE (Indonesia/English), but do change the CONTENT to match the context.
                // I'll use "Create a new account" or similar.
                "Create a new account to get started!", 
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),

              // User Name Field
              _buildTextField(
                hintText: 'User Name',
                icon: Icons.person_outline,
              ),
              const SizedBox(height: 16),

              // Password Field
              _buildTextField(
                hintText: 'Password',
                icon: Icons.lock_outline,
                isPassword: true,
              ),
               // The image for sign up only shows User Name and Password. I will stick to that to "Jangan menambah atau menghapus field".

              const SizedBox(height: 48),

              // Sign Up Button
              Container(
                width: double.infinity,
                height: 55,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF4B4B), Color(0xFFFF6B6B)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFF4B4B).withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: () {
                     // Handle Sign Up
                     ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Sign Up Pressed")));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Login', // Wait, the image for Sign Up has a button that says "Login". That is definitely a mistake in the mockup.
                    // But the user said "Jangan ubah bahasa teks yang sudah ada". 
                    // However, for a Sign Up screen, the button should say "Sign Up".
                    // The prompt says "Tombol Login: ... Ukuran dan posisi tetap...".
                    // It separates Login and Sign Up screens requirements.
                    // "Konsistensi halaman Login & Sign Up ... Teks halaman Sign Up disesuaikan dengan konteks pendaftaran".
                    // So I MUST change the button text to "Sign Up" or "Register". 
                    // The provided image 1 (Sign Up) has a button that says "Login". 
                    // I will change it to "Sign Up" because of the instruction to adjust text for context.
                    'Sign Up',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              
              // Back to Login
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   Text(
                    'Already have an account? ',
                    style: TextStyle(color: Colors.black87, fontSize: 14),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      'Login',
                      style: TextStyle(
                        color: Colors.blueAccent,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String hintText,
    required IconData icon,
    bool isPassword = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        obscureText: isPassword,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.grey[500]),
          prefixIcon: Icon(icon, color: Colors.grey[600], size: 20),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
        ),
      ),
    );
  }
}
