import 'package:flutter/material.dart';
class TaskProvider extends ChangeNotifier{
  // ye alag hai
 late List<Map<String,dynamic>>tasks=[];

// ye alag fuction hai
 void addtask(String taskNo,String task){
    tasks.add({
        'taskNo':taskNo,
        'task':task,
    });
    notifyListeners();
 }
}