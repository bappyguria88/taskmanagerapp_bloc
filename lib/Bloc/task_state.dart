part of 'task_bloc.dart';

@immutable
sealed class TaskState {}

final class TaskInitial extends TaskState {

}
final class UserLoginState extends TaskState {
  bool isTrue;
  String message;
  UserLoginState(this.isTrue,this.message);
}
class LoddingState extends TaskState {}
class NewTaskState extends TaskState {
  List<TaskModel> newTaskList;

  NewTaskState(this.newTaskList);
}
class ProgressTaskState extends TaskState {
  List<TaskModel> progressTaskList;

  ProgressTaskState(this.progressTaskList);
}
class AddNewTaskState extends TaskState{
  bool isSuccess;
  AddNewTaskState(this.isSuccess);

}