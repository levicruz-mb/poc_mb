abstract final class Env {
  static const flavor = String.fromEnvironment('FLAVOR');
  static const apiBaseUrl = String.fromEnvironment('API_BASE_URL');

  static bool get isDev => flavor == 'dev';
  static bool get isStg => flavor == 'stg';
  static bool get isPrd => flavor == 'prd';

  static void assertValid() {
    if (flavor.isEmpty) {
      throw StateError(
        '[Env] FLAVOR not set. '
        'Pass --dart-define-from-file=env/[flavor].env at build time.',
      );
    }
    if (!isDev && !isStg && !isPrd) {
      throw ArgumentError(
        '[Env] Invalid flavor: "$flavor". Expected: dev | stg | prd.',
      );
    }
    if (apiBaseUrl.isEmpty) {
      throw StateError(
        '[Env] API_BASE_URL not set for flavor "$flavor". '
        'Check env/$flavor.env.',
      );
    }
  }
}
