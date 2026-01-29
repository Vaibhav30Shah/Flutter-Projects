import 'package:bottom_navy_bar/bottom_navy_bar.dart';
import 'package:cricket_score_3/utils/colors.dart';
import 'package:cricket_score_3/widgets/league_bar.dart';
import 'package:cricket_score_3/widgets/match_tile.dart';
import 'package:flutter/material.dart';

import '../model/match_model.dart';

class MatchScreen extends StatefulWidget {
  const MatchScreen({Key? key}) : super(key: key);

  @override
  State<MatchScreen> createState() => _MatchScreenState();
}

class _MatchScreenState extends State<MatchScreen> {
  int _currentIndex = 0;
  List<CricketMatch> cricketMatches = [
    CricketMatch(
      team1: 'India',
      team2: 'Australia',
      date: 'June 1, 2023',
      venue: 'Stadium XYZ',
      startTime: '7:00 PM',
    ),
    CricketMatch(
      team1: 'Pakistan',
      team2: 'Bangladesh',
      date: 'June 1, 2023',
      venue: 'Stadium XYZ',
      startTime: '7:00 PM',
    ),
    CricketMatch(
      team1: 'Ireland',
      team2: 'West Indies',
      date: 'June 1, 2023',
      venue: 'Stadium XYZ',
      startTime: '7:00 PM',
    ),
    CricketMatch(
      team1: 'New Zealand',
      team2: 'Scotland',
      date: 'June 1, 2023',
      venue: 'Stadium XYZ',
      startTime: '7:00 PM',
    ),
    CricketMatch(
      team1: 'New Zealand',
      team2: 'Scotland',
      date: 'June 1, 2023',
      venue: 'Stadium XYZ',
      startTime: '7:00 PM',
    ),
    CricketMatch(
      team1: 'New Zealand',
      team2: 'Scotland',
      date: 'June 1, 2023',
      venue: 'Stadium XYZ',
      startTime: '7:00 PM',
    ),
    CricketMatch(
      team1: 'New Zealand',
      team2: 'Scotland',
      date: 'June 1, 2023',
      venue: 'Stadium XYZ',
      startTime: '7:00 PM',
    ),
    // Add more cricket matches here
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavyBar(
        selectedIndex: _currentIndex,
        onItemSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavyBarItem(
            icon: Icon(Icons.home),
            title: Text('Mtaches'),
            activeColor: AppColors.wineColor,
            inactiveColor: Colors.grey,
          ),
          BottomNavyBarItem(
            icon: Icon(Icons.search),
            title: Text('Search'),
            inactiveColor: Colors.grey,
            activeColor: AppColors.wineColor,
          ),
          BottomNavyBarItem(
            icon: Icon(Icons.person),
            title: Text('Profile'),
            inactiveColor: Colors.grey,
            activeColor: AppColors.wineColor,
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          // gradient: LinearGradient(colors: [AppColors.secondPageContainerGradient1stColor, AppColors.mainPageBackground, AppColors.secondPageContainerGradient2ndColor])
          color: AppColors.mainPageBackground
          // image: DecorationImage(
          //   // image: AssetImage('assets/main-bg.jpg'),
          //   fit: BoxFit.cover,
          // ),
        ),
        padding: EdgeInsets.only(top: 70, left: 20, right: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.menu),
                Container(
                  height: 40,
                  width: 40,
                  child: Icon(
                    Icons.search_rounded,
                    color: Colors.white,
                  ),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: const Color(0xFF800020),
                      // gradient: LinearGradient(colors: [AppColors.gradientFirst, AppColors.gradientSecond]),
                      ),
                )
              ],
            ),
            SizedBox(
              height: 10,
            ),
            Text(
              'Matches',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20,),
            Expanded(
              child: SingleChildScrollView(
                child: ListView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.only(top: 10, bottom: 10, left: 10, right: 10),
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: cricketMatches.length,
                  itemBuilder: (context,index) {
                    return MatchTile(match: cricketMatches[index]);
                  },
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
