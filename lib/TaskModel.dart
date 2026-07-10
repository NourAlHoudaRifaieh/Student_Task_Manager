class Task{
  final int id;
  final String title;
  final String date;
  bool isDone;

  Task({
    required this.id,
    required this.title,
    required this.date,
    required this.isDone,
  });

  factory Task.fromJason(Map<String, dynamic>json){
    return Task(
      id:json['id'],
      title: json['title'],
      date:json['date'],
      isDone: json['isDone'],
    );
  }
}