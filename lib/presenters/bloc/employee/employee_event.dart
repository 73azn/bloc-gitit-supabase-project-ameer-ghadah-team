part of 'employee_bloc.dart';

@freezed
class EmployeeEvent with _$EmployeeEvent {
  const factory EmployeeEvent.refresh(MainUser mainUser) = _Refresh;
  const factory EmployeeEvent.taskAccpted(TasksModel task) = _TaskAccpted;
  const factory EmployeeEvent.taskDone(TasksModel task) = _TaskDone;
}
