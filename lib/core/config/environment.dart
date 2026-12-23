class Environment {
  static const String baseUrl = String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'https://spa-timenew.spa-time.net/mdq'
    //'https://spa-time.net/mdq',
  );

  static const String envName = String.fromEnvironment(
    'ENV_NAME',
    defaultValue: 'production',
  );

  static const Duration receiveTimeout = Duration(seconds: 15);
  static const Duration connectionTimeout = Duration(seconds: 15);
}
