import 'package:vibe_chat/core/errors/exceptions.dart';

abstract class Failure {
  final String message;
  final String? code;

  const Failure(this.message, {this.code});

  @override
  String toString() =>
      'Failure: $message${code != null ? ' (Code: $code)' : ''}';
}

class NetworkFailure extends Failure {
  const NetworkFailure(super.message, {super.code});
}

class AuthFailure extends Failure {
  const AuthFailure(super.message, {super.code});
}

class ValidationFailure extends Failure {
  final Map<String, String>? fieldErrors;

  const ValidationFailure(super.message, {this.fieldErrors, super.code});
}

class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message, {super.code});
}

class PermissionFailure extends Failure {
  const PermissionFailure(super.message, {super.code});
}

class ServerFailure extends Failure {
  final int? statusCode;

  const ServerFailure(super.message, {this.statusCode, super.code});
}

class CacheFailure extends Failure {
  const CacheFailure(super.message, {super.code});
}

class TimeoutFailure extends Failure {
  const TimeoutFailure(super.message, {super.code});
}

class UnknownFailure extends Failure {
  const UnknownFailure(super.message, {super.code});
}

Either<Failure, T> handleResult<T>(Result<T> result) {
  return result.fold(
    onSuccess: (data) => Right(data),
    onError: (exception) => Left(_mapExceptionToFailure(exception)),
    onLoading: () => Left(const UnknownFailure('Loading')),
  );
}

Failure _mapExceptionToFailure(AppException exception) {
  return switch (exception) {
    NetworkException() => NetworkFailure(
      exception.message,
      code: exception.code,
    ),
    AuthException() => AuthFailure(exception.message, code: exception.code),
    ValidationException(:final fieldErrors) => ValidationFailure(
      exception.message,
      fieldErrors: fieldErrors,
      code: exception.code,
    ),
    NotFoundException() => NotFoundFailure(
      exception.message,
      code: exception.code,
    ),
    PermissionException() => PermissionFailure(
      exception.message,
      code: exception.code,
    ),
    ServerException(:final statusCode) => ServerFailure(
      exception.message,
      statusCode: statusCode,
      code: exception.code,
    ),
    CacheException() => CacheFailure(exception.message, code: exception.code),
    TimeoutException() => TimeoutFailure(
      exception.message,
      code: exception.code,
    ),
    _ => UnknownFailure(exception.message, code: exception.code),
  };
}

abstract class Either<L, R> {
  const Either();

  bool get isLeft => this is Left<L, R>;
  bool get isRight => this is Right<L, R>;

  L? get left => isLeft ? (this as Left<L, R>).value : null;
  R? get right => isRight ? (this as Right<L, R>).value : null;

  T fold<T>({
    required T Function(L left) onLeft,
    required T Function(R right) onRight,
  }) {
    if (isLeft) return onLeft((this as Left<L, R>).value);
    return onRight((this as Right<L, R>).value);
  }

  Either<L, R2> map<R2>(R2 Function(R right) transform) {
    return fold(
      onLeft: (left) => Left(left),
      onRight: (right) => Right(transform(right)),
    );
  }

  Either<L2, R> mapLeft<L2>(L2 Function(L left) transform) {
    return fold(
      onLeft: (left) => Left(transform(left)),
      onRight: (right) => Right(right),
    );
  }

  Either<L2, R2> bimap<L2, R2>(
    L2 Function(L left) onLeft,
    R2 Function(R right) onRight,
  ) {
    return fold(
      onLeft: (left) => Left(onLeft(left)),
      onRight: (right) => Right(onRight(right)),
    );
  }

  Either<L, R2> flatMap<R2>(Either<L, R2> Function(R right) transform) {
    return fold(
      onLeft: (left) => Left(left),
      onRight: (right) => transform(right),
    );
  }
}

class Left<L, R> extends Either<L, R> {
  final L value;
  const Left(this.value);
}

class Right<L, R> extends Either<L, R> {
  final R value;
  const Right(this.value);
}
