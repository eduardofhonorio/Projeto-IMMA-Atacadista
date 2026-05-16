
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RegisterViewModel {
  Future<bool> salvarUsuario(String nome, String email, String senha) async {
    try {
      final result = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email.trim(),
        password: senha.trim(),
      );

      await FirebaseFirestore.instance
          .collection('users')
          .doc(result.user!.uid)
          .set({
        'email': result.user!.email,
        'name': nome, 
      });

      return true; 
    } catch (e) {
      print("Erro ao cadastrar: $e");
      return false; 
    }
  }
}