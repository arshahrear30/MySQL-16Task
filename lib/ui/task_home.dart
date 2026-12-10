import 'package:class3/db/task_database.dart';
import 'package:class3/models/task_model.dart';
import 'package:flutter/material.dart';

class TaskHome extends StatefulWidget {
  const TaskHome({super.key});

  @override
  State<TaskHome> createState() => _TaskHomeState();
}

class _TaskHomeState extends State<TaskHome> {
  List<TaskModel> tasks = [];
  TextEditingController taskController = TextEditingController();

  @override
  void initState() {
    super.initState();
    refreshTask();
  }

  Future<void> refreshTask() async{
    tasks=await TaskDatabase.getTask();
    setState(() {

    });

  }

  Future<void> addTask() async{
    await TaskDatabase.insertTask(TaskModel(title: taskController.text, isDone: false));
    await refreshTask();
    taskController.clear();
  }

  Future<void> deleteTask(int id) async{
    await TaskDatabase.deleteTask(id);
    await refreshTask();
    taskController.clear();
  }

  Future<void> toggleTaskStatus(TaskModel task) async {
    await TaskDatabase.updateTask(
      TaskModel(title: task.title, isDone: !task.isDone, id: task.id),
    );
    await refreshTask();
  }

  Future<void> updateTaskTitle(TaskModel task, String newTitle) async {
    await TaskDatabase.updateTask(
      TaskModel(title: newTitle, isDone: task.isDone, id: task.id),
    );
    await refreshTask();
  }


  Future<void> editTask(TaskModel task, String newTitle) async{
    await TaskDatabase.updateTask(TaskModel(title: newTitle, isDone: task.isDone,id: task.id ),

    );
    await refreshTask();
  }



  void showEditDialog(TaskModel task) {
    TextEditingController editController =
        TextEditingController(text: task.title);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Edit Task'),
          content: TextField(
            controller: editController,
            decoration: InputDecoration(
              hintText: 'Enter task title',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (editController.text.trim().isNotEmpty) {
                  await updateTaskTitle(task, editController.text.trim());
                  if (context.mounted) {
                    Navigator.pop(context);
                  }
                }
              },
              child: Text('Update'),
            ),
          ],
        );
      },
    );
  }







  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text('Text with DB'),
        backgroundColor: Colors.orange,
      ),


      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [

                 Expanded(
                   child: TextFormField(

                     controller: taskController,

                     decoration: InputDecoration(

                       hintText: 'Enter text',
                       border: OutlineInputBorder(),

                     ),

                   ),
                 ),
                IconButton(onPressed: addTask , icon: Icon(Icons.add))
              ],
            ),
          ),


          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context,index){

                final task = tasks[index];//banailam data catch korar jonno

                return Card(//ata dewar karon e ui ta aro joss hoichey .. surute only ListTile diya korchi
                  child: ListTile(
                    leading: Checkbox(value: task.isDone, onChanged: (_)=>toggleTaskStatus(task)),
                    title: Text(task.title,style: TextStyle(

                      color: task.isDone ? Colors.grey : Colors.black,
                      decoration: task.isDone ? TextDecoration.lineThrough : null

                    ),),//data catch korbo
                    trailing:Row(
                      mainAxisSize: MainAxisSize.min,//ai line e code e khub guruttopurno 
                  
                      children: [
                        IconButton(
                            onPressed: () => showEditDialog(task),
                            icon: Icon(Icons.edit, color: Colors.orange)),
                        IconButton(onPressed: (){

                          deleteTask(task.id!);

                        }, icon:Icon(Icons.delete,color: Colors.red) )
                  
                      ],
                    ),
                  ),
                );
              },

            ),
          ),

        ],
      ),



    );
  }
}
