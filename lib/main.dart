import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter First App',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        primarySwatch: Colors.deepOrange,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: MyHomePage(),
    );
  }
}

/*class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue, title: Text("Hellow World")),
      body: Column(children: <Widget>[TextWidget(), InputField()]),
    );
  }
}*/
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String text = "";
  void changetext(String text) {
    setState(() {
      this.text = text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue, title: Text("Hellow World")),
      body: Column(children: <Widget>[InputField(callback: changetext),InputField(callback: changetext),InputField(callback: changetext),Text(text)]),
    );
  }
}

class TextWidget extends StatelessWidget {
  const TextWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return Text("Hello World in body");
  }
}

/*class InputField extends StatefulWidget {
  const InputField({super.key});

  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {
  final controller = TextEditingController();
  String text = "";

  @override
  void dispose(){
    super.dispose();
    controller.dispose();
  }
  void changetext(String text){
    if(text == "Hello World"){
      controller.clear();
      text="";
    }
    setState(() {
      this.text=text;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        TextField(
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.message),
            labelText: "Type a message!",
            iconColor: Colors.blue,
          ),
          controller: controller,
          onChanged: (text) => changetext(text),
        ),
        Text(controller.text),
      ],
    );
  }
}*/
class InputField extends StatefulWidget {
  final Function(String) callback;
  const InputField({super.key, required this.callback});
  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {
  final controller = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    controller.dispose();
  }

  void click() {
    widget.callback(controller.text);
    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.message),
        suffixIcon: IconButton(
          onPressed:click,
          icon: Icon(Icons.send),
          splashColor: Colors.amber,
          tooltip: "Post Message",
        ),
        labelText: "Type a message!",
        iconColor: Colors.blue,
      ),
      controller: controller,
    );
  }
}
