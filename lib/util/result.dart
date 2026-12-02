sealed class Result<T> {}

class Success<T> extends Result<T> {
  final T data;

  Success(this.data);
}

class Error<T> extends Result<T> {
  final String message;

  Error(this.message);
}

Future<Result<T>> runCatching<T>(Future<Result<T>> Function() block) async {
  try {
    return await block();
  } catch (e) {
    return Error(e.toString());
  }
}
