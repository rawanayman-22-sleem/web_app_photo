import 'dart:io';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:provider/provider.dart';
import '../../../core/font_text.dart';
import '../../../core/showtoast.dart';
import '../../../view_model/auth_provider.dart';
import '../../widgets/Current_nav_bar.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_form_email.dart';
import '../../widgets/custom_text_fileld.dart';
import '../profile/complete_profile.dart';
import '../signin/signin_view.dart';

class SignUpBody extends StatefulWidget {
  const SignUpBody({super.key});

  @override
  State<SignUpBody> createState() => _SignUpBodyState();
}

class _SignUpBodyState extends State<SignUpBody> {

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController ageController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool isPasswordHidden = true;

  File? selectedImageFile;

  @override
  Widget build(BuildContext context) {

    final auth = context.watch<AuthenticationProvider>();
    final isLoading = auth.isLoading;

    final size = MediaQuery.of(context).size;
    final isTablet = size.shortestSide >= 600;

    final horizontalPadding = isTablet ? size.width * 0.08 : 16.0;
    final verticalPadding = isTablet ? size.height * 0.08 : 20.0;
    final buttonHeight = isTablet ? size.height * 0.08 : 55.0;

    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: verticalPadding,
          ),
          child: Center(
            child: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    const SizedBox(height: 60),

                    Customformtextfield(
                      prefixIcon: Icon(Icons.person, color: Colors.blue),
                      labelText: 'Name',
                      controller: nameController,
                      keyboardType: TextInputType.name,
                    ),

                    SizedBox(height: verticalPadding * 0.5),

                    Customformtextfield(
                      prefixIcon: Icon(Icons.cake, color: Colors.blue),
                      labelText: 'Age',
                      controller: ageController,
                      keyboardType: TextInputType.number,
                    ),

                    SizedBox(height: verticalPadding * 0.5),

                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Customformtextfield(
                        prefixIcon: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CountryCodePicker(
                              initialSelection: 'EG',
                              favorite: ['EG', 'SA', 'AE', 'US'],
                              showFlag: true,
                              showCountryOnly: false,
                              showOnlyCountryWhenClosed: false,
                              alignLeft: false,
                            ),
                          ],
                        ),
                        labelText: '',
                        isSecured: false,
                        controller: phoneController,
                        keyboardType: TextInputType.phone,
                      ),
                    ),

                    SizedBox(height: verticalPadding * 0.5),

                    EmailTextFieldWithSuggestions(
                      controller: emailController,
                      iconColor: Colors.blue,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return '';
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: verticalPadding * 0.5),

                    Customformtextfield(
                      prefixIcon: Icon(Icons.lock, color: Colors.blue),
                      controller: passwordController,
                      labelText: "Password",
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
                        ),
                      ),
                    ),

                    SizedBox(height: verticalPadding * 0.8),

                    SizedBox(
                      width: double.infinity,
                      height: buttonHeight,
                      child: Custombutton(
                        text: "Create New Account",
                        color: Colors.blue,
                        onTap: () async {
                          if (!formKey.currentState!.validate()) return;

                          final result = await context.read<AuthenticationProvider>().signUp(
                            name: nameController.text.trim(),
                            email: emailController.text.trim(),
                            password: passwordController.text.trim(),
                            phone: phoneController.text.trim(),
                            age: int.tryParse(ageController.text.trim()) ?? 0,
                          );

                          if (result == true) {
                            ShowToastMessage(
                              context,
                              message:  "Welcome ${nameController.text}",
                              backgroundColor: Colors.green,
                            );
                            navigateAndFinish(
                              context,
                              const CurrentNavBar(),
                            );
                          } else {
                            ShowToastMessage(
                              context,
                              message:  "Error",
                              backgroundColor: Colors.green,
                            );
                          }
                        },
                      ),
                    ),

                    SizedBox(height: verticalPadding * 0.5),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Do you have an account ?",
                          style: AppWidget.textBlack(context),
                        ),
                        SizedBox(width: 4,),
                        GestureDetector(
                          onTap: () {
                            navigateAndFinish(context, const SignInView());
                          },
                          child: Text(
                            "SingIn",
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
                            message: "Welcome back 👋",
                            backgroundColor: Colors.green,
                          );
                          navigateAndFinish(
                            context,
                            const CurrentNavBar(),
                          );

                        } else if (result == "new") {
                          ShowToastMessage(
                            context,
                            message: "Complete your profile",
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
                            message: "Google Sign-In Failed",
                            backgroundColor: Colors.red,
                          );
                        }
                      },
                      icon: Image.asset(
                        "assets/image/googleicon.png",
                        height: 24,
                      ),
                      label: const Text(
                        "Continue with Google",
                        style: TextStyle(color: Colors.black),
                      ),
                    ),

                    Image.asset(
                      'assets/image/splash_image.png',
                      width: 350,
                      height: 350,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    phoneController.dispose();
    ageController.dispose();
    super.dispose();
  }
}