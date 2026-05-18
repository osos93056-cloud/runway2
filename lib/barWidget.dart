import 'package:flutter/material.dart';

class Barwidget extends StatelessWidget {
  const Barwidget({
    super.key,
    required this.iconrigt,
    required this.iconScroll,
    this.isScroll = false,
    required this.name
  });

  final IconData iconrigt;
  final IconData iconScroll;
  final bool isScroll;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(
          width: 1,
          color: Colors.black12,
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: [
          Icon(iconrigt, color: Colors.black38),
          SizedBox(width: 8),

          Text(
            name,
            style: TextStyle(fontWeight: FontWeight.w500),
          ),

          Spacer(),
          if (isScroll)
            Icon(iconScroll),
        ],
      ),
    );
  }
}