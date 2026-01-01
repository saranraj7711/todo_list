import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../screens/db_helper.dart';

class TodoProvider extends ChangeNotifier {
  //Login Page
  final DBHelper db = DBHelper();
  String storeName = '';
  String storePass = '';

  // store the login data
  Future<bool> getData({String? uName, String? uPassword}) async {
    print(uName);
    print(uPassword);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_Name', uName!);
    await prefs.setString('user_Password', uPassword!);

    bool getDatavalid = await storeData();
    notifyListeners();
    return getDatavalid;
    print('enter getdata');
  }

  // validate checking
  Future<bool> storeData() async {
    print('enter storedata');
    final prefs = await SharedPreferences.getInstance();

    storeName = prefs.getString('user_Name') ?? 'No Name';
    storePass = prefs.getString('user_Password') ?? 'No Password';
    print('check name:$storeName');
    print('check pass:$storePass');
    bool response = await db.checkLogin(storeName, storePass);
    print('response $response');
    notifyListeners();
    return response;
  }

  //================================================================
// Register page
  Future<int> addUser(
      {String? uname,
      String? uemail,
      String? uphone,
      String? upassword}) async {
    final username = uname;
    final useremail = uemail;
    final userphone = int.tryParse(uphone!);
    final userpassword = upassword;
    print('📥 Adding user: $username ');
    final int saveResponse =
        await db.insertUser(username!, useremail!, userphone!, userpassword!);
    print('📥 Adding user: $username ');
    notifyListeners();
    return saveResponse;
  }
}
