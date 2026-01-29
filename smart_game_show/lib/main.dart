import 'package:flutter/material.dart';
import 'screens/contestant/touch_screen.dart';
import 'screens/organizer/organizer_panel.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MaterialApp(home: RoleSelector()));
}

class RoleSelector extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Select Role')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: Text("I'm a Contestant"),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(
                  builder: (context) => TouchScreen(
                    gameId: 'game_1',
                    roundId: 'round_1',
                    contestantId: 'contestant_1',
                    imageName: 'img1.png',
                  ),
                ));
              },
            ),
            ElevatedButton(
              child: Text("I'm the Organizer"),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(
                  builder: (context) => OrganizerPanel(
                    gameId: 'game_1',
                    roundId: 'round_1',
                    imageName: 'img1.png',
                  ),
                ));
              },
            ),
          ],
        ),
      ),
    );
  }
}
