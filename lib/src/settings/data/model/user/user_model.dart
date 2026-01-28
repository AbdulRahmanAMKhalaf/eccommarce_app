import 'package:flutter/foundation.dart';
import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/settings/domain/entities/user_entity.dart';
part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    required String name,
    required String phoneNumber,
    required String email,
  }) = _UserModel;
  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}

// Extension to convert NewModel (data) → NewEntity (domain)
extension UserModelMapper on UserModel {
  UserEntity toEntity() =>
      UserEntity(userName: name, emailAddress: email, phoneNumber: phoneNumber);

  // Optional: reverse conversion (e.g., for caching)
  static UserModel fromEntity(UserEntity entity) => UserModel(
    name: entity.userName,
    email: entity.emailAddress,
    phoneNumber: entity.phoneNumber,
  );
}
