import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:web_app_photo/model/photo_model.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class PhotoViewModel extends ChangeNotifier {

  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;
  Box<PhotoModel> get _box => Hive.box<PhotoModel>('favorites');

  Future<void> addPhoto(PhotoModel photo) async {
    final user = auth.currentUser;
    if (user == null) return;

    await firestore
        .collection("users")
        .doc(user.uid)
        .collection("favorites")
        .doc(photo.id)
        .set(photo.toJson());

    await _box.put(photo.id, photo);
    notifyListeners();
  }

  Stream<List<PhotoModel>> fetchPhotos() {
    return FirebaseFirestore.instance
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

  // Server + Local
  Future<void> removePhoto(PhotoModel photo) async {
    final user = auth.currentUser;
    if (user == null) return;
      await firestore
        .collection("users")
        .doc(user.uid)
        .collection("favorites")
        .doc(photo.id)
        .delete();

    // Delete from Hive
    await _box.delete(photo.id);
    notifyListeners();
  }

  // Get Favorites Local  no internet
  List<PhotoModel> getFavorites() {
    return _box.values.toList();
  }

  // Sync from Server → Local
  Future<void> syncFavorites() async {
    final user = auth.currentUser;
    if (user == null) return;

    final snapshot = await firestore
        .collection("users")
        .doc(user.uid)
        .collection("favorites")
        .get();

    for (var doc in snapshot.docs) {
      final photo = PhotoModel.fromJson(
        doc.data(),
        id: doc.id,
      );
      _box.put(photo.id, photo);
    }
    notifyListeners();
  }

  // Check Favorite
  bool isSelected(PhotoModel photo) {
    return _box.containsKey(photo.id);
  }

  // Delete Fav. logout
  Future<void> clearFavorites() async {
    await _box.clear();
    notifyListeners();
  }
}