import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:get_it/get_it.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:task_management/common/main_user_utils.dart';
import 'package:task_management/core/models/main_user/mainuser.dart';
import 'package:task_management/core/models/tasks/tasks_model.dart';

part 'employee_event.dart';
part 'employee_state.dart';
part 'employee_bloc.freezed.dart';

class EmployeeBloc extends Bloc<EmployeeEvent, EmployeeState> {
  MainUser mainUser = GetIt.I.get<MainUser>();
  EmployeeBloc() : super(EmployeeState.loading()) {
    on<EmployeeEvent>((event, emit) async {
      await event.when(
        refresh: _refreshed,
        taskAccpted: _taskAccpted,
        taskDone: _taskDone,
      );
    });
  }

  Future<void> _refreshed(MainUser mainUser) async {
    emit(EmployeeState.loading());

    await MainUserUtils.getAssignedTasks(mainUser.profile).whenComplete(() {});
    emit(EmployeeState.loaded(GetIt.I.get<MainUser>()));
  }

  Future<void> _taskAccpted(TasksModel task) async {
    emit(EmployeeState.loading());
    mainUser.tasks[mainUser.tasks.indexOf(task)] =
        await MainUserUtils.taskChecked(task);

    ;
    emit(EmployeeState.loaded(mainUser));
  }

  Future<void> _taskDone(TasksModel task) async {}
}
