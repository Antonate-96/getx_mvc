import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/authentication_controller.dart';
import '../widgets/add_user_dialog.dart';
import '../widgets/loading_column.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController namecontroller = TextEditingController();

  final UsersController _controller = Get.put(UsersController());

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      log(_controller.fetching.value.toString());
      ever(
        _controller.error,
        (_) => ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(_controller.error.value))),
      );
      return Scaffold(
        body: RefreshIndicator(
          onRefresh: () async => _controller.getUsers(),
          child: Obx(
            () => _controller.fetching == true
                ? const LoadingColumn(message: 'Fetching Users')
                : Obx(
                    () => Center(
                      child: ListView.builder(
                        itemCount: _controller.users_data.length,
                        itemBuilder: (context, index) {
                          final user = _controller.users_data.value[index];
                          return ListTile(
                            leading: Image.network(user.avatar),
                            title: Text(user.name),
                            subtitle: Text(user.createAt.substring(10)),
                            trailing: IconButton(
                              onPressed: () =>
                                  _controller.deleteUsers(id: user.id),
                              icon: const Icon(Icons.delete),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () async => await showDialog(
            context: context,
            builder: (context) => AddUserDialog(namecontroller: namecontroller),
          ),
          icon: const Icon(Icons.add),
          label: const Text('Add User'),
        ),
      );
    });
  }
}
