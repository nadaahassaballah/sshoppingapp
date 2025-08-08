import 'package:flutter/material.dart';
import 'package:project/homepage.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool hiddenpasword = true;
  TextEditingController email = TextEditingController();
  TextEditingController pasword = TextEditingController();
  final _formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Log in", style: TextStyle(color: Colors.white)),
        iconTheme: IconThemeData(color: Colors.white),

        backgroundColor: const Color.fromARGB(255, 240, 173, 195),
      ),

      body: Form(
        key: _formkey,

        child: Column(
          children: [
            SizedBox(width: 20, height: 20),
            Text(
              "Welcome back",
              style: TextStyle(
                fontSize: 30,
                color: const Color.fromARGB(255, 77, 58, 3),
              ),
            ),
            Text(
              "sign in to see  whats new",
              style: TextStyle(
                fontSize: 15,
                color: const Color.fromARGB(255, 127, 97, 8),
              ),
            ),

            SizedBox(height: 100),
            Padding(
              padding: const EdgeInsets.all(8),
              child: TextFormField(
                controller: email,
                validator: (value) {
                  if (value != null && value.isEmpty) return 'email is empty';
                  if (!value!.contains('@')) return 'Email must include @';
                },
                decoration: InputDecoration(labelText: "Email"),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: pasword,
                obscureText: hiddenpasword,
                validator: (value) {
                  if (value != null && value.length < 6) {
                    return "password must be greater than 6";
                  }
                },
                decoration: InputDecoration(
                  labelText: "passsword",
                  suffixIcon: IconButton(
                    onPressed: togglepassword,
                    icon: Icon(
                      hiddenpasword ? Icons.visibility : Icons.visibility_off,
                    ),
                  ),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (_formkey.currentState!.validate()) {
                  Navigator.of(context).pushReplacement(
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) =>
                          const Homepage(),
                      transitionsBuilder:
                          (context, animation, secondaryAnimation, child) {
                            return FadeTransition(
                              opacity: animation,
                              child: child,
                            );
                          },
                      transitionDuration: Duration(milliseconds: 900),
                    ),
                  );
                  MyDialog();
                } else {
                  SnackBar snackBar = SnackBar(
                    content: Text("enter a valid data "),
                    duration: Duration(seconds: 2),
                    action: SnackBarAction(label: 'ok', onPressed: () {}),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                }
              },
              child: Text("Log in"),
            ),
          ],
        ),
      ),
    );
  }

  togglepassword() {
    hiddenpasword = !hiddenpasword;
    setState(() {});
  }

  Future<void> MyDialog() async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Hello'),
          content: Text('Account sign-in successfully'),

          actions: <Widget>[
            TextButton(
              child: const Text('close'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
