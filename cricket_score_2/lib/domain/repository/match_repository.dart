import 'package:cricket_score_2/domain/models/match_game.dart';

abstract class MatchRepository {
  Future<List<MatchGame>> getLiveMatches();
  Future<List<MatchGame>> getNonLiveMatches();
}
