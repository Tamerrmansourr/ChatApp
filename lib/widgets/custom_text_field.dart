import 'package:chat_app/constants.dart';
import 'package:chat_app/models/controller_model.dart';
import 'package:chat_app/models/firestore_service.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  CustomTextField({super.key, required this.email});
  var email;
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: ControllerModel.controller,
      // style: TextStyle(color: kPrimaryColor),
      style: TextStyle(color: Colors.black),
      decoration: InputDecoration(
        hintText: 'Send message',
        suffixIcon: IconButton(
          icon: Icon(Icons.send, color: kPrimaryColor, size: 30),
          onPressed: () {
            final text = ControllerModel.controller.text;
            if (text.isNotEmpty) {
              FirestoreService.messages.add({
                KMessage: text,
                KCreatedAt: DateTime.now(),
                'id': email,
              });
              ControllerModel.controller.clear();
              ControllerModel.scrollController.animateTo(
                ControllerModel.scrollController.position.minScrollExtent,
                duration: Duration(milliseconds: 500),
                curve: Curves.fastOutSlowIn,
              );
            }
          },
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: kPrimaryColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: const Color(0xFF77BAEA)),
        ),
      ),
    );
  }
}
