import 'package:equatable/equatable.dart';
import 'package:getx_mvc/src/authentication/model/user_model.dart';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class UsersController extends GetxController {
  late final AuthenticateServices _authServices;
  RxBool fetching = false.obs;
  RxString error = "".obs;
  RxList<UserModel> users_data = <UserModel>[].obs;

  @override
  void onInit() {
    _authServices = AuthenticateServices(http.Client());
    getUsers();
    super.onInit();
  }

  createUser({
    required String createdAt,
    required String name,
    required String avatar,
  }) async {
    fetching.value = true;
    final result = await _authServices.createUser(
      createdAt: createdAt,
      name: name,
      avatar: avatar,
    );

    result.fold(
      (failure) => error.value = failure.errorMessage,
      (r) => getUsers(),
    );
  }

  getUsers() async {
    fetching.value = true;
    final result = await _authServices.getUser();

    result.fold(
      (failure) => error.value = failure.errorMessage,
      (users) => users_data.value = users,
    );
    fetching.value = false;
  }

  deleteUsers({required String id}) async {
    fetching.value = true;
    final result = await _authServices.deleteUser(id: id);

    result.fold(
      (failure) => error.value = failure.errorMessage,
      (r) => getUsers(),
    );
  }
}
