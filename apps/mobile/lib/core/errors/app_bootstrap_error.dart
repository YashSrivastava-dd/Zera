/// Thrown when application bootstrap fails before the widget tree is ready.
class AppBootstrapError implements Exception {
  const AppBootstrapError(this.message, [this.cause]);

  final String message;
  final Object? cause;

  @override
  String toString() =>
      'AppBootstrapError: $message${cause != null ? ' ($cause)' : ''}';
}
