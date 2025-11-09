part of '../screens/employee_screen.dart';

class OverAllTasksWidget extends StatelessWidget {
  const OverAllTasksWidget({super.key, required this.bloc});

  final EmployeeBloc bloc;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EmployeeBloc, EmployeeState>(
      builder: (context, state) {
        List<TasksModel> completed = bloc.mainUser.tasks
            .where((element) => _finishedOnly.contains(element.status))
            .toList();

        double percent = bloc.mainUser.tasks.isEmpty
            ? 1
            : completed.length / bloc.mainUser.tasks.length;
        return SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFD6A99D),
                borderRadius: BorderRadius.all(Radius.circular(28)),
              ),
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: 150,
                          maxHeight: 80,
                        ),
                        child: Text(
                          "Task tracker",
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
                            borderRadius: BorderRadiusGeometry.all(
                              Radius.circular(12),
                            ),
                          ),
                          elevation: 0,
                          overlayColor: Colors.transparent,
                        ),
                        onPressed: () {
                          context.push('/employee/cal');
                        },
                        child: Text(
                          "View Calander",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0.0, end: percent),
                    duration: const Duration(
                      milliseconds: 2000,
                    ), // Your duration
                    builder: (context, double animatedPercent, child) {
                      return CircularPercentIndicator(
                        animation: false,
                        progressColor: Color(0xFFEEE9FF),
                        backgroundColor: Color(0x4CEEE9FF),
                        lineWidth: 10,
                        circularStrokeCap: CircularStrokeCap.round,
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
