import 'package:flutter/material.dart';

class ArticlesScreen extends StatefulWidget {
  const ArticlesScreen({super.key});

  @override
  State<ArticlesScreen> createState() => _ArticlesScreenState();
}

class _ArticlesScreenState extends State<ArticlesScreen> {
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) {
        return ListTile(
          leading: Icon(Icons.article),
          title: Text('Artical #$index'),
          subtitle: Text('Details No $index'),
        );
      },
      separatorBuilder: (context, index) {  // الخط الفاصل بين عناصر الليستة
        return Divider(
          indent: 20,
          endIndent: 20,
          color: Colors.blue,
          thickness: .5,
        );
      },
      itemCount: 10,
    );
  }
}

/*
return ListView.builder(
      itemCount: 10,
      itemBuilder: (context, index) {
        return ListTile(
          leading: Icon(Icons.article),
          title: Text('Artical #$index'),
          subtitle: Text('Details No $index'),
        );
      },
    );
 */
