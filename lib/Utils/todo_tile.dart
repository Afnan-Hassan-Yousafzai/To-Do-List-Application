import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:to_do_list/constants.dart';

// ignore: must_be_immutable
class TodoTile extends StatelessWidget {
  final String task;
  final bool taskCompleted;
  void Function(bool?)? onChanged;
  void Function(BuildContext)? deleteFunction;
  TodoTile({
    super.key,
    required this.task,
    required this.taskCompleted,
    required this.onChanged,
    required this.deleteFunction,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 15, right: 15, top: 15),
      child: Slidable(
        endActionPane: ActionPane(
          motion: StretchMotion(),
          children: [
            SlidableAction(
              onPressed: deleteFunction,
              icon: Icons.delete,
              backgroundColor: Colors.red,
              borderRadius: BorderRadius.circular(15),
            ),
          ],
        ),

        child: Container(
          width: double.infinity,
          padding: EdgeInsets.only(left: 1, right: 10, top: 10, bottom: 10),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF232526), Color(0xFF414345)],
            ),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3), // Shadow ka color
                spreadRadius: 2, // Shadow kitni phele gi
                blurRadius: 10, // Shadow kitni soft hogi
                offset: Offset(
                  0,
                  5,
                ), // Shadow ki direction (x, y) - y: 5 se neechay aye gi
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 5, // Bar ki motai
                height: 44, // Bar ki lambai (Aap isay adjust kar saktay hain)
                decoration: BoxDecoration(
                  color: Color(0xFFFFD700), // Pure Golden Color
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(20.0),
                    topRight: Radius.circular(20.0),
                    topLeft: Radius.circular(4.0),
                    bottomLeft: Radius.circular(4.0),
                  ), // Corners round kryn
                ),
              ),

              const SizedBox(width: 15),
              //checkbox
              Checkbox(
                value: taskCompleted,
                onChanged: onChanged,
                activeColor: backgroundColor,
                checkColor: Color(0xFFFFD700),
                side: BorderSide(
                  color: Color(0xFFFFD700),
                ), // Checkbox ka border white taake dark bg pe dikhay
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    6,
                  ), // Thore se round corners
                ),
              ),
              // task
              Text(
                task,
                style: TextStyle(
                  color: bodyfontColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  decoration: taskCompleted
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                  decorationColor: Colors.white,
                  decorationThickness: 2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
