/// Base class for errors the app creates on purpose.
///
/// [message] must be safe and simple to show to a farmer. Never put stack
/// traces, passwords or other sensitive details inside it.
class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

/// The device has no internet or the server could not be reached.
class NetworkException extends AppException {
  const NetworkException([
    super.message = 'No internet connection. Please try again.',
  ]);
}

/// A value entered by the user is not valid.
class ValidationException extends AppException {
  const ValidationException(super.message);
}

/// Anything unexpected that we did not plan for.
class UnknownException extends AppException {
  const UnknownException([
    super.message = 'Something went wrong. Please try again.',
  ]);
}
