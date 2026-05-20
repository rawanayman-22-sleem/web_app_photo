import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';

class CustomButtonSearch extends StatelessWidget {
  final ValueNotifier<String> searchNotifier;

  CustomButtonSearch({
    super.key,
    required this.searchNotifier,
  });

  final TextEditingController _searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.all(12),

      child: ValueListenableBuilder(
        valueListenable: searchNotifier, /// Listen to any change in searchNotifier
        builder: (context, value, child) {
          return TextField(
            controller: _searchController,
            onChanged: (value) {
              searchNotifier.value = value;
            },
            decoration: InputDecoration(
              hintText: AppLocalizations.of(context)!.search,
             fillColor: Colors.white,
              prefixIcon:
              const Icon(Icons.search),
              suffixIcon: value.isNotEmpty
                  ? IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _searchController.clear();
                  searchNotifier.value = '';
                },
              ) : null,

              border: OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(12),
              ),
            ),
          );
        },
      ),
    );
  }
}