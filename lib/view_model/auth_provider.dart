import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';
import 'package:web_app_photo/view_model/photo_view_model.dart';


class AuthenticationProvider extends ChangeNotifier {

  final FirebaseAuth auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  bool isLoading = false;
  String? errorMessage;
  User? get currentUser => auth.currentUser;  //Check data user

  Future<bool> signUp({
    required String name,
    required String email,
    required String password,
    required String phone,
    required int age,
  }) async {

    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      final userCredential = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = userCredential.user!.uid;
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        "name": name,
        "email": email,
        "phone": phone,
        "age": age,
        "uid": uid,
      });

      return true;

    } on FirebaseAuthException catch (e) {
      errorMessage = e.message;
      return false;

    } catch (e) {
      errorMessage = e.toString();
      return false;

    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> signIn({
    required String email,
    required String password,
  }) async {

    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return true; }

    on FirebaseAuthException catch (e) {
      errorMessage = e.message;
      return false; }
    catch (e) {
      errorMessage = e.toString();
      return false; }
    finally {
      isLoading = false;
      notifyListeners();
    }
  }
  Future<String?> signInWithGoogleSmart() async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) return null;
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await auth.signInWithCredential(credential);
      final user = userCredential.user;
      if (user == null) return null;

      final userDoc = FirebaseFirestore.instance
          .collection("users")
          .doc(user.uid);

      final docSnapshot = await userDoc.get();

      if (docSnapshot.exists && docSnapshot.data() != null) {
        return "login";
      } else {
        await userDoc.set({
          "uid": user.uid,
          "name": user.displayName ?? "",
          "email": user.email ?? "",
          "phone": "",
          "age": 0,
          "imageUrl": user.photoURL ?? "",
          "provider": "google",
          "profileCompleted": false,
        });
        return "new";
      }

    } catch (e) {
      debugPrint("Google SignIn Error");
      errorMessage = e.toString();
      return null;

    } finally {

      isLoading = false;
      notifyListeners();
    }
  }
  Future<bool> signOut(BuildContext context) async {
    try {

      isLoading = true;
      errorMessage = null;
      notifyListeners();
      await context.read<PhotoViewModel>().clearFavorites();
      await _googleSignIn.signOut();
      await auth.signOut();
      return true; }

    catch (e) {
      errorMessage = e.toString();
      return false; }

    finally {
      isLoading = false;
      notifyListeners();
    }
  }
}