import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:paper_trading_app/core/error/failures.dart';
import 'package:paper_trading_app/core/usecases/use_case.dart';
import 'package:paper_trading_app/features/auth/domain/entities/user_entity.dart';
import 'package:paper_trading_app/features/auth/domain/repository/auth_repository.dart';

final class SignUpWithEmailUseCase
    implements UseCase<UserEntity, SignUpWithEmailParams> {
  final AuthRepository _repository;
  const SignUpWithEmailUseCase(this._repository);
  @override
  Future<Either<Failure, UserEntity>> call(SignUpWithEmailParams params) {
    return _repository.signUpWithEmail(
      name: params.name,
      email: params.email,
      password: params.password,
    );
  }
}

final class SignUpWithEmailParams extends Equatable {
  final String name;
  final String email;
  final String password;

  const SignUpWithEmailParams({
    required this.name,
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [name, email, password];
}
