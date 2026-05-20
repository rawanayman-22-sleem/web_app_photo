import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:provider/provider.dart';
import 'package:web_app_photo/view/screens/signup/signup_view.dart';
import '../../../core/constant.dart';
import '../../../core/font_text.dart';
import '../../../core/showtoast.dart';
import '../../../l10n/app_localizations.dart';
import '../../../view_model/auth_provider.dart';
import '../../widgets/Current_nav_bar.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_form_email.dart';
import '../../widgets/custom_text_fileld.dart';
import '../profile/complete_profile.dart';

class SignInBody extends StatefulWidget {
  @override
  _SignInBodyState createState() => _SignInBodyState();
}

class _SignInBodyState extends State<SignInBody> {

  final GlobalKey<FormState> forKey = GlobalKey();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool isPasswordHidden = true;

  @override
  Widget build(BuildContext context) {

   final isTablet = MediaQuery.of(context).size.shortestSide >= 600;
    final width = MediaQuery.of(context).size.width;

    return Consumer<AuthenticationProvider>(
      builder: (context, auth, child) {
        return ModalProgressHUD(
          inAsyncCall: auth.isLoading,

          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: isTablet ? 40.0 : 15.0,
              vertical: isTablet ? 80.0 : 50.0,
            ),

            child: Padding(
              padding: EdgeInsets.only(top: isTablet ? 250.0 : 150.0),

              child: Form(
                key: forKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text( AppLocalizations.of(context)!.singInwelcom,
                      style: AppWidget.BigBlacktext(context),
                    ),
                    SizedBox(height: isTablet ? 40 : 20),

                    EmailTextFieldWithSuggestions(
                      controller: _emailController,
                      iconColor: Colors.blue,
                    ),
                    SizedBox(height: isTablet ? 25 : 15),

                    Customformtextfield(
                      prefixIcon: Icon(Icons.lock, color: Colors.blue),
                      controller: _passwordController,
                      keyboardType: TextInputType.visiblePassword,
                      labelText: AppLocalizations.of(context)!.singUpwelcom6,
                      isSecured: isPasswordHidden,
                      suffIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            isPasswordHidden = !isPasswordHidden;
                          });
                        },
                        icon: Icon(
                          isPasswordHidden
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                    SizedBox(height: isTablet ? 30 : 18),

                    SizedBox(
                      width: isTablet ? width * 0.9 : double.infinity,
                      height: isTablet ? 65.0 : 55.0,

                      child: CustomButton(
                        text:  AppLocalizations.of(context)!.singInwelcom1,
                        color: Colors.blue,
                        onTap: () async {
                          if (forKey.currentState!.validate()) {
                            final success = await context.read<AuthenticationProvider>().signIn(
                              email: _emailController.text.trim(),
                              password: _passwordController.text.trim(),
                            );

                            if (success) {
                              ShowToastMessage(
                                context,
                               message:  AppLocalizations.of(context)!.welcomeBack,
                                backgroundColor: agreeColor,
                              );
                              await Future.delayed(const Duration(seconds: 1));
                              navigateAndFinish(context, CurrentNavBar()); }
                            else {
                              ShowToastMessage(
                                context,
                               message:  AppLocalizations.of(context)!.error,
                                backgroundColor: errorColor,
                              );
                            }
                          }
                        },
                      ),
                    ),
                    SizedBox(height: isTablet ? 35 : 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text( AppLocalizations.of(context)!.singInwelcom2,
                          style: AppWidget.textBlack(context),
                        ),

                        const SizedBox(width: 2,),

                        GestureDetector(
                          onTap: () {
                            navigateAndFinish(context, const SignUpView()); },
                          child: Text( AppLocalizations.of(context)!.singUpwelcom8,
                            style: AppWidget.smallTextFeildStyleF(context),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightGreen,
                        elevation: 2,
                      ),
                      onPressed: () async {
                        final result = await context
                            .read<AuthenticationProvider>()
                            .signInWithGoogleSmart();

                        if (result == "login") {
                          ShowToastMessage(
                            context,
                            message:  AppLocalizations.of(context)!.welcomeBack,
                            backgroundColor: Colors.green,
                          );
                          navigateAndFinish(
                            context,
                            const CurrentNavBar(),
                          );
                        } else if (result == "new") {
                          ShowToastMessage(
                            context,
                            message: AppLocalizations.of(context)!.completeyourProfile,
                            backgroundColor: Colors.blue,
                          );
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const CompleteProfileView(),
                            ),
                          );
                        } else {
                          ShowToastMessage(
                            context,
                            message:  AppLocalizations.of(context)!.googleFailed,
                            backgroundColor: Colors.red,
                          );}
                      },
                       icon: Image.asset(
                        "assets/image/googleicon.png",
                        height: 24,
                      ),
                      label:  Text( AppLocalizations.of(context)!.singUpwelcom9,
                        style: TextStyle(color: Colors.black),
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

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}