import 'package:dart_mappable/dart_mappable.dart';
part 'user.mapper.dart';

@MappableClass()
class User with UserMappable{
  final String id;
  final String email;

  User({
    required this.id,
    required this.email
  });
}
