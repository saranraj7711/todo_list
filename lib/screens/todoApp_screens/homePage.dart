import 'package:expansion_tile_card/expansion_tile_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../db_helper.dart';
import 'addPage.dart';

class ToDoHome extends StatefulWidget {
  const ToDoHome({
    super.key,
  });

  @override
  State<ToDoHome> createState() => _ToDoHomeState();
}

class _ToDoHomeState extends State<ToDoHome> {
  DBHelper db = DBHelper();

  List<Map<String, dynamic>> dbValue = [];

  Future loadData() async {
    final loaddata = await db.getTodos('created');
    setState(() {
      dbValue = loaddata;
      //   reciveDate = widget.date ?? 'No date';
    });
  }

  Future completeUser(int d_id) async {
    int deletId = await db.todoComplete(d_id);
    if (deletId != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Move to completed !')));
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
            padding: const EdgeInsets.all(8.0),
            child: ExpansionTileCard(
              elevation: 4.0,
              baseColor: Colors.white,
              // expandedColor: Colors.blue.shade50,
              expandedTextColor: Colors.black,
              initialElevation: 2.0,
              leading: CircleAvatar(
                child: Text(
                  (index + 1).toString(),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 23,
                  ),
                ),
              ),
              title: Text(
                dbValue[index]['heading'],
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    children: [
                      Divider(
                        thickness: 2.0,
                        height: 1.0,
                        color: Colors.black12,
                      ),
                      Row(
                        children: [
                          Text('Details : '),
                          Text(dbValue[index]['details']),
                        ],
                      ),
                      Row(
                        children: [
                          Text('Created Date : '),
                          // Text('${widget.date ?? 'No Date'}'),
                          Text(dbValue[index]['date'] ?? ''),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          buildTextButton(
                            text: 'Update',
                            textstyle: TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.bold),
                            color: Colors.blue.withOpacity(0.1),
                            onpress: () async {
                              final _update = await context.push(
                                '/add',
                                extra: {
                                  'id': dbValue[index]['id'],
                                  'header': dbValue[index]['heading'],
                                  'detail': dbValue[index]['details'],
                                  'date': dbValue[index]['date']
                                },
                              );
                              if (_update == true) {
                                loadData();
                              }
                            },
                          ),
                          SizedBox(
                            width: 15.0,
                          ),
                          buildTextButton(
                            text: 'Complete',
                            textstyle: TextStyle(
                                color: Colors.red, fontWeight: FontWeight.bold),
                            color: Colors.redAccent.withOpacity(0.1),
                            onpress: () {
                              setState(() {
                                completeUser(dbValue[index]['id']);
                                loadData();
                              });
                            },
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          );
        });
  }
// update and complete button
  TextButton buildTextButton(
      {String? text,
      Color? color,
      TextStyle? textstyle,
      void Function()? onpress}) {
    return TextButton(
        style: TextButton.styleFrom(
            minimumSize: Size(50, 20), backgroundColor: color),
        onPressed: onpress,
        child: Text(
          text ?? '',
          style: textstyle,
        ));
  }
}
