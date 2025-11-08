import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';
import 'package:task_management/common/extentions/string_extention.dart';
import 'package:task_management/common/shimmers/shimmers.dart';
import 'package:task_management/common/utils.dart';
import 'package:task_management/common/widgets/task_card.dart';
import 'package:task_management/core/models/main_user/mainuser.dart';
import 'package:task_management/core/models/tasks/tasks_model.dart';
import 'package:task_management/presenters/bloc/employee/employee_bloc.dart';
import 'package:task_management/views/employee/utils/employee_utils.dart';
import 'package:task_management/views/employee/widgets/employee_app_bar.dart';
import 'package:task_management/views/employee/widgets/important_task_widget.dart';

// sub files
part 'package:task_management/views/employee/widgets/tasks_widget.dart';
part 'package:task_management/views/employee/widgets/over_all_tasks_widget.dart';
part 'package:task_management/views/employee/widgets/urgent_tasks_widget.dart';
part 'calendar_screen.dart';

final _showOnly = ['pending', 'in_progress'];
final _finishedOnly = ['completed', 'cancelled'];

class EmployeeScreen extends StatelessWidget {
  const EmployeeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        var bloc = context.read<EmployeeBloc>();
        return Scaffold(
          backgroundColor: const Color(0xFFF0F0F0),
          appBar: EmployeeAppBar(bloc: bloc),
          body: BlocListener<EmployeeBloc, EmployeeState>(
            listener: (context, state) {
              state.when(
                loading: () {},
                loaded: (mainUser) {},
                error: (String msg) {
                  Utils.snackBar(context, msg, isError: true);
                },
                acceptedTask: (TasksModel task) {
                  Utils.snackBar(
                    context,
                    "task ${task.title.short()} accpted 📝",
                  );
                },
                finishedTask: (TasksModel task) {
                  Utils.snackBar(
                    context,
                    "task ${task.title.short()} finished ✅",
                  );
                },
              );
            },
            child: NestedScrollView(
              headerSliverBuilder:
                  (BuildContext context, bool innerBoxIsScrolled) {
                    return [OverAllTasksWidget(bloc: bloc)];
                  },

              body: RefreshIndicator(
                onRefresh: () async {
                  bloc.add(EmployeeEvent.refresh(bloc.mainUser));
                },
                child: SafeArea(
                  child: Column(
                    children: [
                      UrgentTasksWidget(bloc: bloc),

                      Divider(),
                      TasksWidget(bloc: bloc),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
