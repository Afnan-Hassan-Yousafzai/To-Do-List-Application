import 'package:flutter/material.dart';
import 'package:to_do_list/Utils/my_buttons.dart';
import 'package:to_do_list/constants.dart';

class DialogueBox extends StatelessWidget {
  // ignore: prefer_typing_uninitialized_variables, strict_top_level_inference
  final controller;
  final VoidCallback onSave;
  final VoidCallback onCancel;

  const DialogueBox({
    super.key,
    this.controller,
    required this.onSave,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: backgroundColor,
      content: Container(
        padding: EdgeInsets.only(left: 5, right: 5, top: 20, bottom: 10),
        height: 200,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextField(
              controller: controller,
              style: TextStyle(
                color: Colors.white, // Aap yahan koi bhi color de saktay hain
                fontSize: 15, // Text ka size bhi adjust kar saktay hain
                fontWeight: FontWeight.bold,
              ),
              cursorColor: Color(0xFFFFD700),
              cursorWidth: 2.0,
              cursorRadius: Radius.circular(10),
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Add new task..",
                hintStyle: TextStyle(color: Colors.white),
                filled: true,
                fillColor: headerColor,
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFFFFD700)),
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFFFFD700)),
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: Icon(Icons.edit, color: Color(0xFFFFD700)),
              ),
            ),
            SizedBox(height: 30),
            //buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyButtons(button: 'Cancel', onPressed: onCancel),
                SizedBox(width: 20),
                MyButtons(button: 'Save', onPressed: onSave),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
