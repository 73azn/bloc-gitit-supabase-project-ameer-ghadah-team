import 'package:flutter/material.dart';

class BottomSheet extends StatefulWidget {
  final List<String> employees;
  final void Function() onSubmit;
  const BottomSheet({
    super.key,
    required this.employees,
    required this.onSubmit,
  });

  @override
  State<BottomSheet> createState() => _BottomSheetState();
}

class _BottomSheetState extends State<BottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final desController = TextEditingController();
  String selectedPriority = '';
  String? assignedTo;
  DateTime deadline = DateTime.now().add(Duration(days: 1));

  @override
  void initState() {
    super.initState();
    if (widget.employees.isNotEmpty) {
      assignedTo = widget.employees.first;
    }
  }
  @override
  Widget build(BuildContext context) {
    return const Scaffold();
  }
}
