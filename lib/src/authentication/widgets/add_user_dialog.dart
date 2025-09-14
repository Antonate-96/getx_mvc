import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../controller/authentication_controller.dart';

class AddUserDialog extends StatelessWidget {
  AddUserDialog({super.key, required this.namecontroller});

  final TextEditingController namecontroller;
  final UsersController _controller = Get.put(UsersController());

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: Center(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 20),
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: namecontroller,
                decoration: InputDecoration(labelText: 'username'),
              ),
              ElevatedButton(
                onPressed: () {
                  final avatar =
                      'https://avatars.githubusercontent.com/u/72426531';
                  final name = namecontroller.text;
                  _controller.createUser(
                    createdAt: DateTime.now().toString(),
                    name: name,
                    avatar: avatar,
                  );
                  Navigator.of(context).pop();
                },
                child: Text("Create User"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
