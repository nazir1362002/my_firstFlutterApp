import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Post {
  String body;
  String author;
  int likes = 0;
  bool userLiked = false;
  Post(this.body, this.author);

  void likedPost() {
    userLiked = !userLiked;
    if (userLiked) {
      likes += 1;
    } else {
      likes -= 1;
    }
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter First App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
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
  List<Post> posts = [];

  void newPost(String text) {
    setState(() {
      posts.add(Post(text, 'Nazir'));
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
    FocusScope.of(context).unfocus();
    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.message),
        suffixIcon: IconButton(
          onPressed: click,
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

class Postlist extends StatefulWidget {
  //const Postlist({super.key});
  final List<Post> listItem;
  const Postlist(this.listItem, {super.key});

  @override
  State<Postlist> createState() => _PostlistState();
}

class _PostlistState extends State<Postlist> {
  void like(Function callback) {
    setState(() {
      callback();
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: widget.listItem.length,
      itemBuilder: (context, index) {
        var post = widget.listItem[index];
        return Card(
          child: Row(
            children: <Widget>[
              Expanded(
                child: ListTile(
                  title: Text(post.body),
                  subtitle: Text(post.author),
                ),
              ),
              Row(
                children: <Widget>[
                  Container(
                    padding: EdgeInsets.fromLTRB(0, 0, 10, 0),
                    child: Text(
                      post.likes.toString(),
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                  IconButton(
                    onPressed: () => like(post.likedPost),
                    icon: Icon(Icons.thumb_up_alt_sharp),
                    color: post.userLiked
                        ? Colors.lightGreenAccent
                        : Colors.black,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
