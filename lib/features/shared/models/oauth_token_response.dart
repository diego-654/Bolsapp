class OAuthTokenResponse {
  final String accessToken;
  final String tokenType;
  final int expiresIn;
  final String scope;

  OAuthTokenResponse({
    required this.accessToken,
    required this.tokenType,
    required this.expiresIn,
    required this.scope,
  });

  factory OAuthTokenResponse.fromJson(Map<String, dynamic> json) =>
      OAuthTokenResponse(
        accessToken: json["access_token"],
        tokenType: json["token_type"],
        expiresIn: json["expires_in"],
        scope: json["scope"],
      );

  Map<String, dynamic> toJson() => {
        "access_token": accessToken,
        "token_type": tokenType,
        "expires_in": expiresIn,
        "scope": scope,
      };
}
