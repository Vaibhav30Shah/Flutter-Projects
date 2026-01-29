import 'package:cricket_score_3/utils/strings.dart';
import 'package:flutter/material.dart';

class LeaguesBar extends StatelessWidget {

  const LeaguesBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isSelected=false;
    return Row(
      children: [
        Container(
          width: 70,
          height: 20,
          child: Row(
            children: []
              // Icon(Menu.menuItems.indexOf(0).logo)            ],
          ),
        )
      ],
    );
  }
}
