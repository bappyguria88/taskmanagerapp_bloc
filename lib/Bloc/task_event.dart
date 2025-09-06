part of 'task_bloc.dart';

@immutable
sealed class TaskEvent {}

class UserLogin extends TaskEvent {
  final String email;
  final String password;

  UserLogin(this.email, this.password);

}
class GetNewTask extends TaskEvent {

}
class GetProgressTask extends TaskEvent {}
class AddNewTask extends TaskEvent{
  String title;
  String description;
  String status;
  AddNewTask(this.title,this.description,this.status);

}