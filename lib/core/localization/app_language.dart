/// The language currently shown by the app, for code that has no BuildContext.
/// The root widget keeps it up to date. It stays null until the first build.
abstract final class AppLanguage {
  static String? code;
}
