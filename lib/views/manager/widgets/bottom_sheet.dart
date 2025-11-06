import 'package:flutter/material.dart';

class BottomSheet extends StatefulWidget {
  const BottomSheet({super.key});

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

  final List<String> _priorityOption = ['High', 'Medium', 'Low'];
  final List<String> _employees = ['Amer', 'Ghadah', 'Sarah'];
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 16,
        right: 16,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom ,
      ),


      );
  }
}
