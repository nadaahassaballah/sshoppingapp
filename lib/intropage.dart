import 'package:flutter/material.dart';
import 'package:project/login/sing%20in/login.dart';
import 'package:project/login/sing%20in/signu.dart';

class Intropage extends StatefulWidget {
  const Intropage({super.key});

  @override
  State<Intropage> createState() => _IntropageState();
}

class _IntropageState extends State<Intropage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "let's shopping together ",
              style: TextStyle(
                fontSize: 30,
                color: const Color.fromARGB(255, 160, 116, 13),
                fontWeight: FontWeight.bold,
                fontFamily: "Nunito",
              ),
            ),
            Text(
              "Your Premium Shopping Experience",
              style: TextStyle(
                fontSize: 15,
                color: const Color.fromARGB(255, 131, 95, 11),
                fontFamily: "Nunito",
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {},

                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(10),
                        child: Image.asset(
                          'assets/images/A.jpeg',
                          width: 200,
                          height: 200,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    InkWell(
                      onTap: () {},
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(10),
                        child: Image.network(
                          'https://thf.bing.com/th/id/OIP.u0Pp6Pl9zeQmMFKOigo2pgHaFN?o=7&cb=thfc1rm=3&rs=1&pid=ImgDetMain&o=7&rm=3',
                          width: 200,
                          height: 200,

                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 50),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () {},
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (contex) => const Login()),
                        );
                      },
                      child: Text("sign in"),
                    ),
                  ),
                  SizedBox(width: 20),
                  InkWell(
                    onTap: () {},
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (contex) => const signup(),
                          ),
                        );
                      },
                      child: Text("sign up"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
