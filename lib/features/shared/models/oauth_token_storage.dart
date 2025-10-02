class OAuthTokenStorage {
  final String accessToken;
  final int expirationDate;

  OAuthTokenStorage({
    required this.accessToken,
    required this.expirationDate,
  });

  factory OAuthTokenStorage.fromJson(Map<String, dynamic> json) =>
      OAuthTokenStorage(
        accessToken: json["accessToken"],
        expirationDate: json["expirationDate"],
      );

  Map<String, dynamic> toJson() => {
        "accessToken": accessToken,
        "expirationDate": expirationDate,
      };
}
