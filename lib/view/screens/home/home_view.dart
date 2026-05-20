import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:web_app_photo/view/screens/home/home_body.dart';
import '../../../core/internet_dialog.dart';
import '../../../l10n/app_localizations.dart';
import '../../../view_model/internet_provider.dart';
import '../../../view_model/language_provider.dart';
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

    final provider = context.read<PhotoViewModel>();
    final box = Hive.box<PhotoModel>('favorites');

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
       // title: const Text('Home Photos'),
        title: Text( AppLocalizations.of(context)!.homeScreen, ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.language , color: Colors.white, size: 22,),
            onSelected: (value) {
              if (value == 'ar') {
                context.read<LanguageProvider>().setLocale(const Locale('ar'));
              } else {
                context.read<LanguageProvider>().setLocale(const Locale('en'));
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'en',
                child: Text('English'),
              ),
              PopupMenuItem(
                value: 'ar',
                child: Text('العربية'),
              ),
            ],
          ),
        ],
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