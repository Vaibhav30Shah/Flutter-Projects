import 'package:cricket_score_3/utils/colors.dart';
import 'package:flutter/material.dart';

import '../model/match_model.dart';

class MatchTile extends StatelessWidget {
  final CricketMatch match;
  MatchTile({Key? key, required this.match}) : super(key: key);

  final Map<String, Color> teamColors = {
    'India': Colors.blue,
    'Australia': Colors.yellow,
    'Pakistan':Colors.green,
    'West Indies':const Color(0xFF800000),
    'Ireland':const Color(0xFF006400),
    'Bangladesh':Colors.lightGreen,
    'Scotland':const Color(0xFF800080),
    'New Zealand':Colors.black54,
  };

  final Map flags={
    'India':'new_india.png',
    'Australia':'new_australia.png',
    'Pakistan':'new_pak.jpeg',
    'West Indies':'new_wi.jpeg',
    'Ireland':'new_ire.jpeg',
    'Bangladesh':'new_ban.jpeg',
    'Scotland':'new_sco.jpeg',
    'New Zealand':'new_nz.jpeg',
  };

  @override
  Widget build(BuildContext context) {
    String? t1=flags[match.team1];
    String? t2=flags[match.team2];

    return Expanded(
      child: Container(
        margin: EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 5,
              color: Colors.grey,
            )
          ]
        ),
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(child: Image.asset('assets/images/trophy.png', width: 24, height: 24, color: Colors.grey,)),
                  SizedBox(width: 5,),
                  Text('ICC Cricket World Cup', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),)
                ],
              ),
              SizedBox(height: 10,),
              Divider(
                height: 0.2,           // Set the height of the divider
                thickness: 0,        // Set the thickness (width) of the divider
              ),
              SizedBox(height: 10,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      image: DecorationImage(
                        alignment: Alignment.center,
                        fit: BoxFit.values[4],
                        image: AssetImage('assets/images/$t1'),
                      ),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFF800020), width: 2)
                    )
                  ),
                  Text('177/5-122', style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16
                  ),),
                  Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          image: DecorationImage(
                            alignment: Alignment.center,
                            fit: BoxFit.values[4],
                            image: AssetImage('assets/images/$t2'),
                          ),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFF800020), width: 2)
                      )
                  ),
                ],
              ),
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(match.team1.substring(0,3).toUpperCase(), style: TextStyle(color: Colors.grey, fontSize: 16),),
                    Text(match.team2.substring(0,3).toUpperCase(), style: TextStyle(color: Colors.grey, fontSize: 16)),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
