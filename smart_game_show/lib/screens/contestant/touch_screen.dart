import 'package:flutter/material.dart';
import '../../services/firestore_services.dart';
import '../../widgets/touch_box.dart';

class TouchScreen extends StatefulWidget {
  final String gameId;
  final String roundId;
  final String contestantId;
  final String imageName;

  const TouchScreen({
    super.key,
    required this.gameId,
    required this.roundId,
    required this.contestantId,
    required this.imageName,
  });

  @override
  _TouchScreenState createState() => _TouchScreenState();
}

class _TouchScreenState extends State<TouchScreen> {
  Offset? _tapPosition;
  String _status = 'pending';
  String? _docId;

  void _handleTap(TapDownDetails details, BuildContext context) async {
    final RenderBox box = context.findRenderObject() as RenderBox;
    final Offset localOffset = box.globalToLocal(details.globalPosition);

    setState(() {
      _tapPosition = localOffset;
      _status = 'pending';
    });

    final FirestoreService _firestoreService = FirestoreService();

    final docId = await _firestoreService.saveTouch(
      gameId: widget.gameId,
      roundId: widget.roundId,
      contestantId: widget.contestantId,
      x: localOffset.dx,
      y: localOffset.dy,
      imageName: widget.imageName,
    );

    setState(() {
      _docId = docId;
    });

// Start listening
    _firestoreService
        .listenToTouch(
      gameId: widget.gameId,
      touchId: docId,
    )
        .listen((snapshot) {
      setState(() {
        _status = snapshot.data()?['status'] ?? 'pending';
      });
    });

    Color _getColorForStatus(String status) {
      switch (status) {
        case 'correct':
          return Colors.green;
        case 'wrong':
          return Colors.red;
        default:
          return Colors.yellow;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Smart Touch')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return GestureDetector(
            onTapDown: (details) => _handleTap(details, context),
            child: Stack(
              children: [
                Center(
                  child: Image.asset(
                    'assets/${widget.imageName}',
                    fit: BoxFit.contain,
                  ),
                ),
                if (_tapPosition != null)
                  TouchBox(
                    position: _tapPosition!,
                    status: _status,
                  ),
                // Positioned(
                //   left: _tapPosition!.dx - 20,
                //   top: _tapPosition!.dy - 20,
                //   child: Container(
                //     width: 40,
                //     height: 40,
                //     decoration: BoxDecoration(
                //       border: Border.all(
                //         color: _getColorForStatus(_status),
                //         width: 3,
                //       ),
                //     ),
                //   ),
                // )
              ],
            ),
          );
        },
      ),
    );
  }
}
