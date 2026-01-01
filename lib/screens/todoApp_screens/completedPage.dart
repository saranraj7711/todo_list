import 'package:expansion_tile_card/expansion_tile_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../db_helper.dart';

class ToDoComplete extends StatefulWidget {
  const ToDoComplete({super.key});

  @override
  State<ToDoComplete> createState() => _ToDoCompleteState();
}

class _ToDoCompleteState extends State<ToDoComplete> {
  DBHelper db = DBHelper();
  List<Map<String, dynamic>> dbValue = [];

  Future loadData() async {
    final response = await db.getTodos('completed');
    setState(() {
      dbValue = response;
    });
  }

  Future deleteUser(int id) async {
    final deleteId = db.deletUser(id);
    if (deleteId != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Deleted successfully !')));
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    loadData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: dbValue.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 10.0, left: 10.0,top: 10.0,bottom: 8.0),
            child: Column(
              children: [
                Card(
                  elevation: 4.0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.blue,
                      child: CircleAvatar(
                        radius: 23,
                        child: Text(
                          (index + 1).toString(),
                          style: TextStyle(color: Colors.black),
                        ),
                        backgroundColor: Colors.white,
                      ),
                    ),
                    title: Text(
                      dbValue[index]['heading'],
                      textScaleFactor: 1.5,
                    ),
                    subtitle: Text(dbValue[index]['details']),
                    trailing: IconButton(
                        onPressed: () {
                          setState(() {
                            deleteUser(dbValue[index]['id']);
                            loadData();
                          });
                        },
                        icon: Icon(
                          Icons.delete_forever,
                          color: Colors.red,
                        )),
                  ),
                ),
              ],
            ),
          );
        });
  }
}
