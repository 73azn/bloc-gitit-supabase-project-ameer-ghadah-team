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
  EmployeeBloc() : super(EmployeeState.loaded(GetIt.I.get<MainUser>())) {
    on<EmployeeEvent>((event, emit) async {
      await event.when(refresh: _refreshed, taskEdit: _taskAccpted);
    });
  }

  Future<void> _refreshed(MainUser mainUser) async {
    emit(EmployeeState.loading());
    await MainUserUtils.getAssignedTasks(mainUser.profile).whenComplete(() {});

    emit(EmployeeState.loaded(mainUser));
  }

  Future<void> _taskAccpted(TasksModel task) async {
    mainUser.tasks[mainUser.tasks.indexOf(task)] =
        await MainUserUtils.taskChecked(task);

    task.status == 'in_progress'
        ? emit(EmployeeState.acceptedTask(task))
        : emit(EmployeeState.finishedTask(task));

    emit(EmployeeState.loaded(mainUser));
  }
}
