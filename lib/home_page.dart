import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:theme_with_provider/Provider/theme_changer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ThemeChangerProvider>(context,listen: false);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        actions: [IconButton(onPressed: () {
          provider.toggleTheme();
        }, icon: Icon(Icons.dark_mode))],
      ),
      body: Column(
        children: [
          Text("hvghgvhgfhghgdhfghsgfhdgshfgdshgfhdgshfgdsghfgdsgdsggsh")
        ],
      ),
    );
  }
}
