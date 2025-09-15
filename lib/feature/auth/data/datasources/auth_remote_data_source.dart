import 'package:tasky_flutter/feature/auth/models/user_model.dart';

abstract interface class AuthRemoteDataSource {
  Future<UserModel> authenticate({  required String email });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {

  AuthRemoteDataSourceImpl();


  @override
  Future<UserModel> authenticate({
    required String email,
  }) async {
    try {
      final response = await supabaseClient.auth.signInWithPassword(
        email: email,
      );
      if (response.user == null) {
        throw const ServerException('User is null!');
      }
      return UserModel.fromJson(response.user!.toJson());
    } on AuthException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
