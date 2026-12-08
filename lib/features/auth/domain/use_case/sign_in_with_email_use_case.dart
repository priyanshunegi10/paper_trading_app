import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:paper_trading_app/core/error/failures.dart';
import 'package:paper_trading_app/core/usecases/use_case.dart';
import 'package:paper_trading_app/features/auth/domain/entities/user_entity.dart';
import 'package:paper_trading_app/features/auth/domain/repository/auth_repository.dart';

final class SignInWithEmailUseCase
    implements UseCase<UserEntity, SignInWithEmailParams> {
  final AuthRepository _repository;

  const SignInWithEmailUseCase(this._repository);

  @override
  Future<Either<Failure, UserEntity>> call(SignInWithEmailParams params) {
    return _repository.signInWithEmail(
      email: params.email,
      password: params.password,
    );
  }
}

final class SignInWithEmailParams extends Equatable {
  final String email;
  final String password;

  const SignInWithEmailParams({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}
