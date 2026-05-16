import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginViewmodel extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  
  bool obscurePassword = true;
  bool isLoading = false;

  void togglePasswordVisibility() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  Future<bool> fazerLogin(String email, String senha) async {
    isLoading = true;
    notifyListeners();

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.trim(),
        password: senha.trim(),
      );
      
      isLoading = false;
      notifyListeners();
      return true; 
      
    } on FirebaseAuthException catch (e) {
      isLoading = false;
      notifyListeners();
      print("Erro no Firebase: ${e.message}");
      return false;
    }
  }
  
}