enum Environment { dev, staging, prod }

class EnvironmentConfig {
  const EnvironmentConfig({
    required this.environment,
    required this.appName,
    required this.baseUrl,
    required this.enableNetworkLogs,
  });

  final Environment environment;
  final String appName;
  final String baseUrl;
  final bool enableNetworkLogs;
}

class AppEnvironment {
  AppEnvironment._();

  static late final EnvironmentConfig current;

  static void configure(Environment environment) {
    current = switch (environment) {
      Environment.dev => const EnvironmentConfig(
        environment: Environment.dev,
        appName: 'Bachat Dev',
        baseUrl: 'https://api.example.com',
        enableNetworkLogs: true,
      ),
      Environment.staging => const EnvironmentConfig(
        environment: Environment.staging,
        appName: 'Bachat Staging',
        baseUrl: 'https://staging-api.example.com',
        enableNetworkLogs: true,
      ),
      Environment.prod => const EnvironmentConfig(
        environment: Environment.prod,
        appName: 'Bachat',
        baseUrl: 'https://api.example.com',
        enableNetworkLogs: false,
      ),
    };
  }
}
