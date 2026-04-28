Map<String, String> getHeader(String token) {
  return {"Authorization": "Bearer $token", "Cookie": "jwtToken=$token"};
}
