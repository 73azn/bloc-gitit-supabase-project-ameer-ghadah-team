part of '../screens/employee_screen.dart';

class UrgentTasksWidget extends StatelessWidget {
  const UrgentTasksWidget({super.key, required this.bloc});

  final EmployeeBloc bloc;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EmployeeBloc, EmployeeState>(
      builder: (context, state) {
        return state.maybeWhen(
          error: (msg) => Text(msg),
          loading: () => Column(
            children: [
              Text(
                "Urgent tasks",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              tasksShimmerHorizontal(),
            ],
          ),
          loaded: (mainUser) {
            List<TasksModel> importantTasks = bloc.mainUser.tasks
                .where(
                  (e) => e.priority == 'urgent' && _showOnly.contains(e.status),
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
                          itemBuilder: (BuildContext context, int index) {
                            return GestureDetector(
                              onTap: () {
                                simpleTaskAction(
                                  () {
                                    bloc.add(
                                      EmployeeEvent.taskEdit(
                                        importantTasks[index],
                                      ),
                                    );
                                    context.pop();
                                  },
                                  context,
                                  importantTasks[index],
                                );
                              },
                              child: ImportantTaskWidget(
                                task: importantTasks[index],
                              ),
                            );
                          },
                          separatorBuilder: (BuildContext context, int index) {
                            return SizedBox(width: 16);
                          },
                          itemCount: importantTasks.length,
                        ),
                      ),
                    ],
                  );
          },
          orElse: () => SizedBox(),
        );
      },
    );
  }
}
