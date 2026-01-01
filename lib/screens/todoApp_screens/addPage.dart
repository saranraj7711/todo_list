import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../db_helper.dart';
import 'homePage.dart';

class ToDoAdd extends StatefulWidget {
  final int? up_id;
  final String? up_header;
  final String? up_detail;
  final String? up_date;
  const ToDoAdd(
      {super.key, this.up_id, this.up_detail, this.up_header, this.up_date});

  @override
  State<ToDoAdd> createState() => _ToDoAddState();
}

class _ToDoAddState extends State<ToDoAdd> {
  DBHelper db = DBHelper();

  List<Map<String, dynamic>> dbValue = [];

  final validate = GlobalKey<FormState>();
  TextEditingController header = TextEditingController();
  TextEditingController detail = TextEditingController();
  TextEditingController dateController = TextEditingController();

  Future adduser() async {
    final int? addResponse = await db.insertTodo(
      {
        'heading': header.text,
        'details': detail.text,
        'date': dateController.text,
        'status': 'created' //to maintain the user as created & completed users
      },
    );
    if (addResponse != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Successfully Added !')));
    }
  }

  Future updateUser() async {
    final int? _update = await db.upDateUser(widget.up_id!, {
      'heading': header.text,
      'details': detail.text,
      'date': dateController.text,
    });
    if (_update != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Update Successfully !')));
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    if (widget.up_id != null) {
      // print(widget.up_header);
      header.text = widget.up_header!;
      detail.text = widget.up_detail ?? '';
      dateController.text = widget.up_date ?? '';
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 15.0, right: 15.0, top: 15.0),
            child: Form(
              key: validate,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Create Your To Do !!',
                    style:
                        TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    controller: header,
                    validator: (hvalue) {
                      if (hvalue!.isEmpty) {
                        return 'Please give header';
                      }
                    },
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.mode_edit_outline_outlined),
                      labelText: 'Add a task',
                      hintText: 'Give Header',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: BorderSide(color: Colors.blueAccent),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    controller: detail,
                    decoration: InputDecoration(hintText: 'Describe Your Plan'),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  TextFormField(
                    controller: dateController,
                    readOnly: true,
                    decoration: InputDecoration(
                      labelText: "Choose Date",
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0)),
                      suffixIcon: Icon(Icons.calendar_month),
                    ),
                    onTap: pickDate,
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                        minimumSize: Size(200, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        )),
                    onPressed: () async {
                      setState(() {
                        if (widget.up_id == null) {
                          if (validate.currentState!.validate()) {
                            adduser();
                          }
                        } else {
                          if (validate.currentState!.validate()) ;
                          updateUser();
                          context.pop(true);
                        }
                      });

                      header.clear();
                      detail.clear();
                      dateController.clear();
                    },
                    icon: Icon(Icons.done),
                    label: Text(widget.up_id == null ? 'Add' : 'Update'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future pickDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(), // default today's date
      firstDate: DateTime(2000), // minimum date
      lastDate: DateTime(2100), // maximum date
    );
    if (pickedDate != null) {
      String formattedDate = DateFormat('dd-MM-yyyy').format(pickedDate);
      setState(() {
        dateController.text = formattedDate;
      });
    }
  }
}
