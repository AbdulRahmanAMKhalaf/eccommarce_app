import 'package:quickmind_app/core/index.dart';

class UserEntity extends Equatable {
  final String userName;
  final String phoneNumber;
  final String emailAddress;

  const UserEntity({
    required this.userName,
    required this.phoneNumber,
    required this.emailAddress,
  });

  @override
  List<Object?> get props => [emailAddress, phoneNumber, userName];
}
