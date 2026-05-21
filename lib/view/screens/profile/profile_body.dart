import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:web_app_photo/view/widgets/Current_nav_bar.dart';
import '../../../l10n/app_localizations.dart';
import '../../../model/user_model.dart';
import '../../../view_model/auth_provider.dart';
import '../../widgets/image_picker_options.dart';
import '../../widgets/list_profile.dart';
import '../favorites/favorite_view.dart';
import 'controller/profile_controller.dart';

class ProfileBody extends StatefulWidget {
  const ProfileBody({super.key});

  @override
  State<ProfileBody> createState() => _ProfileBodyState();
}

class _ProfileBodyState extends State<ProfileBody> {

  final controller = ProfileController();
  @override
  void initState() {
    super.initState();
    controller.syncUser();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final user = controller.user;
    if (user == null) {
      return Center(
        child: Text( AppLocalizations.of(context)!.nouserfound),
      );
    }
    final box = Hive.box<UserModel>('user');

    return ValueListenableBuilder(
      valueListenable: box.listenable(),
      builder: (context, Box<UserModel> box, _) {
        final userModel = box.get(user.uid);

        if (userModel == null) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Card(
              color: isDark ? Colors.blue[900] : Colors.blueAccent,
              // color: Colors.blueAccent,
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Stack(
                      children: [
                        CircleAvatar(
                          radius: 60,
                          backgroundColor: Colors.grey.shade200,
                          backgroundImage:
                          controller.getImage(userModel),

                          child: userModel.imageUrl.isEmpty
                              ? const Icon(
                            Icons.person,
                            size: 60,
                            color: Colors.grey,
                          )
                              : null,
                        ),

                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 16,
                            child: IconButton(
                              padding: EdgeInsets.zero,
                              icon: const Icon(
                                Icons.camera_alt,
                                color: Colors.black,
                                size: 22,
                              ),
                              onPressed: () {
                                showModalBottomSheet(
                                  context: context,
                                  builder: (_) {
                                    return ImagePickerOptions(
                                      onImagePicked: (file) async {
                                        Navigator.pop(context);

                                        await controller
                                            .handleFileImage(
                                          context,
                                          file, );},
                                      onAssetSelected: (asset) async {
                                        Navigator.pop(context);
                                        await controller
                                            .handleAssetImage( asset);
                                      }, );
                                  },
                                ); },
                            ), ),
                        ), ],
                    ),
                    const SizedBox(height: 20),

                    Text(
                      userModel.name,
                      style: const TextStyle(
                        color: Colors.lightGreen,
                        fontSize: 33,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Divider(),

                    ListTileProfile(
                      title: userModel.email,
                      icon: Icons.email,
                    ),
                    ListTileProfile(
                      title: userModel.name,
                      icon: Icons.person,
                    ),
                    ListTileProfile(
                      title: userModel.phone,
                      icon: Icons.phone,
                    ),
                    ListTileProfile(
                      title: userModel.age.toString(),
                      icon: Icons.cake,
                    ),
                    ListTile(
                      leading: const Icon(
                        Icons.favorite,
                        color: Colors.red,
                      ),
                      title:  Text( AppLocalizations.of(context)!.myFav,

                        // const Text(  "My Favorites",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.black,
                        size: 20,
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const FavoriteView(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 10),

                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () async {
                        await Provider.of<AuthenticationProvider>(context, listen: false ).signOut(context);

                        Navigator.of(context)
                            .pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (context) =>
                            const CurrentNavBar(),
                          ),
                              (route) => false,
                        );
                      },
                      icon: const Icon(Icons.logout),
                      label: Text( AppLocalizations.of(context)!.logOut,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}