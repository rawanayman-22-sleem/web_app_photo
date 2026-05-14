import 'package:flutter/material.dart';
import 'package:web_app_photo/view/widgets/card_favorite.dart';
import '../../../model/photo_model.dart';

class FavoriteBody extends StatelessWidget {
   const FavoriteBody({
      super.key,
      required this.photo,
      required this.favorites,
   });

   final PhotoModel photo;
   final List<PhotoModel> favorites;

   @override
   Widget build(BuildContext context) {
      return FavoriteCardPhoto(
         photos: photo,
         favorites: favorites,
      );
   }
}