import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

@freezed
abstract class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String uid,
    required String email,
    required String role, // 'admin', 'pastor', 'clerk'
    String? assignedChurchId, // e.g. 'marikina-central'
    @Default(true) bool isActive,
  }) = _UserProfile;
  const UserProfile._();

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);

  bool get isAdmin => role == 'admin';
  bool get isPastor => role == 'pastor';
  bool get isClerk => role == 'clerk';
}
