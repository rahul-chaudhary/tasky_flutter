import 'package:dart_mappable/dart_mappable.dart';
import 'package:tasky_flutter/core/common/entities/user.dart';
part 'user_model.mapper.dart';



@MappableClass()
class UserModel with UserModelMappable{
  final String message;
  final String token;
  final User user;
  
  const UserModel({
    required this.message, 
    required this.token, 
    required this.user,
  });
}