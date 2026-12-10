
class TaskModel { //ata hoilo database er structure/object //data gulo type set korchi and required set kore dici
  final int? id;
  final String title;
  final bool isDone;

  TaskModel({
    this.id,
    required this.title,
    required this.isDone,
  });



  // amr input deya object gulakey id dorey dorey uporer structure banaibey and database e save korbey
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'isDone': isDone ? 1 : 0,
    };
  }


  // database er data Ui tey show korar jonno .. database theke convert korbo
  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      id: map['id'],
      title: map['title'],
      isDone: map['isDone'] == 1,
    );
  }
}
