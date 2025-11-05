// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mainuser.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MainUser _$MainUserFromJson(Map<String, dynamic> json) => MainUser(
  profile: ProfileModel.fromJson(json['profile'] as Map<String, dynamic>),
  tasks: (json['tasks'] as List<dynamic>)
      .map((e) => TasksModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$MainUserToJson(MainUser instance) => <String, dynamic>{
  'profile': instance.profile,
  'tasks': instance.tasks,
};
