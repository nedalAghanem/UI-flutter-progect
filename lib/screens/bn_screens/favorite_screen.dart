import 'package:flutter/material.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 20,
        mainAxisSpacing: 15,
        // mainAxisExtent: 214,
        childAspectRatio: 132/214  // المعادلة لاخراج القيم صحيحة الاطوال الكروس على المين
      ),
      itemBuilder: (context, index) {
        return Card(
          elevation: 5,
          color: index % 2 == 0 ? Colors.green : Colors.orange,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        );
      },
    );
  }
}

/*
GridView(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        // mainAxisExtent: 150,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 114/125  // لاخذ الطول والعرض الصحيح نقسم الكروس على المين
      ),
      children: [
        Container(color: Colors.blue),
        Container(color: Colors.yellow),
        Container(color: Colors.green),
        Container(color: Colors.blue),
        Container(color: Colors.yellow),
        Container(color: Colors.green),
      ],
    );
 */
