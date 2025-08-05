import 'package:chat_app/constants.dart';
import 'package:flutter/material.dart';

class ScholarImage extends StatelessWidget {
  const ScholarImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(kLogo),
        Text(
          'Scholar Chat',
          style: TextStyle(
            fontFamily: 'pacifico',
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ],
    );
  }
}
