import 'package:flutter/material.dart';
import 'package:flutter_application_1/main.dart';

class MyHomePage extends StatefulWidget {
  final String name;
  const MyHomePage(this.name, {super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Post> posts = [];

  void newPost(String text) {
    setState(() {
      posts.add(Post(text, widget.name));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue, title: Text("Hellow World")),
      body: Column(
        children: <Widget>[
          Expanded(child: Postlist(posts)),
          InputField(callback: newPost),
        ],
      ),
    );
  }
}
