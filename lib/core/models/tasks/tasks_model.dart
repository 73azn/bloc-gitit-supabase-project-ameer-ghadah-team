// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';

part 'tasks_model.freezed.dart';
part 'tasks_model.g.dart';

@freezed
@JsonSerializable()
class TasksModel with _$TasksModel {
  TasksModel({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.priority,
    required this.dueDate,
    required this.createdBy,
    required this.assignedTo,
    required this.createdAt,
  });
  @override
  String id;
  @override
  String title;
  @override
  String description;
  @override
  String status;
  @override
  String priority;
  @override
  @JsonKey(name: "due_date")
  @override
  String dueDate;
  @override
  @JsonKey(name: "created_by")
  String createdBy;
  @override
  @JsonKey(name: "assigned_to")
  @override
  String assignedTo;
  @override
  @JsonKey(name: "created_at")
  String createdAt;

  factory TasksModel.fromJson(Map<String, Object?> json) =>
      _$TasksModelFromJson(json);

  Map<String, Object?> toJson() => _$TasksModelToJson(this);

  DateTime dateTimeDueDate() =>
      DateFormat("yyyy-MM-dd'T'HH:mm:ss").parse(dueDate);
  DateTime dateTimeFrom() =>
      DateFormat("yyyy-MM-dd'T'HH:mm:ss").parse(createdAt);
  
}
