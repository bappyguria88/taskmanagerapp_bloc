import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:hive/hive.dart';
import 'package:meta/meta.dart';
import 'package:http/http.dart' as http;
import 'package:taskmanagerapp/ui/model/task_model.dart';
part 'task_event.dart';
part 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc() : super(TaskInitial()) {
    var loginBox = Hive.box('loginData');
    on<UserLogin>((event, emit) async {
      emit(LoddingState());
      try{

        final email = event.email;
        final password = event.password;
        Map<String,dynamic> reqestBody = {
          "email":email,
          "password":password
        };
        final response = await http.post(Uri.parse('http://35.73.30.144:2005/api/v1/login'),headers: {'Content-Type':'application/json'},body: jsonEncode(reqestBody));
        if(response.statusCode ==  200){
          final decodeData = jsonDecode(response.body);
          loginBox.put('token', decodeData['token']);
          emit(UserLoginState(true,decodeData['status']));

        }else{
          final decodeData = jsonDecode(response.body);
          emit(UserLoginState(false,decodeData['data']));
        }
      }catch(e){
        print(e.toString());
      }
    });
    on<GetNewTask>((event, emit) async {
      emit(LoddingState());
      try {
        final response = await http.get(
          Uri.parse('http://35.73.30.144:2005/api/v1/listTaskByStatus/New'),
          headers: {
            'Content-Type': 'application/json',
            'token': '${loginBox.get('token')}',
          },
        );

        if (response.statusCode == 200) {
          final decodeData = jsonDecode(response.body);
          print("API Response: $decodeData");
          List<dynamic> taskList = decodeData['data'] ?? [];

          List<TaskModel> newTaskList = taskList
              .map((task) => TaskModel.fromJson(task as Map<String, dynamic>))
              .toList();

          emit(NewTaskState(newTaskList));
          print("Parsed tasks: $newTaskList");
        } else {
          print("Error: ${response.body}");
          emit(NewTaskState([]));
        }
      } catch (e) {
        print("Exception: ${e.toString()}");
        emit(NewTaskState([]));
      }
    });

    on<GetProgressTask>((event, emit)async{
      emit(LoddingState());
      try{
        final response = await http.get(Uri.parse('http://35.73.30.144:2005/api/v1/listTaskByStatus/Progress'),headers: {
          'Content-Type': 'application/json',
          'token': '${loginBox.get('token')}',
        },);
        if(response.statusCode == 200){
          final decodData = jsonDecode(response.body);
          List<dynamic> list = decodData['data'];
          List<TaskModel> progressTaskList = list.map((task)=> TaskModel.fromJson(task)).toList();
          emit(ProgressTaskState(progressTaskList));
          print(progressTaskList);
        }else{
          emit(ProgressTaskState([]));
        }
      }catch(e){
        print("Exception: ${e.toString()}");
        emit(ProgressTaskState([]));
      }
    });

    on<AddNewTask>((event, emit)async{
      emit(LoddingState());
      try{
        final response = await http.post(Uri.parse('http://35.73.30.144:2005/api/v1/createTask'),headers: {
          'Content-Type': 'application/json',
          'token': '${loginBox.get('token')}',
        },body: jsonEncode({
          "title": event.title,
          "description": event.description,
          "status": event.status,
        }),);
        if(response.statusCode == 200){
         add(GetNewTask());
         emit(AddNewTaskState(true));
        }else{

        }
      }catch(e){
        print("Exception: ${e.toString()}");
      }
    });
}}
