part of '../screens/employee_screen.dart';

class TasksWidget extends StatelessWidget {
  const TasksWidget({super.key, required this.bloc});

  final EmployeeBloc bloc;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EmployeeBloc, EmployeeState>(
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
              (e) => _showOnly.contains(e.status) && e.priority != 'urgent',
            )
            .toList();
        return otherTasks.isEmpty
            ? Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    border: BoxBorder.all(),
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(16)),
                  ),
                  child: Column(
                    children: [
                      Text("No other tasks yet"),
                      IconButton(
                        onPressed: () =>
                            (bloc.add(EmployeeEvent.refresh(bloc.mainUser))),
                        icon: Icon(CupertinoIcons.refresh),
                      ),
                    ],
                  ),
                ),
              )
            : Expanded(
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        final task = otherTasks[index];
                        simpleTaskAction(
                          () {
                            bloc.add(
                              EmployeeEvent.taskAccpted(otherTasks[index]),
                            );
                            context.pop();
                          },
                          context,
                          task,
                        );
                      },
                      child: TaskWidget(task: otherTasks[index]),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: 16);
                  },
                  itemCount: otherTasks.length,
                ),
              );
      },
    );
  }
}
