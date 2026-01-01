import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'package:todo_sqflite/provider/provider_module.dart';

class ToDoApp extends StatefulWidget {
  const ToDoApp({Key? key}) : super(key: key);

  @override
  State<ToDoApp> createState() => _ToDoAppState();
}

class _ToDoAppState extends State<ToDoApp> {
  bool showPassword = true;
  final validationKey = GlobalKey<FormState>();
  TextEditingController userName = TextEditingController();
  TextEditingController password = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    // WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
    //   bool response = await context.read<TodoProvider>().storeData();
    //   if (response) {
    //     context.pushReplacement('/home');
    //   } else {
    //     ScaffoldMessenger.of(context)
    //         .showSnackBar(SnackBar(content: Text('Invalid Credentioal')));
    //   }
    // });
    Future.microtask(() async {
      bool response = await context.read<TodoProvider>().storeData();
      if (response && mounted) {
        context.pushReplacement('/home');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Invalid Credentioal'),
        ));
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login Page'),
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(right: 10.0, left: 10.0),
            child: Container(
              child: Form(
                key: validationKey,
                child: Column(
                  children: [
                    Center(
                      child: SizedBox(
                        height: 250,
                        width: double.infinity,
                        child: Image.network(
                            'https://img.freepik.com/free-vector/user-verification-unauthorized-access-prevention-private-account-authentication-cyber-security-people-entering-login-password-safety-measures_335657-3530.jpg?semt=ais_hybrid&w=740&q=80'),
                      ),
                    ),
                    SizedBox(
                      height: 15.0,
                    ),
                    Text(
                      'User Login',
                      style:
                          TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(
                      height: 15.0,
                    ),
                    buildTextFormField(
                      showText: false,
                      controler: userName,
                      lable: 'User name',
                      hint: 'Enter name',
                      icon: Icon(Icons.person),
                    ),
                    SizedBox(
                      height: 15.0,
                    ),
                    buildTextFormField(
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
                      height: 30.0,
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shadowColor: Colors.blue,
                        backgroundColor: Colors.lightBlueAccent,
                        minimumSize: Size(200, 50),
                      ),
                      onPressed: () async {
                        if (validationKey.currentState!.validate()) {}
                        bool isValid = await context
                            .read<TodoProvider>()
                            .getData(
                                uName: userName.text, uPassword: password.text);

                        if (isValid) {
                          context.go('/home');
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Invalid Credentioal')));
                        }
                        userName.clear();
                        password.clear();
                      },
                      child: Text(
                        'Login',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: Colors.white),
                      ),
                    ),
                    SizedBox(
                      height: 15.0,
                    ),
                    Row(
                      children: [
                        Text('New User ?'),
                        TextButton(
                          onPressed: () => context.push('/register'),
                          child: Text(
                            'Signin Now',
                            style: TextStyle(color: Colors.blueAccent),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  TextFormField buildTextFormField(
      {required String? lable,
      required String? hint,
      required Icon? icon,
      IconButton? suff_icon,
      required bool showText,
      required TextEditingController controler}) {
    return TextFormField(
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
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: Colors.lightBlue),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: Colors.lightBlue),
        ),
      ),
    );
  }
}
