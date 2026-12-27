import 'package:freezed_annotation/freezed_annotation.dart';

import 'json_dates.dart';

part 'account.freezed.dart';
part 'account.g.dart';

@freezed
abstract class UserProfile with _$UserProfile {
  @ApiDateConverter()
  const factory UserProfile({
    required String name,
    required String email,
    required DateTime createdAt,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, Object?> json) =>
      _$UserProfileFromJson(json);
}

/// Tokens de uma sessão. Não tem `toString` gerado, para nunca ir ao log.
@Freezed(toStringOverride: false)
abstract class Session with _$Session {
  const factory Session({
    required String userId,
    required String accessToken,

    /// Vencimento no relógio deste aparelho, que pode estar errado.
    required DateTime expiresAt,
    required String refreshToken,
  }) = _Session;

  factory Session.fromJson(Map<String, Object?> json) =>
      _$SessionFromJson(json);
}
