import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../model/photo_model.dart';
import '../../view_model/language_provider.dart';
import '../../view_model/photo_view_model.dart';
import '../../view_model/counter_view_model.dart';
import 'full_image.dart';

class FavoriteCardPhoto extends StatelessWidget {
  const FavoriteCardPhoto({
    super.key,
    required this.photos,
    required this.favorites,
  });
  final PhotoModel photos;
  final List<PhotoModel> favorites;

  @override
  Widget build(BuildContext context) {

    final providerPhoto = context.read<PhotoViewModel>();
    final isFavSelected = favorites.any( (p) => p.id == photos.id,);
    final lang = context.watch<LanguageProvider>().locale.languageCode;
    final id = photos.id.toString();

    final screenWidth = MediaQuery.of(context).size.width;
    final fontScale = screenWidth < 380 ? 0.9 : 1.0;
    final isSmallPhone = screenWidth < 350;
    final imageHeight = isSmallPhone ? 150 : 180;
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
         // color: Colors.white12,
         shape: RoundedRectangleBorder(
           borderRadius: BorderRadius.circular(16),
         ),
         elevation: 0.5,
         child: Column(
           crossAxisAlignment: CrossAxisAlignment.stretch,
           children: [

             ClipRRect(
               borderRadius: const BorderRadius.vertical(
                 top: Radius.circular(16),
               ),
                child: CachedNetworkImage(
                  imageUrl: photos.urlPhoto,
                  height: imageHeight *1.1,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorWidget: (context, url, error) {
                   // print("IMAGE ERROR: $error");
                    //print("URL: $url");
                    return const Icon(Icons.broken_image);
                  },
                )
             ),
             Padding(
               padding: const EdgeInsets.symmetric(
                 horizontal: 12,
                 vertical: 8,
               ),
               child: Text(
                 photos.getName(lang),
                 textAlign: TextAlign.center,
                 style: TextStyle(
                   fontWeight: FontWeight.bold,
                   fontSize: 22 * fontScale,
                 ),
               ),
             ),
             Row(
               children: [
                 IconButton(
                   icon: const Icon(
                     Icons.delete_forever_rounded,
                     color: Colors.red,
                   ),
                   onPressed: () {
                     if (isFavSelected) {
                       providerPhoto.removePhoto(photos);
                       context.read<CounterViewModel>().remove(id);
                     }
                   },
                 ),
               ],
             ),
           ],
         ),
       ),
     );
  }
}