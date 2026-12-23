class UrlUtils {
  const UrlUtils._();

  /// Override with `--dart-define=BASE_URL=https://api.example.com`.
  static const String baseUrl = String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'https://jsonplaceholder.typicode.com',
  );

  static const String transactionListUrl = '/posts';
  static const String transactionStatusUpdateUrl = '/posts';
}
