import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:to_do_list/constants.dart';

// ignore: must_be_immutable
class MyButtons extends StatelessWidget {
  final String button;
  final VoidCallback onPressed;

  const MyButtons({super.key, required this.button, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: MaterialButton(
        padding: EdgeInsets.all(8.0),
        onPressed: onPressed,
        color: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          // Agar border line deni ho:
          side: BorderSide(color: Color(0xFFFFD700), width: 1.5),
        ),
        child: Text(
          button,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 17,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
