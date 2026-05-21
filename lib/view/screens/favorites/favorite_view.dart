import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../l10n/app_localizations.dart';
import '../../../model/photo_model.dart';
import 'favorite_body.dart';

class FavoriteView extends StatefulWidget {
  const FavoriteView({super.key});
  @override
  State<FavoriteView> createState() => _FavoriteViewState();
}

class _FavoriteViewState extends State<FavoriteView> {

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<PhotoModel>('favorites');
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      //backgroundColor: Colors.white,
      backgroundColor: isDark ? Colors.black : Colors.white,

      appBar: AppBar(
        backgroundColor: isDark ? Colors.blue[900] : Colors.blueAccent,
       // title: const Text('Favorite Photos'),
        title: Text( AppLocalizations.of(context)!.favScreen, ),
      ),

      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, Box<PhotoModel> box, _) {
          final favorites = box.values.toList();
          if (favorites.isEmpty) {
            return  Center(
              child:
                  Text( AppLocalizations.of(context)!.noFoundFav)
             // Text("No Favorite Photos"),
            );
          }
          return ListView.builder(
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final photo = favorites[index];
              return FavoriteBody(
                photo: photo,
                favorites: favorites,
              );
            },
          );
        },
      ),
    );
  }
}