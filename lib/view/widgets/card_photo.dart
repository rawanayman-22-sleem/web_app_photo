import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../model/photo_model.dart';
import '../../view_model/language_provider.dart';
import '../../view_model/photo_view_model.dart';
import '../screens/signup/signup_view.dart';
import 'full_image.dart';

class CardPhoto extends StatelessWidget {

  const CardPhoto({
    super.key,
    required this.photos,
    required this.favorites,
  });

  final PhotoModel photos;
  final List<PhotoModel> favorites;

  @override
  Widget build(BuildContext context) {

    final providerPhoto = context.read<PhotoViewModel>();
    final isFavSelected = favorites.any((p) => p.id == photos.id,);
    final lang = context.watch<LanguageProvider>().locale.languageCode;

    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallPhone = screenWidth < 350;
    final imageHeight = isSmallPhone ? 150 : 180;
    final fontScale = screenWidth < 380 ? 0.9 : 1.0;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: () {
        Navigator.push( context,
          MaterialPageRoute(
            builder: (_) => FullImageScreen(
              imageUrl: photos.urlPhoto,
            ),
          ),
        );
      },
      child: Card(
        color: isDark ? Colors.grey[860] : Colors.white60,
        // color: Colors.white60,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 0.5,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              child: Image.network(
                photos.urlPhoto,
                height: imageHeight *0.7,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              child: Text(
                photos.getName(lang),
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22 * fontScale,
                ),
              ),
            ),

            const SizedBox(height: 2),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 4,
              ),
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(
                        color: Colors.grey.shade300,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: IconButton(
                        icon: Icon(
                          isFavSelected
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: Colors.red,
                        ),
                        onPressed: () async {
                          final user = FirebaseAuth.instance.currentUser;
                          if (user == null) {
                            Navigator.push( context,
                              MaterialPageRoute( builder: (_) => const SignUpView(), ),
                            );
                            return;
                          }
                          if (isFavSelected) {
                            await providerPhoto.removePhoto(photos);
                          } else {
                            await providerPhoto.addPhoto(photos);
                          }
                        }
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

