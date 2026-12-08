import 'package:fpdart/fpdart.dart';
import 'package:paper_trading_app/core/error/failures.dart';
import 'package:paper_trading_app/core/usecases/use_case.dart';
import 'package:paper_trading_app/features/auth/domain/repository/auth_repository.dart';

class LogoutUseCase implements UseCase<Unit, NoParams> {
  final AuthRepository _repository;
  const LogoutUseCase(this._repository);
  @override
  Future<Either<Failure, Unit>> call(NoParams params) {
    return _repository.logout();
  }
}
