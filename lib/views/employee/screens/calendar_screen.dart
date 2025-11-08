// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'employee_screen.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<EmployeeBloc>();
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F0),
      appBar: AppBar(backgroundColor: const Color(0xFFD6A99D)),
      body: Container(
        child: BlocBuilder<EmployeeBloc, EmployeeState>(
          builder: (context, state) {
            return SfCalendar(
              onTap: (calendarTapDetails) {
                if (calendarTapDetails.appointments != null &&
                    calendarTapDetails.appointments!.first != null) {
                  TasksModel task = calendarTapDetails.appointments!.first;
                  simpleTaskAction(
                    () {
                      bloc.add(EmployeeEvent.taskEdit(task));
                      context.pop();
                    },
                    context,
                    task,
                  );
                }
              },
              view: CalendarView.week,
              showWeekNumber: true,
              monthViewSettings: MonthViewSettings(
                showAgenda: false,
                appointmentDisplayMode: MonthAppointmentDisplayMode.appointment,
              ),

              dataSource: TaskDataSource(
                GetIt.I
                    .get<MainUser>()
                    .tasks
                    .where((e) => !_finishedOnly.contains(e.status))
                    .toList(),
              ),
            );
          },
        ),
      ),
    );
  }
}

class TaskDataSource extends CalendarDataSource {
  TaskDataSource(List<TasksModel> source) {
    appointments = source;
  }
  @override
  DateTime getEndTime(int index) {
    return appointments![index].dateTimeDueDate();
  }

  @override
  String getSubject(int index) {
    return appointments![index].title;
  }

  @override
  DateTime getStartTime(int index) {
    return appointments![index].dateTimeFrom();
  }

  @override
  Color getColor(int index) {
    TasksModel task = appointments![index];
    switch (task.priority) {
      case 'urgent':
        return Color(0xFFA72703);
      case 'high':
        return Color(0xFFE9A319);
      case 'medium':
        return Color(0xFF1B56FD);
      default:
        return Color(0xFF31694E);
    }
  }
}
