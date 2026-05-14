import 'package:flutter/material.dart';

class Custombutton extends StatelessWidget {
  Custombutton({
    this.onTap,
    required this.text,
    required this.color});

  VoidCallback? onTap;
  String text;
  Color color;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(6)
        ),
        //width: double.infinity,
        width: 350,
        height: 50,
        child: Center(
          child: Text(
            text,
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
                color: Colors.white
            ),
          ),
        ),
      ),
    );
  }
}