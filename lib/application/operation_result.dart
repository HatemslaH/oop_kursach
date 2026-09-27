class OperationResult {
  OperationResult({required this.success, required this.message});

  final bool success;
  final String message;

  static OperationResult ok(String message) => OperationResult(success: true, message: message);

  static OperationResult fail(String message) => OperationResult(success: false, message: message);
}
