// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_comments.freezed.dart';
part 'task_comments.g.dart';

@freezed
@JsonSerializable()
class TaskCommentsModel with _$TaskCommentsModel {
  @override
  String id;
  @override
  @JsonKey(name: "task_id")
  String taskId;
  @override
  @JsonKey(name: "user_id")
  String userId;
  @override
  String comment;
  @override
  @JsonKey(name: "created_at")
  String createdAt;

  TaskCommentsModel({
    required this.id,
    required this.taskId,
    required this.userId,
    required this.comment,
    required this.createdAt,
  });

  factory TaskCommentsModel.fromJson(Map<String, dynamic> json) =>
      _$TaskCommentsModelFromJson(json);

  Map<String, dynamic> toJson() => _$TaskCommentsModelToJson(this);
}
