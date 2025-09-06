import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:taskmanagerapp/Bloc/task_bloc.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  @override
  void initState() {
    super.initState();
    context.read<TaskBloc>().add(GetProgressTask());
  }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TaskBloc,TaskState>(builder: (context,state){
      if(state is LoddingState){
        return Center(child: CircularProgressIndicator(),);
      }
      if(state is ProgressTaskState){
        return ListView.builder(
            itemCount: state.progressTaskList.length,
            itemBuilder: (context,index){
              return ListTile(
                title: Text(state.progressTaskList[index].title ?? ''),
                subtitle: Column(
                  children: [
                    Text(state.progressTaskList[index].description ?? ''),
                    Text(state.progressTaskList[index].status ?? ''),
                    Text(DateFormat('dd-MM-yyyy').format(DateTime.parse(state.progressTaskList[index].createdDate ?? ''))),
                  ]
                ),
              );
            });
      }
      return Center(child: Text('Progress Task Error'),);
    }, listener: (context,state){});
  }
}
