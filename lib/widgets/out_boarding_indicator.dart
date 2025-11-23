import 'package:flutter/material.dart';

class OutBoardingIndicator extends StatelessWidget {

  final double margenEnd ;
  final bool isSelected ;


  OutBoardingIndicator({
  required this.isSelected,
  this.margenEnd = 0});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: isSelected ? Colors.blue : Colors.grey,
      width: 25,
      height: 7,
      decoration: BoxDecoration(
        color: Colors.grey,
        borderRadius: BorderRadius.circular(10),

      ),
      margin: EdgeInsetsDirectional.only(end: margenEnd),

    );
  }
}
