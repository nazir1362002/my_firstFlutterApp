import 'package:flutter/material.dart';
import 'package:flutter_application_1/myhomepage.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue, title: Text("Hellow World")),
      body: Body(),
    );
  }
}

class Body extends StatefulWidget {
  const Body({super.key});

  @override
  State<Body> createState() => _BodyState();
}

class _BodyState extends State<Body> {
  late String name;
//late String password;
  TextEditingController controller = TextEditingController();
  void click() {
    name = controller.text;
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MyHomePage(name))
    );
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Padding(
        padding: EdgeInsets.all(10),
        child: TextField(
          controller: controller,
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.person),
            labelText: "Type Your Name",
            border: OutlineInputBorder(
              borderSide: BorderSide(width: 5, color: Colors.black),
            ),
            suffixIcon: IconButton(
              onPressed: click,
              icon: Icon(Icons.done),
              splashColor: Colors.amber,
              tooltip: "Submit",
            ),
          ),
        ),
      ),
    );
  }
}
