import 'package:equatable/equatable.dart';

sealed class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];

  @override
  String toString() => '$runtimeType: $message';
}

final class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

final class RateLimitFailure extends Failure {
  final Duration? retryAfter;

  const RateLimitFailure(super.message, {this.retryAfter});

  @override
  List<Object?> get props => [...super.props, retryAfter];
}

final class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

final class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

final class AuthFailure extends Failure {
  const AuthFailure(super.message);
}

final class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

final class InsufficientBalanceFailure extends Failure {
  const InsufficientBalanceFailure(super.message);
}

final class InsufficientHoldingsFailure extends Failure {
  const InsufficientHoldingsFailure(super.message);
}

final class UnexpectedFailure extends Failure {
  const UnexpectedFailure(super.message);
}
