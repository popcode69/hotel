import '../errors/failures.dart';

abstract class Result<T> {
  const Result();

  bool get isSuccess => this is SuccessState<T>;
  bool get isError => this is ErrorState<T>;

  T get data => (this as SuccessState<T>).value;
  Failure get failure => (this as ErrorState<T>).error;
}

class SuccessState<T> extends Result<T> {
  final T value;
  const SuccessState(this.value);
}

class ErrorState<T> extends Result<T> {
  final Failure error;
  const ErrorState(this.error);
}

abstract class UseCase<Type, Params> {
  Future<Result<Type>> call(Params params);
}

class NoParams {}
