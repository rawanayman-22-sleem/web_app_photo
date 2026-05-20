import 'package:flutter/material.dart';
import '../../core/font_text.dart';
import '../../l10n/app_localizations.dart';

class EmailTextFieldWithSuggestions extends StatefulWidget {
  final TextEditingController controller;
  final Color iconColor;
  final String? Function(String?)? validator;

  const EmailTextFieldWithSuggestions({
    Key? key,
    required this.controller,
    this.iconColor = Colors.blue,
    this.validator,
  }) : super(key: key);

  @override
  _EmailTextFieldWithSuggestionsState createState() => _EmailTextFieldWithSuggestionsState();
}

class _EmailTextFieldWithSuggestionsState extends State<EmailTextFieldWithSuggestions> {
  final List<String> domainSuggestions = ['gmail.com', 'yahoo.com', 'hotmail.com'];
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onChanged);
  }

  void _onChanged() {
    final text = widget.controller.text;
    final parts = text.split('@');
    if (parts.length == 2 && parts[1].length < 8) {
      _showOverlay();
    } else {
      _removeOverlay();
    }
  }

  void _showOverlay() {
    if (_overlayEntry != null) return;
    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        width: size.width,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(0.0, size.height + 5.0),
          child: Material(
            elevation: 4.0,
            child: ListView(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              children: domainSuggestions.map((domain) {
                final parts = widget.controller.text.split('@');
                final suggestion = '${parts[0]}@$domain';
                return ListTile(
                  title: Text(suggestion),
                  onTap: () {
                    widget.controller.text = suggestion;
                    widget.controller.selection = TextSelection.fromPosition(
                      TextPosition(offset: widget.controller.text.length),
                    );
                    _removeOverlay();
                  },
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onChanged);
    _removeOverlay();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: TextFormField(
        controller: widget.controller,
        keyboardType: TextInputType.emailAddress,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "This data is required";
          }
          return null;
        },
       // validator: widget.validator,
        decoration: InputDecoration(
          labelText: AppLocalizations.of(context)!.singUpwelcom5,
         // hintText: ' ',
          hintStyle: TextStyle(color: Colors.grey),
          prefixIcon: Icon(Icons.email, color: widget.iconColor),
          border: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.blue, width: 2),
            borderRadius: BorderRadius.circular(8),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.blue, width: 2),
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.blue, width: 2),
            borderRadius: BorderRadius.circular(8),
          ),
          floatingLabelStyle: AppWidget.smallText(context),
        ),
      ),
    );
  }
}
