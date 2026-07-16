import 'package:flutter/material.dart';
// import 'package:student_task_manager/HomePage.dart';
import "ApiService.dart";
import 'HomePage.dart';
import "widgets/custom_text_field.dart";
import 'package:intl/intl.dart';

class AddTask extends StatefulWidget {
  AddTask({Key? key}) : super(key: key);

  @override
  _AddTaskState createState() {
    return _AddTaskState();
  }
}


class _AddTaskState extends State<AddTask> {

  final _formKey = GlobalKey <FormState>();
  final _titleController = TextEditingController();
  final _dateController = TextEditingController();
  final ApiService _apiService = ApiService();

  Future <void>selectDate() async{
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2027),
    );
    if (pickedDate != null){
      String formattedDate = DateFormat("yyyy-MM-dd").format(pickedDate);
      setState((){
        _dateController.text = formattedDate.toString();
      });
    }
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add task"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height:10),
              CustomTextField(
                controller: _titleController,
                labelText: "Task Title",
                hintText: "Enter task title",
                validator: (value) => value!.isEmpty ? "Cannot be empty" : null,
              ),
              const SizedBox(height: 10),
              CustomTextField(
                controller: _dateController,
                labelText: "Task Date",
                hintText: "Enter task date (eg: 2024-05-15)",
                onTap: selectDate,
                readOnly: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Cannot be empty";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30.0),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                    elevation: 1,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  icon: const Icon(Icons.save, size: 16),
                  label: const Text("Save",
                    style: TextStyle(
                      fontSize:16,
                      fontWeight: FontWeight.bold,
                      letterSpacing:1.2
                    ),
                  ),
                  onPressed: () async {
                    if(_formKey.currentState!.validate()){
                      bool success = await _apiService.saveTask(
                        _titleController.text,
                        _dateController.text,
                      );
                      // Map<String, dynamic> newTaskData ={
                      //   'title': _titleController.text,
                      //   'date': selectDate,
                      // };
                      if(success){
                        // Navigator.pop(context,newTaskData);
                        Navigator.pop(context);
                      }
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}