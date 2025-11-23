import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      scrollDirection: Axis.vertical,
      shrinkWrap: true,  // خاصية الانكماش على العناصر يعني لا ياخد الشاشة كاملة
      // physics: NeverScrollableScrollPhysics(),  // لايقاف السكرول
      padding: EdgeInsets.symmetric(horizontal: 15,vertical: 15),

      children: [
        ListTile(
          leading: Icon(Icons.person),
          title: Text('Persson'),
          subtitle: Text('Sub Title Sub Title .... !'),
        ),
        ListTile(
          leading: Icon(Icons.person),
          title: Text('Persson'),
          subtitle: Text('Sub Title Sub Title .... !'),
        ),
        ListTile(
          leading: Icon(Icons.person),
          title: Text('Persson'),
          subtitle: Text('Sub Title Sub Title .... !'),
        ),
        ListTile(
          leading: Icon(Icons.person),
          title: Text('Persson'),
          subtitle: Text('Sub Title Sub Title .... !'),
        ),
      ],
    );
  }
}
