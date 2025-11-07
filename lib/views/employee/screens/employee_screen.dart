import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:percent_indicator/flutter_percent_indicator.dart';
import 'package:task_management/common/widgets/duedate_widget.dart';
import 'package:task_management/common/widgets/task_widget.dart';
import 'package:task_management/core/models/main_user/mainuser.dart';
import 'package:task_management/core/models/profile/profile_model.dart';
import 'package:task_management/core/models/tasks/tasks_model.dart';
import 'package:task_management/presenters/bloc/employee/employee_bloc.dart';
import 'package:task_management/views/employee/widgets/important_task_widget.dart';
import 'package:flutter_sticky_header/flutter_sticky_header.dart';

final _showOnly = ['pending', 'in_progress'];
final _finishedOnly = ['completed', 'cancelled'];

class EmployeeScreen extends StatelessWidget {
  EmployeeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //this might be removed after the bloc
    //}{}{}{}{}{}{}{}{screen items structure}{}{}{}{}{}{}{}{}{}{

    //}{}{}{}{}{}{}{}{screen items structure}{}{}{}{}{}{}{}{}{}{
    return BlocProvider(
      create: (context) => EmployeeBloc(),
      child: Builder(
        builder: (context) {
          var bloc = context.read<EmployeeBloc>();
          return Scaffold(
            appBar: AppBar(
              shadowColor: Colors.black,
              elevation: 4,
              scrolledUnderElevation: 4,
              title: Row(
                spacing: 16,
                children: [
                  CircleAvatar(radius: 24, child: Icon(Icons.person)),
                  Column(
                    children: [
                      Text("Hello!", style: TextStyle(fontSize: 16)),
                      Text(
                        bloc.mainUser.profile.fullName!,
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              actions: [
                Padding(
                  padding: EdgeInsets.only(right: 16),
                  child: Icon(Icons.notifications),
                ),
              ],
            ),
            body: BlocListener<EmployeeBloc, EmployeeState>(
              listener: (context, state) {},
              child: NestedScrollView(
                headerSliverBuilder:
                    (BuildContext context, bool innerBoxIsScrolled) {
                      return [
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Color(0xFF5F33E1),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(28),
                                ),
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 24,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      ConstrainedBox(
                                        constraints: BoxConstraints(
                                          maxWidth: 100,
                                          maxHeight: 80,
                                        ),
                                        child: Text(
                                          "overall task",
                                          overflow: TextOverflow.clip,
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 22,
                                            color: Color(0xFFEEE9FF),
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 28),
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadiusGeometry.all(
                                                  Radius.circular(12),
                                                ),
                                          ),
                                          elevation: 0,
                                          overlayColor: Colors.transparent,
                                        ),
                                        onPressed: () {},
                                        child: Text(
                                          "view tasks",
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  BlocBuilder<EmployeeBloc, EmployeeState>(
                                    builder: (context, state) {
                                      List<TasksModel> completed = bloc
                                          .mainUser
                                          .tasks
                                          .where(
                                            (element) => _finishedOnly.contains(
                                              element.status,
                                            ),
                                          )
                                          .toList();

                                      double percent =
                                          bloc.mainUser.tasks.isEmpty
                                          ? 0.0
                                          : completed.length /
                                                bloc.mainUser.tasks.length;

                                      return TweenAnimationBuilder<double>(
                                        tween: Tween<double>(
                                          begin: 0.0,
                                          end: percent,
                                        ),
                                        duration: const Duration(
                                          milliseconds: 2000,
                                        ), // Your duration
                                        builder:
                                            (
                                              context,
                                              double animatedPercent,
                                              child,
                                            ) {
                                              return CircularPercentIndicator(
                                                animation: false,
                                                progressColor: Color(
                                                  0xFFEEE9FF,
                                                ),
                                                backgroundColor: Color(
                                                  0x4CEEE9FF,
                                                ),
                                                lineWidth: 10,
                                                circularStrokeCap:
                                                    CircularStrokeCap.round,
                                                radius: 48,
                                                percent: animatedPercent,
                                                reverse: true,
                                                center: Text(
                                                  "${(animatedPercent * 100).toStringAsFixed(1)}%", // <-- Use the animated value here too
                                                  style: TextStyle(
                                                    color: Color(0xFFEEE9FF),
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              );
                                            },
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ];
                    },

                body: RefreshIndicator(
                  onRefresh: () async {
                    bloc.add(EmployeeEvent.refresh(bloc.mainUser));
                  },
                  child: SafeArea(
                    child: Column(
                      children: [
                        BlocBuilder<EmployeeBloc, EmployeeState>(
                          builder: (context, state) {
                            state.whenOrNull(
                              error: (msg) => Text(msg),
                              loading: () => CircularProgressIndicator(),
                            );
                            List<TasksModel> importantTasks = bloc
                                .mainUser
                                .tasks
                                .where(
                                  (e) =>
                                      e.priority == 'urgent' &&
                                      _showOnly.contains(e.status),
                                )
                                .toList();
                            return importantTasks.isEmpty
                                ? SizedBox()
                                : Column(
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 16,
                                          vertical: 4,
                                        ),
                                        child: Text(
                                          "Urgent tasks",
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        height: 134,

                                        child: ListView.separated(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 8,
                                          ),
                                          scrollDirection: Axis.horizontal,
                                          itemBuilder:
                                              (
                                                BuildContext context,
                                                int index,
                                              ) {
                                                return ImportantTaskWidget(
                                                  task: importantTasks[index],
                                                );
                                              },
                                          separatorBuilder:
                                              (
                                                BuildContext context,
                                                int index,
                                              ) {
                                                return SizedBox(width: 16);
                                              },
                                          itemCount: importantTasks.length,
                                        ),
                                      ),
                                    ],
                                  );
                          },
                        ),
                        Container(
                          width: double.infinity,
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 4,
                            ),
                            child: Text(
                              textAlign: TextAlign.center,
                              "All tasks",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        BlocBuilder<EmployeeBloc, EmployeeState>(
                          builder: (context, state) {
                            state.whenOrNull(
                              error: (msg) {
                                return Text(msg);
                              },
                              loading: () {
                                return CircularProgressIndicator();
                              },
                            );
                            List<TasksModel> otherTasks = bloc.mainUser.tasks
                                .where(
                                  (e) =>
                                      _showOnly.contains(e.status) &&
                                      e.priority != 'urgent',
                                )
                                .toList();
                            return otherTasks.isEmpty
                                ? Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        border: BoxBorder.all(),
                                        color: Colors.white,
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(16),
                                        ),
                                      ),
                                      child: Column(
                                        children: [
                                          Text("No other tasks yet"),
                                          IconButton(
                                            onPressed: () => (bloc.add(
                                              EmployeeEvent.refresh(
                                                bloc.mainUser,
                                              ),
                                            )),
                                            icon: Icon(CupertinoIcons.refresh),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                : Expanded(
                                    child: ListView.separated(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 8,
                                      ),
                                      itemBuilder: (context, index) {
                                        return GestureDetector(
                                          onTap: () {
                                            final task = otherTasks[index];
                                            simpleTaskAction(
                                              () {
                                                bloc.add(
                                                  EmployeeEvent.taskAccpted(
                                                    otherTasks[index],
                                                  ),
                                                );
                                                context.pop();
                                              },
                                              context,
                                              task,
                                            );
                                          },
                                          child: TaskWidget(
                                            task: otherTasks[index],
                                          ),
                                        );
                                      },
                                      separatorBuilder: (context, index) {
                                        return SizedBox(height: 16);
                                      },
                                      itemCount: otherTasks.length,
                                    ),
                                  );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<dynamic> simpleTaskAction(
    void Function() function,
    BuildContext context,
    TasksModel task,
  ) async {
    return showDialog(
      context: context,
      builder: (builder) {
        return Dialog(
          child: SafeArea(
            child: SizedBox(
              width: 400,
              height: 300,
              child: Column(
                children: [
                  ConstrainedBox(
                    constraints: BoxConstraints(minWidth: 200),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Text(
                        overflow: TextOverflow.ellipsis,
                        task.title,
                        style: TextStyle(fontSize: 24),
                      ),
                    ),
                  ),
                  Divider(),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxHeight: 150),
                      child: Text(
                        overflow: TextOverflow.fade,

                        task.description,
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        DueDateWidget(dueDate: task.dueDate),
                        ElevatedButton(
                          onPressed: function,
                          child: Text(
                            task.status == 'pending' ? 'accept' : 'done',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}



// Expanded(
//               child: ListView.separated(
//                 padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                 itemBuilder: (context, index) {
//                   return TaskWidget(task: mainUser.tasks[index]);
//                 },
//                 separatorBuilder: (context, index) {
//                   return SizedBox(height: 16);
//                 },
//                 itemCount: mainUser.tasks.length,
//               ),
//             ),