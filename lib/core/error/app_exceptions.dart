import 'package:equatable/equatable.dart';

sealed class AppException extends Equatable implements Exception {
  final String message;

  const AppException(this.message);

  @override
  List<Object?> get props => [message];

  @override
  String toString() => '$runtimeType: $message';
}

final class ServerException extends AppException {
  final int? statusCode;

  const ServerException(super.message, {this.statusCode});

  @override
  List<Object?> get props => [message, statusCode];
}

final class RateLimitException extends AppException {
  final Duration? retryAfter;

  const RateLimitException(super.message, {this.retryAfter});

  @override
  List<Object?> get props => [message, retryAfter];
}

final class NetworkException extends AppException {
  const NetworkException(super.message);
}

final class ClientSideException extends AppException {
  final int statusCode;

  const ClientSideException(super.message, {required this.statusCode});

  @override
  List<Object?> get props => [message, statusCode];
}

final class CacheException extends AppException {
  const CacheException(super.message);
}

final class ParsingException extends AppException {
  const ParsingException(super.message);
}

final class AuthException extends AppException {
  final String? code;
  const AuthException(super.message, {this.code});

  @override
  List<Object?> get props => [message, code];
}

final class FirestoreException extends AppException {
  final String? code;
  const FirestoreException(super.message, {this.code});

  @override
  List<Object?> get props => [message, code];
}

final class InsufficientBalanceException extends AppException {
  const InsufficientBalanceException(super.message);
}

final class InsufficientHoldingsException extends AppException {
  const InsufficientHoldingsException(super.message);
}

final class UnknownException extends AppException {
  const UnknownException(super.message);
}
