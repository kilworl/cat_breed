class ApiConstants {
  // Base URL
  static const String baseUrl = 'https://api.thecatapi.com/v1';

  // API Key
  static const String apiKey =
      'live_99Qe4Ppj34NqplyLW67xCV7Ds0oSLKGcWWYnSzMJY9C00u0HUR4azXvWkyW2nr';

  // Endpoints
  static const String breedsEndpoint = '/breeds';

  // Headers
  static Map<String, String> get headers => {
    'x-api-key': apiKey,
    'Content-Type': 'application/json',
  };
}
