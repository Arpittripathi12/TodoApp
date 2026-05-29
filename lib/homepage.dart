import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do_app/addtask.dart';
import 'package:to_do_app/provider.dart';


class Homepage extends StatelessWidget {
   const  Homepage({super.key});
 
  @override
  Widget build(BuildContext context) {
    final ram=Provider.of<TaskProvider>(context).tasks;
    return Scaffold(
      floatingActionButton: Tooltip(
        message: 'Click here to add a new Task',
        child: FloatingActionButton(
          onPressed: (){

            Navigator.push(context, MaterialPageRoute(builder:(context)=>Addtask()));
          },
          child: Icon(Icons.add),
          ),
      ),
      appBar: AppBar(
       title: Center(
         child: Text('TO DO APP',style: TextStyle(
          fontWeight: FontWeight.bold,
          
         )),
        
       ),
       backgroundColor: Theme.of(context).primaryColor,

      ),
     body: ListView.builder(
      itemCount: ram.length,
      itemBuilder: (context,index){
        final task=ram[index];
        return ListTile(
          title: Text(task['taskNo']),
subtitle: Text(task['task']),
        );
      }),
    );
  }
}