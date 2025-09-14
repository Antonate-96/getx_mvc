import 'dart:convert';
import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../../../../core/utils/typedef.dart';
import '../../../core/errors/exceptions.dart';
import '../../../core/errors/failure.dart';
import '../../../core/utils/constants.dart';

class UserModel {
  final String id;
  final String createAt;
  final String name;
  final String avatar;

  const UserModel({
    required this.id,
    required this.name,
    required this.avatar,
    required this.createAt,
  });

  const UserModel.empty()
    : this(
        id: '1',
        name: '_empty.name',
        avatar: '_empty.avatar',
        createAt: '_empty.createAt',
      );

  factory UserModel.fromJson(String source) =>
      UserModel.fromMap(jsonDecode(source) as DataMap);

  UserModel.fromMap(DataMap map)
    : this(
        avatar: map['avatar'] as String,
        id: map['id'] as String,
        createAt: map['createAt'] as String,
        name: map['name'] as String,
      );

  UserModel copyWith({
    String? id,
    String? name,
    String? avatar,
    String? createAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      avatar: avatar ?? this.avatar,
      createAt: createAt ?? this.createAt,
    );
  }

  DataMap toMap() => {
    'id': id,
    'avatar': avatar,
    'createAt': createAt,
    'name': name,
  };

  String toJson() => jsonEncode(toMap());
}

class AuthenticateServices {
  AuthenticateServices(this._client);

  final http.Client _client;

  static const kCreateUserEndpoint = '/test-api/users';
  static const kgetUserEndpoint = '/test-api/users';

  @override
  Future<Either<APIFailure, void>> createUser({
    required String createdAt,
    required String name,
    required String avatar,
  }) async {
    try {
      final respone = await _client.post(
        Uri.https(kBaseUrl, kCreateUserEndpoint),
        body: jsonEncode({
          'createdAt': createdAt,
          'name': name,
          'avatar': avatar,
        }),
        headers: {'Content-Type': 'application/json'},
      );
      if (respone.statusCode != 200 && respone.statusCode != 201) {
        return Left(
          APIFailure.fromException(
            APIException(message: respone.body, statusCode: respone.statusCode),
          ),
        );
      }
      return const Right(null);
    } catch (e) {
      return Left(
        APIFailure.fromException(
          APIException(message: e.toString(), statusCode: 505),
        ),
      );
    }
  }

  @override
  Future<Either<APIFailure, List<UserModel>>> getUser() async {
    try {
      final respone = await _client.get(Uri.https(kBaseUrl, kgetUserEndpoint));
      if (respone.statusCode != 200) {
        Left(
          APIFailure.fromException(
            APIException(message: respone.body, statusCode: respone.statusCode),
          ),
        );
      }

      return Right(
        List<DataMap>.from(
          jsonDecode(respone.body) as List,
        ).map((userData) => UserModel.fromMap(userData)).toList(),
      );
    } catch (e) {
      return Left(
        APIFailure.fromException(
          APIException(message: e.toString(), statusCode: 505),
        ),
      );
    }
  }

  @override
  Future<Either<APIFailure, void>> deleteUser({required String id}) async {
    try {
      final respone = await _client.delete(
        Uri.https(kBaseUrl, kgetUserEndpoint + '/$id'),
      );
      if (respone.statusCode != 200) {
        return Left(
          APIFailure.fromException(
            APIException(message: respone.body, statusCode: respone.statusCode),
          ),
        );
      }
      if (respone.statusCode != 200 && respone.statusCode != 201) {
        return Left(
          APIFailure.fromException(
            APIException(message: respone.body, statusCode: respone.statusCode),
          ),
        );
      }
      return const Right(null);
    } catch (e) {
      return Left(
        APIFailure.fromException(
          APIException(message: e.toString(), statusCode: 505),
        ),
      );
    }
  }
}
