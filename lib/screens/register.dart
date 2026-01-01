import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_sqflite/provider/provider_module.dart';

import 'db_helper.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({Key? key}) : super(key: key);

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  bool showPassword = true;
  final validationKey = GlobalKey<FormState>();
  TextEditingController userName = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController password = TextEditingController();

  // Future<void> addUser() async {
  //   final username = userName.text;
  //   final useremail = email.text;
  //   final userphone = int.tryParse(phone.text) ?? 0;
  //   final userpassword = password.text;
  //   print('📥 Adding user: $username ');
  //   final int saveResponse =
  //       await dbHelper.insertUser(username, useremail, userphone, userpassword);
  //   print('📥 Adding user: $username ');
  //   if (saveResponse != null) {
  //     ScaffoldMessenger.of(context)
  //         .showSnackBar(SnackBar(content: Text('Registed Successfuly')));
  //   }
  //
  //   userName.clear();
  //   email.clear();
  //   phone.clear();
  //   password.clear();
  //
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Register Page'),
        ),
        body: SingleChildScrollView(
          child: Container(
            child: Form(
              key: validationKey,
              child: Padding(
                padding: const EdgeInsets.only(left: 10.0, right: 10.0),
                child: Column(
                  children: [
                    Center(
                      child: SizedBox(
                        height: 150,
                        width: double.infinity,
                        child: Image.network(
                            'https://img.freepik.com/free-vector/sign-page-abstract-concept-illustration_335657-3875.jpg'),
                      ),
                    ),
                    Text(
                      'Register Page',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    SizedBox(
                      height: 20.0,
                    ),
                    buildTextFormField(
                      keybordtype: TextInputType.text,
                      showText: false,
                      controler: userName,
                      lable: 'User name',
                      hint: 'Enter name',
                      icon: Icon(Icons.person),
                    ),
                    SizedBox(
                      height: 20.0,
                    ),
                    buildTextFormField(
                      keybordtype: TextInputType.emailAddress,
                      showText: false,
                      controler: email,
                      lable: 'E_Mail',
                      hint: 'Enter email',
                      icon: Icon(Icons.email),
                    ),
                    SizedBox(
                      height: 20.0,
                    ),
                    buildTextFormField(
                      keybordtype: TextInputType.phone,
                      showText: false,
                      controler: phone,
                      lable: 'Mobile Number',
                      hint: 'Enter phonenumber',
                      icon: Icon(Icons.phone),
                    ),
                    SizedBox(
                      height: 20.0,
                    ),
                    buildTextFormField(
                      keybordtype: TextInputType.text,
                      showText: showPassword,
                      controler: password,
                      lable: 'User Password',
                      hint: 'Enter Password',
                      icon: Icon(Icons.password),
                      suff_icon: IconButton(
                        onPressed: () {
                          setState(() {
                            showPassword = !showPassword;
                          });
                        },
                        icon: showPassword
                            ? Icon(Icons.visibility_off)
                            : Icon(Icons.visibility),
                      ),
                    ),
                    SizedBox(
                      height: 20.0,
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shadowColor: Colors.blue,
                        backgroundColor: Colors.lightBlueAccent,
                        minimumSize: Size(200, 50),
                      ),
                      onPressed: () async {
                        if (validationKey.currentState!.validate()) {
                          print('Entering ');
                          int response =
                              await context.read<TodoProvider>().addUser(
                                    uname: userName.text,
                                    uemail: email.text,
                                    uphone: phone.text,
                                    upassword: password.text,
                                  );
                          print('finished function');
                          if (response != null) {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                content: Text('Registed Successfuly')));
                          }
                          userName.clear();
                          email.clear();
                          phone.clear();
                          password.clear();
                        }
                        ;
                      },
                      child: Text(
                        'Register',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: Colors.white),
                      ),
                    ),
                    SizedBox(
                      height: 15.0,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}

TextFormField buildTextFormField(
    {required String? lable,
    required String? hint,
    required Icon? icon,
    IconButton? suff_icon,
    required bool showText,
    required TextEditingController controler,
    required TextInputType keybordtype}) {
  return TextFormField(
    keyboardType: keybordtype,
    controller: controler,
    validator: (value) {
      if (value!.isEmpty && value != null) {
        return 'Please Enter data !!';
      }
      ;
    },
    obscureText: showText,
    decoration: InputDecoration(
      label: Text(lable ?? ''),
      hintText: hint,
      prefixIcon: icon,
      suffixIcon: suff_icon,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.0),
        borderSide: BorderSide(color: Colors.lightBlue),
      ),
    ),
  );
}
