import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do_app/provider.dart';
class Addtask extends StatelessWidget {
  const Addtask({super.key});
  
  @override
  Widget build(BuildContext context) {
    final tasks=Provider.of<TaskProvider>(context,listen: true);
    TextEditingController textEditingController1=TextEditingController();
  TextEditingController textEditingController2=TextEditingController();

  
    return Scaffold(
      appBar: AppBar(
       title: Center(
         child: Text('Add New Task',style: TextStyle(
          fontWeight: FontWeight.bold,
          decoration: TextDecoration.underline,
         )),
        
       ),
       backgroundColor: Theme.of(context).primaryColor,


      ),
      body: Column(
        children: [
           const SizedBox(height: 50),
          Text('Enter Task no',style: TextStyle(
            decoration: TextDecoration.underline,
          )),
          TextField(
            controller: textEditingController1,
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              )
            ),
            
          ),
          const SizedBox(height: 50),
          Text('Enter Your Task',style: TextStyle(
            decoration: TextDecoration.underline,
          )),
          TextField(
            controller: textEditingController2,
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            ),
            const SizedBox(height: 80),
            ElevatedButton(onPressed: (){
              tasks.addtask(textEditingController1.text.trim(), textEditingController2.text.trim());
            }, 
            child: Text('Add Task')),
        ],
      ),
    );
  }
}