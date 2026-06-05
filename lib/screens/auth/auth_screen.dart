import 'package:flutter/material.dart';
import '../../widgets/app_shell.dart';
import '../../core/colors.dart';

class AuthScreen extends StatelessWidget {
  final String title;
  final String button;
  final String switchText;
  final bool showName;
  final VoidCallback onSwitch;
  final VoidCallback onSubmit;

  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController? nameController;

  const AuthScreen({
    super.key,
    required this.title,
    required this.button,
    required this.showName,
    required this.switchText,
    required this.onSwitch,
    required this.onSubmit,
    required this.emailController,
    required this.passwordController,
    this.nameController,
  });

  InputDecoration _input(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: AppShell(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 30),

                const Icon(
                  Icons.public,
                  size: 58,
                  color: AppColors.blue,
                ),

                const SizedBox(height: 22),

                Text(
                  title.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                  ),
                ),

                const SizedBox(height: 28),

                if (showName) ...[
                  TextField(
                    controller: nameController,
                    decoration: _input(
                      'Full name',
                      Icons.person_outline,
                    ),
                  ),
                  const SizedBox(height: 14),
                ],

                TextField(
                  controller: emailController,
                  decoration: _input(
                    'Email address',
                    Icons.email_outlined,
                  ),
                ),

                const SizedBox(height: 14),

                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: _input(
                    'Password',
                    Icons.lock_outline,
                  ),
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: FilledButton(
                    onPressed: onSubmit,
                    child: Text(button),
                  ),
                ),

                Center(
                  child: TextButton(
                    onPressed: onSwitch,
                    child: Text(switchText),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}