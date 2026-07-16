import 'package:flutter/material.dart';
import 'package:student_task_manager/widgets/task_list_screen.dart';
import 'AddTask.dart';
import 'ApiService.dart';

class HomePage extends StatefulWidget {
  HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() {
    return _HomePageState();
  }
}

class _HomePageState extends State<HomePage> {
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
    _loadTasks();
  }


  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasks', style: TextStyle(fontWeight: FontWeight.bold)),
        leading: const Icon(Icons.menu),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: ()  {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AddTask()),
              ).then((_){ _loadTasks();});
            },
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(15.0),
            child: Text(
              "My Tasks",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: task_list_screen(),
            // child: isLoading
            //   ? const CircularProgressIndicator()
            //   : Column(
            //     children: [
            //       task_list_screen(),
            //     ],
            //   )
          ),
        ],
      ),
    );
  }
}