import 'package:dartz/dartz.dart';

abstract class AuthRepository {
  Future<Either<void, void>> registerUser();
  Future<void> verifyOtp();
  Future<void> updateUserName();
}
