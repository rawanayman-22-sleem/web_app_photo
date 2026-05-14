import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:web_app_photo/view/screens/home/home_body.dart';
import '../../../core/internet_dialog.dart';
import '../../../view_model/internet_provider.dart';
import '../../../view_model/photo_view_model.dart';
import '../../widgets/custom_search.dart';
import '../../../model/photo_model.dart';


class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final ValueNotifier<String> searchNotifier = ValueNotifier('');

  @override
  Widget build(BuildContext context) {

    final internet = context.watch<InternetProvider>();

    if (!internet.isConnected) {
      return Scaffold(
        body: NoInternetDialog(),
      );
    }

    final photos = context.watch<List<PhotoModel>>();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        elevation: 0,
        title: const Text(
          'Home Photos',
          style: TextStyle(fontSize: 20),
        ),
        // actions: [
        //   IconButton(
        //     icon: Icon(
        //       context.watch<ThemeProvider>().isDark
        //           ? Icons.dark_mode
        //           : Icons.light_mode,
        //     ),
        //     onPressed: () {
        //       context.read<ThemeProvider>().toggleTheme();
        //     },
        //   ),
        // ],
      ),

      body: Column(
        children: [
          CustomButtonSearch(
            searchNotifier: searchNotifier,
          ),

          Expanded(
            child: ValueListenableBuilder(
              valueListenable: searchNotifier,
              builder: (context, search, child) {

                final filteredPhotos = photos.where(
                      (photo) => photo.namePhoto
                      .toLowerCase()
                      .contains(search.toLowerCase()),
                ).toList();

                final provider = context.read<PhotoViewModel>();

                return StreamBuilder<List<PhotoModel>>(
                  stream: provider.getFavorites(),

                  builder: (context, snapshot) {
                    final favorites = snapshot.data ?? [];

                    return ListView.builder(
                      itemCount: filteredPhotos.length,
                      itemBuilder: (context, index) {
                        final photo = filteredPhotos[index];

                        return HomeBody(
                          photo: photo,
                          favorites: favorites,
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}