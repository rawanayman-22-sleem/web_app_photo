import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';


class ProfileProvider extends ChangeNotifier {

  bool isLoading = false;
  String? imageUrl;

  final FirebaseStorage _storage = FirebaseStorage.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> uploadProfileImage(File imageFile) async {

    try {
      isLoading = true;
      notifyListeners();

      final user = _auth.currentUser;

      if (user == null) {
        isLoading = false;
        notifyListeners();
        return;
      }

      final ref = _storage
          .ref()
          .child("profile_images")
          .child("${user.uid}.jpg");

      final task = ref.putFile(imageFile);
      final snapshot = await task;

      final url = await snapshot.ref.getDownloadURL();
      imageUrl = url;

      await _firestore  // update image not delete data
          .collection("users")
          .doc(user.uid)
          .set({
        "imageUrl": url,
      }, SetOptions(merge: true));

    } catch (e) {
      debugPrint(e.toString()); }

    finally {
      isLoading = false;
      notifyListeners();
    }
  }
}