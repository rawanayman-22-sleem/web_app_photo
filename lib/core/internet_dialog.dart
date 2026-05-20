import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

class NoInternetDialog extends StatefulWidget {
  const NoInternetDialog({super.key});

  @override
  State<NoInternetDialog> createState() => _NoInternetDialogState();
}

class _NoInternetDialogState extends State<NoInternetDialog> {
  bool isLoading = false;

  Future<void> retry() async {
    setState(() {
      isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 24),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.wifi_off,
              size: 60,
              color: Colors.red,
            ),

            const SizedBox(height: 16),

            Text( AppLocalizations.of(context)!.internetconnect,
            //const Text( "⚠️ No internet connection",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            Text( AppLocalizations.of(context)!.internetmessage,
              // const Text( "Make sure you're connected to Wi-Fi or mobile data.",
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: isLoading ? null : retry,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: isLoading
                  ? const SizedBox(
                width: 44,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 5,
                  color: Colors.white,
                ),
              ) :
              Padding(
                    padding:const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    child: Text( AppLocalizations.of(context)!.internettryagain,
                      //const Text("Try again",
                      style:TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold),),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
// class NoInternetDialog extends StatelessWidget {
//   final VoidCallback? onRetry;
//   final String title;
//   final String message;
//
//   const NoInternetDialog({
//     super.key,
//     this.onRetry,
//     this.title = "⚠️ No internet connection",
//     this.message = "Make sure you're connected to Wi-Fi or mobile data."});
//
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Material(
//         color: Colors.transparent,
//         child: Container(
//           margin: const EdgeInsets.symmetric(horizontal: 24),
//           padding: const EdgeInsets.all(20),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(16),
//             boxShadow: const [
//               BoxShadow(
//                 color: Colors.black26,
//                 blurRadius: 10,
//                 offset: Offset(0, 4),
//               )
//             ],
//           ),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Icon(Icons.wifi_off, size: 60, color: Colors.red),
//               const SizedBox(height: 16),
//               Text(
//                 title,
//                 style: const TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black87),
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 12),
//               Text(
//                 message,
//                 style: const TextStyle(fontSize: 16, color: Colors.black54),
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: onRetry ?? () => Navigator.pop(context),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.redAccent,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   padding:
//                   const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                 ),
//                 child: const Text(
//                   " Try again. ",
//                   style: TextStyle(fontSize: 16, color: Colors.white),
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }