import 'package:flutter/material.dart';
import '../viewmodels/signup_viewmodel.dart';
import '../models/user_model.dart';
import '../routes.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  _SignUpScreenState createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final vm = SignUpViewModel();
  final _form = GlobalKey<FormState>();

  final full = TextEditingController();
  final email = TextEditingController();
  final user = TextEditingController();
  final pass = TextEditingController();
  final addr = TextEditingController();
  final pin = TextEditingController();

  bool _saving = false;

  @override
  void dispose() {
    full.dispose();
    email.dispose();
    user.dispose();
    pass.dispose();
    addr.dispose();
    pin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2575FC), Color(0xFF6A11CB)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeOut,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.18),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: Colors.white.withOpacity(0.2)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 18,
                  )
                ],
              ),
              child: Form(
                key: _form,
                child: Column(
                  children: [
                    const Text(
                      "Create Account",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "Fill the details to sign up",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 28),

                    _buildInput(full, "Full Name", Icons.person, _req),
                    const SizedBox(height: 14),

                    _buildInput(
                      email,
                      "Email",
                      Icons.email,
                      _emailVal,
                      type: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 14),

                    _buildInput(user, "Username", Icons.account_circle, _req),
                    const SizedBox(height: 14),

                    _buildInput(
                      pass,
                      "Password",
                      Icons.lock,
                      _passVal,
                      obscure: true,
                    ),
                    const SizedBox(height: 14),

                    _buildInput(addr, "Address", Icons.location_on, null),
                    const SizedBox(height: 14),

                    _buildInput(
                      pin,
                      "Pincode",
                      Icons.pin,
                      null,
                      type: TextInputType.number,
                    ),

                    const SizedBox(height: 22),

                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _saving
                            ? null
                            : () async {
                          if (!_form.currentState!.validate()) return;

                          setState(() => _saving = true);

                          final u = UserModel(
                            fullName: full.text.trim(),
                            email: email.text.trim(),
                            username: user.text.trim(),
                            password: pass.text,
                            address: addr.text.trim(),
                            pincode: pin.text.trim(),
                          );

                          await vm.register(u);

                          setState(() => _saving = false);

                          Navigator.pushReplacementNamed(
                              context, Routes.login);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black87,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: _saving
                            ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.black,
                          ),
                        )
                            : const Text(
                          "Sign Up",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    TextButton(
                      onPressed: () => Navigator.pushReplacementNamed(
                          context, Routes.login),
                      child: const Text(
                        "Already have an account? Login",
                        style: TextStyle(color: Colors.white),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ---------- Input Builder ----------
  Widget _buildInput(
      TextEditingController c,
      String label,
      IconData icon,
      String? Function(String?)? validator, {
        bool obscure = false,
        TextInputType type = TextInputType.text,
      }) {
    return TextFormField(
      controller: c,
      validator: validator,
      obscureText: obscure,
      keyboardType: type,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.white),
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.white54),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.white),
        ),
      ),
    );
  }

  String? _req(String? v) => (v == null || v.isEmpty) ? 'Required' : null;
  String? _emailVal(String? v) => (v == null || !v.contains('@')) ? 'Enter valid email' : null;
  String? _passVal(String? v) => (v == null || v.length < 4) ? 'Min 4 chars' : null;
}
