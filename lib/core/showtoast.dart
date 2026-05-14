import 'package:flutter/material.dart';
import 'font_text.dart';


void navigateAndFinish(BuildContext context, Widget page) {
  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (context) => page),
        (Route<dynamic> route) => false,
  );
}

void ShowToastMessage(BuildContext context, {
  required String message,
  required Color backgroundColor,
  Color textColor = Colors.white,
  Duration duration = const Duration(seconds: 5),
}) {
  // ✅ تأكد إن الودجت لسه متصل بالشجرة
  if (!context.mounted) return;

  // ✅ نفّذ الكود بعد اكتمال بناء الواجهة
  WidgetsBinding.instance.addPostFrameCallback((_) {
    final overlay = Overlay.of(context);
    if (overlay == null) return;

    final overlayEntry = OverlayEntry(
      builder: (context) {
        return _AnimatedToastWidget(
          message: message,
          backgroundColor: backgroundColor,
          textColor: textColor,
          duration: duration,
        );
      },
    );

    overlay.insert(overlayEntry);
    Future.delayed(duration + const Duration(milliseconds: 800), () {
      overlayEntry.remove();
    });
  });
}

class _AnimatedToastWidget extends StatefulWidget {
  final String message;
  final Color backgroundColor;
  final Color textColor;
  final Duration duration;

  const _AnimatedToastWidget({
    required this.message,
    required this.backgroundColor,
    required this.textColor,
    required this.duration,
  });

  @override
  State<_AnimatedToastWidget> createState() => _AnimatedToastWidgetState();
}

class _AnimatedToastWidgetState extends State<_AnimatedToastWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _offsetAnimation = Tween<Offset>(
      begin: const Offset(0, 1.5),
      end: const Offset(0, 0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
    Future.delayed(widget.duration, () {
      _controller.reverse();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 150,
      left: 24,
      right: 24,
      child: SlideTransition(
        position: _offsetAnimation,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
            decoration: BoxDecoration(
              color: widget.backgroundColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Text(
              widget.message,
              textAlign: TextAlign.center,
              style: AppWidget.textBlack(context)
            ),
          ),
        ),
      ),
    );
  }
}
