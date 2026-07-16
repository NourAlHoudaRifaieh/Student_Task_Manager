import 'package:flutter/material.dart';
import "../ApiService.dart";
import 'custom_button.dart';

class task_list_screen extends StatefulWidget {
  task_list_screen({Key? key}) : super(key: key);

  @override
  _task_list_screenState createState() {
    return _task_list_screenState();
  }
}

class _task_list_screenState extends State<task_list_screen> {
  final ApiService _apiService = ApiService();

  bool isLoading = false;

  Future<void> _loadTasks() async {
    setState(() {
      isLoading = true;
    });
    try {
      await _apiService.getTasks();
      setState(() {
        isLoading = false;
      });
    }catch(e){
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    // _loadTasks();

  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final unCompletedTasks = ApiService.data.where((task) => !task.isDone).toList();

    return ListView.builder(
      itemCount: unCompletedTasks.length,
      itemBuilder: (context, index) {
        final task = unCompletedTasks[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 20.0),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          child: ListTile(
            leading: const Icon(Icons.assignment, color: Colors.grey),
            title: Text(
              task.title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4.0),
              child: Row(
                children: [
                  const Icon(Icons.calendar_today, size: 14, color: Colors.grey),
                  const SizedBox(width: 5.0),
                  Text(
                    task.date,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
            // trailing: ElevatedButton(
            //   style: ElevatedButton.styleFrom(
            //     backgroundColor: Colors.blueAccent,
            //     foregroundColor: Colors.white,
            //     shape: RoundedRectangleBorder(
            //       borderRadius: BorderRadius.circular(8.0),
            //     ),
            //   ),
            //   child: const Text('Done', style: TextStyle(fontSize: 12)),
            //   onPressed: () async {
            //     await _apiService.completeTask(task.id);
            //     _loadTasks();
            //   },
            // ),
            trailing: CustomButton(
              // style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
                // shape: RoundedRectangleBorder(
                //   borderRadius: BorderRadius.circular(8.0),
                // ),
              // ),
              title: 'Done',
              // child: const Text('Done', style: TextStyle(fontSize: 12)),
              onPressed: () async {
                await _apiService.completeTask(task.id);
                _loadTasks();
              },
            ),

          ),
        );
      },
    );
  }
}