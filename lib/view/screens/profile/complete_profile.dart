import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../../core/font_text.dart';
import '../../../core/showtoast.dart';
import '../../../l10n/app_localizations.dart';
import '../../widgets/Current_nav_bar.dart';
import '../../widgets/custom_form_email.dart';


class CompleteProfileView extends StatefulWidget {
  const CompleteProfileView({super.key});
  @override
  State<CompleteProfileView> createState() => _CompleteProfileViewState();
}

class _CompleteProfileViewState extends State<CompleteProfileView> {

  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final ageController = TextEditingController();

  String countryDialCode = "+20";
  String countryIsoCode = "EG";

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final size = MediaQuery.of(context).size;
    final isTablet = size.shortestSide >= 600;
    final verticalPadding = isTablet ? size.height * 0.08 : 20.0;

    return Scaffold(
      appBar: AppBar(
        title: Text( AppLocalizations.of(context)!.completeyourProfile),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Customformtextfield(
                prefixIcon: Icon(Icons.person, color: Colors.blue),
                labelText: AppLocalizations.of(context)!.singUpwelcom3,
                controller: nameController,
                keyboardType: TextInputType.name,
              ),
              SizedBox(height: verticalPadding * 1.5),

              Directionality(
                textDirection: TextDirection.ltr,
                child: Customformtextfield(
                  prefixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CountryCodePicker(
                        initialSelection: 'EG',
                        favorite: ['EG', 'SA', 'AE', 'US'],
                        onChanged: (country) {
                          countryDialCode = country.dialCode ?? "+20";
                          countryIsoCode = country.code ?? "EG";
                        },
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
              SizedBox(height: verticalPadding * 1.5),

              Customformtextfield(
                prefixIcon: Icon(Icons.cake, color: Colors.blue),
                labelText: AppLocalizations.of(context)!.singUpwelcom4,
                controller: ageController,
                keyboardType: TextInputType.number,

              ),
              SizedBox(height: verticalPadding * 2),

              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lightBlue,),

                  onPressed: () async {
                  if (phoneController.text.trim().isEmpty) {
                    ShowToastMessage(
                      context,
                     message:  AppLocalizations.of(context)!.errornumPhone,
                      backgroundColor: Colors.red,
                    );
                    return;
                  }
                  if (!_formKey.currentState!.validate()) {
                    return;
                  }
                  await FirebaseFirestore.instance
                      .collection("users")
                      .doc(user!.uid)
                      .update({
                    "name": nameController.text.trim(),
                    "phone": phoneController.text.trim(),
                    "age": int.tryParse(ageController.text) ?? 0,
                    "profileCompleted": true,
                  });

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CurrentNavBar(),
                    ),
                  );
                },
                child:
                Text( AppLocalizations.of(context)!.singUpwelcom2,
                        style: AppWidget.whiteText(context))
                  //const Text("Continue"),
              )
            ],
          ),
        ),
      ),
    );
  }
}