import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/internet_dialog.dart';
import '../../../model/photo_model.dart';
import '../../../view_model/internet_provider.dart';
import '../../../view_model/photo_view_model.dart';
import 'favorite_body.dart';


class FavoriteView extends StatefulWidget {
  const FavoriteView({super.key});

  @override
  State<FavoriteView> createState() => _FavoriteViewState();
}

class _FavoriteViewState extends State<FavoriteView> {

  @override
  Widget build(BuildContext context) {

    final internet = context.watch<InternetProvider>();

    if (!internet.isConnected) {
      return Scaffold(
        body: NoInternetDialog(),
      );
    }

    final provider = context.watch<PhotoViewModel>();

    return Scaffold(
       backgroundColor: Colors.white,
      // Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text('Favorite Photos'),
      ),

      body: StreamBuilder<List<PhotoModel>>(
        stream: provider.getFavorites(),
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {

            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text("Something went wrong"),
            );
          }

          final favorites = snapshot.data ?? [];
          if (favorites.isEmpty) {

            return const Center(
              child: Text("No Favorite Photos"),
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
// class FavoriteView extends StatefulWidget {
//   const FavoriteView({super.key});
//
//   @override
//   State<FavoriteView> createState() => _FavoriteViewState();
// }
// class _FavoriteViewState extends State<FavoriteView> {
//
//   @override
//   Widget build(BuildContext context) {
//
//     final internet = context.watch<InternetProvider>();
//
//     if (!internet.isConnected) {
//       return Scaffold(
//         body: NoInternetDialog(),
//       );
//     }
//
//     final provider = context.watch<PhotoViewModel>();
//
//     return Scaffold(
//       backgroundColor: Theme.of(context).scaffoldBackgroundColor,
//       appBar: AppBar(
//         backgroundColor: Colors.blueAccent,
//         title: const Text('Favorite Photos'),
//       ),
//
//       body: ListView.builder(
//         itemCount: provider.selectphoto.length,
//         itemBuilder: (context, index) {
//           final photo = provider.selectphoto[index];
//
//           return FavoriteBody(photo: photo);
//         },
//       ),
//     );
//   }
// }