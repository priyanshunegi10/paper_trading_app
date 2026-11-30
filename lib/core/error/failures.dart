import 'package:equatable/equatable.dart';

sealed class Failures extends Equatable {
  final String message;

  const Failures(this.message);

  @override
  List<Object?> get props => [message];

  @override
  String toString() => '$runtimeType: $message';
}

final class ServerFailure extends Failures {
  const ServerFailure(super.message);
}

final class RateLimitFailure extends Failures {
  final Duration? retryAfter;

  const RateLimitFailure(super.message, {this.retryAfter});

  @override
  List<Object?> get props => [...super.props, retryAfter];
}

final class NetworkFailure extends Failures {
  const NetworkFailure(super.message);
}

final class CacheFailure extends Failures {
  const CacheFailure(super.message);
}

final class AuthFailure extends Failures {
  const AuthFailure(super.message);
}

final class ValidationFailure extends Failures {
  const ValidationFailure(super.message);
}

final class InsufficientBalanceFailure extends Failures {
  const InsufficientBalanceFailure(super.message);
}

final class InsufficientHoldingsFailure extends Failures {
  const InsufficientHoldingsFailure(super.message);
}

final class UnexpectedFailure extends Failures {
  const UnexpectedFailure(super.message);
}
