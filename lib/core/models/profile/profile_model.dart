import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_model.freezed.dart';
part 'profile_model.g.dart';

@freezed
@JsonSerializable()
class ProfileModel with _$ProfileModel {
  ProfileModel({
    required this.id,
    this.fullName,
    required this.role,
    this.avatarUrl,
    required this.createdAt,
  });
  @override
  String id;
  @override
  @JsonKey(name: "full_name")
  String? fullName;
  @override
  String role;
  @override
  @JsonKey(name: "avatar_url")
  String? avatarUrl;
  @override
  @JsonKey(name: "created_at")
  String createdAt;

  factory ProfileModel.fromJson(Map<String, Object?> json) =>
      _$ProfileModelFromJson(json);

  Map<String, Object?> toJson() => _$ProfileModelToJson(this);
}
