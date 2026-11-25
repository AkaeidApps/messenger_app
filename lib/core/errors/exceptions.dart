abstract class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic originalError;
  final StackTrace? stackTrace;

  const AppException(
    this.message, {
    this.code,
    this.originalError,
    this.stackTrace,
  });

  @override
  String toString() =>
      'AppException: $message${code != null ? ' (Code: $code)' : ''}';
}

class NetworkException extends AppException {
  const NetworkException(
    super.message, {
    super.code,
    super.originalError,
    super.stackTrace,
  });
}

class AuthException extends AppException {
  const AuthException(
    super.message, {
    super.code,
    super.originalError,
    super.stackTrace,
  });
}

class ValidationException extends AppException {
  final Map<String, String>? fieldErrors;

  const ValidationException(
    super.message, {
    this.fieldErrors,
    super.code,
    super.originalError,
    super.stackTrace,
  });
}

class NotFoundException extends AppException {
  const NotFoundException(
    super.message, {
    super.code,
    super.originalError,
    super.stackTrace,
  });
}

class PermissionException extends AppException {
  const PermissionException(
    super.message, {
    super.code,
    super.originalError,
    super.stackTrace,
  });
}

class ServerException extends AppException {
  final int? statusCode;

  const ServerException(
    super.message, {
    this.statusCode,
    super.code,
    super.originalError,
    super.stackTrace,
  });
}

class CacheException extends AppException {
  const CacheException(
    super.message, {
    super.code,
    super.originalError,
    super.stackTrace,
  });
}

class TimeoutException extends AppException {
  const TimeoutException(
    super.message, {
    super.code,
    super.originalError,
    super.stackTrace,
  });
}

class UnknownException extends AppException {
  const UnknownException(
    super.message, {
    super.code,
    super.originalError,
    super.stackTrace,
  });
}

class Result<T> {
  final T? data;
  final AppException? error;
  final bool isLoading;

  const Result._({this.data, this.error, this.isLoading = false});

  factory Result.success(T data) => Result._(data: data);
  factory Result.error(AppException error) => Result._(error: error);
  factory Result.loading() => Result._(isLoading: true);

  bool get isSuccess => data != null && error == null;
  bool get isError => error != null;
  bool get isLoadingState => isLoading;

  T? get value => data;
  AppException? get exception => error;

  R fold<R>({
    required R Function(T data) onSuccess,
    required R Function(AppException error) onError,
    R Function()? onLoading,
  }) {
    if (isLoading) {
      return onLoading?.call() ?? onError(UnknownException('Loading'));
    }
    if (data != null) return onSuccess(data as T);
    return onError(error ?? UnknownException('Unknown'));
  }

  Result<R> map<R>(R Function(T data) transform) {
    if (data != null) return Result.success(transform(data as T));
    return Result.error(error ?? UnknownException('Unknown'));
  }

  Result<R> flatMap<R>(Result<R> Function(T data) transform) {
    if (data != null) return transform(data as T);
    return Result.error(error ?? UnknownException('Unknown'));
  }
}

extension ResultExtension<T> on Future<Result<T>> {
  Future<Result<T>> handleError(
    AppException Function(dynamic error) onError,
  ) async {
    try {
      return await this;
    } catch (e) {
      return Result.error(onError(e));
    }
  }
}
