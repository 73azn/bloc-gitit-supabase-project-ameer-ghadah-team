// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:task_management/core/models/profile/profile_model.dart';
import 'package:task_management/core/models/tasks/tasks_model.dart';

part 'mainuser.freezed.dart';
part 'mainuser.g.dart';

@freezed
@JsonSerializable()
class MainUser with _$MainUser {
  @override
  final ProfileModel profile;
  @override
  List<TasksModel> tasks;
  MainUser({required this.profile, required this.tasks});

  factory MainUser.fromJson(Map<String, dynamic> json) =>
      _$MainUserFromJson(json);

  Map<String, Object?> toJson() => _$MainUserToJson(this);
}
