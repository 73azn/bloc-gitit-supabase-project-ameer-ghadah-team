part of 'employee_bloc.dart';

@freezed
class EmployeeState with _$EmployeeState {
  const factory EmployeeState.loaded(MainUser mainUser) = _Loaded;
  const factory EmployeeState.error(String msg) = _ErrorState;
  const factory EmployeeState.acceptedTask(TasksModel task) = _AccptedTask;
  const factory EmployeeState.finishedTask(TasksModel task) = _FinishedTask;
  const factory EmployeeState.loading() = _Loading;
}
