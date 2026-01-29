import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../logic/task_cubit.dart';
import '../widgets/app_button.dart';
import '../widgets/app_input.dart';

class TaskFormScreen extends StatefulWidget {
  const TaskFormScreen({super.key});

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  final _todoController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Task')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              AppInput(
                label: 'Task Content',
                controller: _todoController,
                validator: (value) =>
                    value!.isEmpty ? 'Please enter task' : null,
              ),
              const SizedBox(height: 24),
              AppButton(
                text: 'Add Task',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    context.read<TaskCubit>().addTask(_todoController.text);
                    Navigator.pop(context);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
