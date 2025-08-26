class LocalKeys {
  LocalKeys._();

  static final LocalKeys _instance = LocalKeys._();

  static LocalKeys get instance => _instance;

  final String accessToken = "token";
  final String userName = "user name";
  final String rememberMe = "remember me";

}