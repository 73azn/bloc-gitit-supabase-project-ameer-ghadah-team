// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tasks_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TasksModel _$TasksModelFromJson(Map<String, dynamic> json) => TasksModel(
  id: json['id'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  status: json['status'] as String,
  priority: json['priority'] as String,
  dueDate: json['due_date'] as String,
  createdBy: json['created_by'] as String,
  assignedTo: json['assigned_to'] as String,
  createdAt: json['created_at'] as String,
);

Map<String, dynamic> _$TasksModelToJson(TasksModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'status': instance.status,
      'priority': instance.priority,
      'due_date': instance.dueDate,
      'created_by': instance.createdBy,
      'assigned_to': instance.assignedTo,
      'created_at': instance.createdAt,
    };
