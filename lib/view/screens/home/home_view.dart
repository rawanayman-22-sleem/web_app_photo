import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:web_app_photo/view/screens/home/home_body.dart';
import '../../../core/internet_dialog.dart';
import '../../../view_model/internet_provider.dart';
import '../../../view_model/photo_view_model.dart';
import '../../widgets/custom_appBar.dart';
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

    final provider = context.read<PhotoViewModel>();
    final box = Hive.box<PhotoModel>('favorites');
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.white,
      //  backgroundColor: Colors.white,
      appBar: CustomAppBar(),

      body: Column(
        children: [
          CustomButtonSearch(
            searchNotifier: searchNotifier,
          ),

          Expanded(
            child: ValueListenableBuilder(
              valueListenable: searchNotifier,
              builder: (context, search, child) {

                return StreamBuilder<List<PhotoModel>>(
                  stream: provider.fetchPhotos(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                    final photos = snapshot.data ?? [];
                    final filteredPhotos = photos.where((photo) {
                      return photo.namePhotoAr
                          .toLowerCase()
                          .contains(search.toLowerCase()) || photo.namePhotoEn
                              .toLowerCase()
                              .contains(search.toLowerCase());
                    }).toList();

                    return ValueListenableBuilder(
                      valueListenable: box.listenable(),
                      builder: (context, Box<PhotoModel> favBox, _) {
                        final favorites = favBox.values.toList();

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
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}