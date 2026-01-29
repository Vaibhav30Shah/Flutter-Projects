import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../services/firestore_services.dart';


class OrganizerPanel extends StatefulWidget {
  final String gameId;
  final String roundId;
  final String imageName;

  const OrganizerPanel({
    super.key,
    required this.gameId,
    required this.roundId,
    required this.imageName,
  });

  @override
  State<OrganizerPanel> createState() => _OrganizerPanelState();
}

class _OrganizerPanelState extends State<OrganizerPanel> {
  Map<String, dynamic>? touchData;
  String? docId;
  Map<String, dynamic>? correctArea;
  final FirestoreService _firestoreService = FirestoreService();


  void _markStatus(String status) async {
    if (docId == null) return;

    await _firestoreService.updateTouchStatus(
      gameId: widget.gameId,
      touchId: docId!,
      status: status,
    );
  }

  @override
  void initState() {
    super.initState();

    // Load correct area for the round
    FirebaseFirestore.instance
        .collection('games')
        .doc(widget.gameId)
        .collection('rounds')
        .doc(widget.roundId)
        .get()
        .then((doc) {
      if (doc.exists) {
        setState(() {
          correctArea = doc.data()?['correctArea'];
        });
      }
    });

    // Listen to latest touch for this round
    FirebaseFirestore.instance
        .collection('games')
        .doc(widget.gameId)
        .collection('touches')
        .where('roundId', isEqualTo: widget.roundId)
        .orderBy('timestamp', descending: true)
        .limit(1)
        .snapshots()
        .listen((snapshot) {
      if (snapshot.docs.isNotEmpty) {
        setState(() {
          touchData = snapshot.docs.first.data();
          docId = snapshot.docs.first.id;
        });
      }
    });
  }

  Color _getColor(String status) {
    switch (status) {
      case 'correct':
        return Colors.green;
      case 'wrong':
        return Colors.red;
      default:
        return Colors.yellow;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (touchData == null) {
      return Scaffold(
        appBar: AppBar(title: Text("Organizer Panel")),
        body: Center(child: Text("Waiting for contestant's input...")),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("Organizer Panel")),
      body: Stack(
        children: [
          Center(
            child: Image.asset('assets/${widget.imageName}'),
          ),
          Positioned(
            left: touchData!['x'] - 20,
            top: touchData!['y'] - 20,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                border: Border.all(
                  color: _getColor(touchData!['status']),
                  width: 3,
                ),
              ),
            ),
          ),
          if (touchData!['status'] == 'wrong' && correctArea != null)
            Positioned(
              left: correctArea!['x'].toDouble(),
              top: correctArea!['y'].toDouble(),
              child: Container(
                width: correctArea!['w'].toDouble(),
                height: correctArea!['h'].toDouble(),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blue, width: 3),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton.icon(
              onPressed: () => _markStatus('correct'),
              icon: Icon(Icons.check),
              label: Text('Correct'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            ),
            ElevatedButton.icon(
              onPressed: () => _markStatus('wrong'),
              icon: Icon(Icons.close),
              label: Text('Wrong'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
