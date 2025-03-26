enum Method {
  GET,
  POST,
  PUT,
  DELETE,
  PATCH;

  String get toApiString {
    switch (this) {
      case Method.GET:
        return 'GET';
      case Method.POST:
        return 'POST';
      case Method.PUT:
        return 'PUT';
      case Method.DELETE:
        return 'DELETE';
      case Method.PATCH:
        return 'PATCH';
    }
  }
}
