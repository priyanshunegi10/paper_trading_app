import 'package:fpdart/fpdart.dart';
import 'package:paper_trading_app/core/error/failures.dart';
import 'package:paper_trading_app/core/usecases/use_case.dart';
import 'package:paper_trading_app/features/auth/domain/entities/user_entity.dart';
import 'package:paper_trading_app/features/auth/domain/repository/auth_repository.dart';

final class SignInWithGoogleUseCase implements UseCase<UserEntity, NoParams> {
  final AuthRepository _repository;

  const SignInWithGoogleUseCase(this._repository);

  @override
  Future<Either<Failure, UserEntity>> call(NoParams params) {
    return _repository.signInWithGoogle();
  }
}
