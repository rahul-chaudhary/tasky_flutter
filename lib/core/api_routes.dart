abstract final class ApiRoutes {
  static const String baseUrl = 'http://localhost:8000';
  static const String authenticate = '$baseUrl/authenticate';
  static const String auth = '$authenticate/auth';
  static const String task = '$baseUrl/task';
  static const String createTask = '$task/create';
}