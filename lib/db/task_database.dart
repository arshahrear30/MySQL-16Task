import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;

import '../models/task_model.dart'; // ami p name e dici

class  TaskDatabase {
  static Database ? _db;

  static Future <Database> getDB()async{
    if(_db != null) return _db!;//viz: basar tanki moddhe pani ses tahole database open korbo Database আগে থেকেই Open থাকলে নতুন করে Open করার দরকার নেই।

    _db = await openDatabase( //databse file open korchi
        p.join(await  getDatabasesPath(),'task.db'), // database er ekta dikhana nilam and task.db diya create korlam
      onCreate: (db,version){ //just vertion rokkhay ei line
          return db.execute( //main database maintain code sqlight
            'CREATE TABLE tasks(id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT , isDone INTEGER)'
          );

      },
      version: 2

    );

    return _db!;

  }


  static Future<void> insertTask(TaskModel taskModel) async {//database e  task_model.dart er TaskModel structure follow kore data dukabo
    final db = await getDB(); //getDB uporey thakley seita follow korbe na hoy niger moto create kore nibe await er maddhome

    await db.insert(
      'tasks', //uporer database maintain table e user er input deya toMap data insert hoibey ..
      taskModel.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<List<TaskModel>> getTask() async {
    final db = await getDB();
    final List<Map<String, dynamic>> maps =
    await db.query('tasks');

    return List.generate(
      maps.length,//maps.length → মোট কয়টি Row আছে। i → প্রতিটি Row-এর Index।
          (i) => TaskModel.fromMap(maps[i]), //database er length i dore lenth onushre data gulo fromMao kori jatey ui tey serial e sundor moto dekte pari
    );
  }

  static Future<void>deleteTask(int id) async {
    final db= await getDB();
    
    await db.delete('tasks',where: 'id=?', whereArgs: [id]);

  }

  static Future<void>updateTask(TaskModel task) async {
    final db= await getDB();

    await db.update('tasks', task.toMap(),where: 'id = ?',whereArgs: [task.id ]);

  }


}