import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../Bloc/task_bloc.dart';

class NewTaskScreen extends StatefulWidget {
  const NewTaskScreen({super.key});

  @override
  State<NewTaskScreen> createState() => _NewTaskScreenState();
}

class _NewTaskScreenState extends State<NewTaskScreen> {
  @override
  @override
  void initState() {
    super.initState();
    context.read<TaskBloc>().add(GetNewTask());
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<TaskBloc, TaskState>(
        builder: (context, state) {
          if (state is LoddingState) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is NewTaskState) {
            return ListView.separated(
              itemCount: state.newTaskList.length,
              itemBuilder: (context, index) {
                return TaskCard(
                  title: state.newTaskList[index].title ?? '',
                  discription: state.newTaskList[index].description ?? '',
                  status: state.newTaskList[index].status ?? '',
                  createdDate: state.newTaskList[index].createdDate ?? '',
                );
              },
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox(height: 5);
              },
            );
          }
          return Center(child: Text('Error New Task'));
        },
        listener: (context, state) {},
      ),
    );
  }
}

class TaskCard extends StatelessWidget {
  const TaskCard({
    super.key,
    required this.title,
    required this.discription,
    required this.status,
    required this.createdDate,

  });
  final String title;
  final String discription;
  final String status;
  final String createdDate;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Colors.white,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
            ),
            Text(discription),
            Text(DateFormat('dd-MM-yyyy').format(DateTime.parse(createdDate))),
            Row(
              children: [
                Chip(
                  backgroundColor: Colors.blue,
                  label: Text(
                    status,
                    style: const TextStyle(color: Colors.white),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                  // backgroundColor: ,
                  side: BorderSide.none,
                ),
                const Spacer(),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.delete),
                    ),
                    IconButton(onPressed: () {}, icon: const Icon(Icons.edit)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
