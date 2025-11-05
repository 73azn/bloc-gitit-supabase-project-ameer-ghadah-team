// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_comments.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TaskCommentsModel _$TaskCommentsModelFromJson(Map<String, dynamic> json) =>
    TaskCommentsModel(
      id: json['id'] as String,
      taskId: json['task_id'] as String,
      userId: json['user_id'] as String,
      comment: json['comment'] as String,
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$TaskCommentsModelToJson(TaskCommentsModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'task_id': instance.taskId,
      'user_id': instance.userId,
      'comment': instance.comment,
      'created_at': instance.createdAt,
    };
