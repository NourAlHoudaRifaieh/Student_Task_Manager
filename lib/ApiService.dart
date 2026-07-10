import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'TaskModel.dart';

class ApiService {
  static List <Task> data = [];

   Future <List<dynamic>> getTasks() async {
    final url = Uri.parse("http://example.com/api/GetTasks");
    try{
      final response = await http.get(url);
      if(response.statusCode == 200){
        final Map <String, dynamic> decoded = jsonDecode(response.body);
        final List <dynamic> tasksJson = decoded['tasks'];
        data = tasksJson.map((json) => Task.fromJason(json)).toList();
        return data;
      }
    }catch (e){
      if (data.isEmpty){
        data = [
          Task(
            id:1,
            title: "Study Flutter",
            date: "2026-6-2",
            isDone: false,
          ),
          Task(
            id:4,
            title: "Visit Doctor",
            date: "2026-6-5",
            isDone: false,
          ),
          Task(
            id:2,
            title: "Create Simple Example",
            date: "2026-6-25",
            isDone: false,
          ),
          Task(
            id:3,
            title: "Finsh Assignment",
            date: "2026-7-10",
            isDone: false,
          ),
        ];
      }
    }
    return [];
   }

   Future <bool> completeTask (int taskId) async {
     for  (var task in data ){
       if (task.id == taskId){
         task.isDone = true;
       }
     }
     try{
       final response = await http.post(
           Uri.parse("http://example.com/api/CompleteTask"),
           headers: {
             "content-type": "application/json"
           },
           body: jsonEncode({
             "taskId": taskId
           })
       );
       return response.statusCode == 200;
     }
      catch(e){
       return true;
      }
   }

   Future <bool> saveTask(String title, String date) async {
     final newTask = Task(
       id: DateTime.now().microsecondsSinceEpoch,
       title: title,
       date: date,
       isDone: false,
     );
     data.add(newTask);
     try{
       final response = await http.post(
         Uri.parse("http://example.com/api/SaveTask"),
         headers: {
           "content-type": "application/json"
         },
         body: jsonEncode({
           "title": title,
           "date": date,
           "isDone": false,
         }),
       );
       return response.statusCode == 200;
     }catch(e){
       return true;
     }
   }
}