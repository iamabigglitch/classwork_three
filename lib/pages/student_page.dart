import 'package:classwork_three/models/student_model.dart';
import 'package:classwork_three/widgets/studentlist_widget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class ListViewPage extends StatefulWidget {
  const new({super.key});

  @override
  State<ListViewPage> createState() =>ListViewState();
}

class ListViewState extends State<ListViewPage> {
  final gap = const SizedBox(height: 8);
  final items = [
    const DropdownMenuItem(value: 'kathmandu',child: Text("Kathmandu")),
        const DropdownMenuItem(value: 'pokhara',child: Text("Pokhara")),
            const DropdownMenuItem(value:"chitwan",child: Text("Chitwan")),
  ];
  List<Student> lstStudents = [];
  String? selectedCity;
  //controllers
  final _fnameController = TextEditingController();
  final _lnameController = TextEditingController();
  void deleteStudent(Student student) {
    setState(() {
      lstStudents.remove(student);
    });
  }

  final _gap = SizedBox(height: 8);
  @override
  // void initState(){
  //   super.initState();
  // }

  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(children: [
        Text(
          "Student Details",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        TextFormField(
          controller: _fnameController,
          decoration : const InputDecoration(
            labelText: "Enter Fname",
            border: OutlineInputBorder(),
          )
        ),
         _gap,
         TextFormField(
          controller: _lnameController,
           decoration : const InputDecoration(
            labelText: "Enter Lname",
            border: OutlineInputBorder(),
          )
         ),
         _gap,
         DropdownButtonFormField(items: items, onChanged : (value) {
          setState(() {
            selectedCity = value;
          });
         },
         decoration: const InputDecoration(

          labelText :  "Select City",
          border : OutlineInputBorder(),
         ),),
         gap,
         SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: (){
              Student student = Student(fname: _fnameController.text.trim(), lname: _lnameController.text.trim(), city: selectedCity!);
              setState(() {
                lstStudents.add(student);
              });
            },
            child: const Text("Add Student"),
          )
         ),
          gap,
         SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: (){
              Navigator.pushNamed(context, '/output',arguments : lstStudents);
            },
            child: const Text("View Student"),
          )
         ),
         gap,
         //displah student details in listview
         lstStudents.isEmpty ? const Text("NO DATA") :
          StudentListWidget(lstStudents: lstStudents,
            onDelete: deleteStudent,)


      ],)
    );
  }
  @override
void dispose(){
  _fnameController.dispose();
  _lnameController.dispose();
  super.dispose();
}
}