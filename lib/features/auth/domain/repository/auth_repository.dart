import 'package:fpdart/fpdart.dart';
import 'package:paper_trading_app/core/error/failures.dart';
import 'package:paper_trading_app/features/auth/domain/entities/user_entity.dart';

abstract interface class AuthRepository {
  // signUp with email and password

  Future<Either<Failure, UserEntity>> signUpWithEmail({
    required String name,
    required String email,
    required String password,
  });

  // signInWith email and password

  Future<Either<Failure, UserEntity>> signInWithEmail({
    required String email,
    required String password,
  });

  // signIn with google

  Future<Either<Failure, UserEntity>> signInWithGoogle();

  // current user

  Future<Either<Failure, UserEntity?>> getCurrentUser();

  // Logout

  Future<Either<Failure, Unit>> logout();
}
