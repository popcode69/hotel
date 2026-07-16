abstract class Failure {
  final String message;
  const Failure(this.message);

  @override
  String toString() => message;
}

class ServerFailure extends Failure {
  const ServerFailure([String message = 'A server error occurred. Please try again.']) : super(message);
}

class CacheFailure extends Failure {
  const CacheFailure([String message = 'Cache access error.']) : super(message);
}

class NetworkFailure extends Failure {
  const NetworkFailure([String message = 'No Internet connection.']) : super(message);
}

class ValidationFailure extends Failure {
  const ValidationFailure(String message) : super(message);
}
