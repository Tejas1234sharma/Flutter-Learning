
class Task{
  final String title;
  final int? id;
  final bool isDone;
  final String date;
  Task({required this.title, this.id, this.isDone = false, required this.date});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'isDone': isDone ? 1 : 0,
      'date': date,
    };

  }
    factory Task.fromMap(Map<String, dynamic> map) {
      return Task(
        id: map['id'] ,
        title: map['title'],
        isDone: map['isDone'] == 1,
        date: map['date'] ,
      );
    }
  
}