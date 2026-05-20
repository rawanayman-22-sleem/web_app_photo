import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';
import '../../../../model/user_model.dart';
import '../../../../view_model/profile_images_provider.dart';


class ProfileController {
  final user = FirebaseAuth.instance.currentUser;

  Future<void> syncUser() async {  // save data local + offline in Hive
    if (user == null) return;

    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user!.uid)
        .get();
    if (!doc.exists) return;

    final newUser = UserModel.fromJson(doc.data()!);
    final box = Hive.box<UserModel>('user');  // Hive data local  open
    final oldUser = box.get(user!.uid);  // data local

    await box.put(   // Merge Firebase data with Hive data without deleting the local image
      user!.uid,
      newUser.copyWith(
        imageUrl: oldUser?.imageType == "file"
            ? oldUser!.imageUrl
            : newUser.imageUrl,
        imageType: oldUser?.imageType == "file"
            ? "file"
            : newUser.imageType,
      ),
    );
  }
  Future<void> handleFileImage(   // save and show image + upload Firebase
      BuildContext context, File file,) async {
    if (user == null) return;
    final box = Hive.box<UserModel>('user');
    final oldUser = box.get(user!.uid);

    if (oldUser != null) {
      await box.put(   // update Hive
        user!.uid,
        oldUser.copyWith(
          imageUrl: file.path,
          imageType: "file",
        ),
      );
    }
    final provider = context.read<ProfileProvider>();
    //  upload image Firebase Storage + save URL + save Firestore
    await provider.uploadProfileImage(file);
  }

  Future<void> handleAssetImage(String asset) async {
    if (user == null) return;
    final box = Hive.box<UserModel>('user');
    final oldUser = box.get(user!.uid);

    if (oldUser != null) {
      await box.put(
        user!.uid,
        oldUser.copyWith(
          imageUrl: asset,
          imageType: "asset",
        ),
      );
    }
    await FirebaseFirestore.instance
        .collection('users')
        .doc(user!.uid)
        .update({
      "imageUrl": asset,
      "imageType": "asset",
    });
  }
  ImageProvider getImage(UserModel userModel) {
    if (userModel.imageUrl.isEmpty) {
      return const AssetImage(""); }

    if (userModel.imageType == "file") {
      return FileImage(File(userModel.imageUrl)); }

    if (userModel.imageType == "network" || userModel.imageUrl.startsWith("http")) {
      return NetworkImage(userModel.imageUrl); }

    return AssetImage(userModel.imageUrl);
  }
}