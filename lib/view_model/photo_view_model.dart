import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:web_app_photo/model/photo_model.dart';
import 'package:flutter/material.dart';


class PhotoViewModel extends ChangeNotifier {

  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  final FirebaseAuth auth = FirebaseAuth.instance;

  // Add Favorite
  // =========================

  Future<void> addPhoto(PhotoModel photo) async {

    final user = auth.currentUser;
    if (user == null) return;
    await firestore
        .collection("users")
        .doc(user.uid)
        .collection("favorites")
        .doc(photo.id)
        .set(photo.toJson());
  }

  // Remove Favorite
  // =========================
  Future<void> removePhoto(PhotoModel photo) async {

    final user = auth.currentUser;
    if (user == null) return;
    await firestore
        .collection("users")
        .doc(user.uid)
        .collection("favorites")
        .doc(photo.id)
        .delete();
  }

  // Get Favorites
  // =========================
  Stream<List<PhotoModel>> getFavorites() {

    final user = auth.currentUser;

    if (user == null) {
      return Stream.value([]);
    }

    return firestore
        .collection("users")
        .doc(user.uid)
        .collection("favorites")
        .snapshots()
        .map((snapshot) {

      return snapshot.docs.map((doc) {
        return PhotoModel.fromJson(
          doc.data(),
          id: doc.id,
        );
      }).toList();
    });
  }

  // Check Favorite
  // =========================
  bool isSelected(
      PhotoModel photo,
      List<PhotoModel> favorites,
      )
  {
    return favorites.any((p) => p.id == photo.id,
    );
  }

  // All Photos
  // =========================
  Stream<List<PhotoModel>> fetchPhotos() {
    return firestore
        .collection('photos')
        .snapshots()
        .map((snapshot) {

      return snapshot.docs.map((doc) {
        return PhotoModel.fromJson(
          doc.data(),
          id: doc.id,
        );
      }).toList();
    });
  }
}