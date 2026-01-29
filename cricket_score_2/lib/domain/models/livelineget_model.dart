class LiveLineGet {
  String? jsonruns;
  String? jsondata;
  String? title;
  String? matchtime;
  String? venue;
  String? result;
  int? isfinished;
  int? ispriority;
  String? teamA;
  String? teamAImage;
  String? teamB;
  int? seriesid;
  String? teamBImage;
  String? imgeURL;
  String? matchType;
  String? matchDate;
  int? matchId;
  Null? appversion;
  String? adphone;
  String? adimage;
  String? admsg;

  LiveLineGet(
      {this.jsonruns,
        this.jsondata,
        this.title,
        this.matchtime,
        this.venue,
        this.result,
        this.isfinished,
        this.ispriority,
        this.teamA,
        this.teamAImage,
        this.teamB,
        this.seriesid,
        this.teamBImage,
        this.imgeURL,
        this.matchType,
        this.matchDate,
        this.matchId,
        this.appversion,
        this.adphone,
        this.adimage,
        this.admsg});

  LiveLineGet.fromJson(Map<String, dynamic> json) {
    jsonruns = json['jsonruns'];
    jsondata = json['jsondata'];
    title = json['Title'];
    matchtime = json['Matchtime'];
    venue = json['venue'];
    result = json['Result'];
    isfinished = json['isfinished'];
    ispriority = json['ispriority'];
    teamA = json['TeamA'];
    teamAImage = json['TeamAImage'];
    teamB = json['TeamB'];
    seriesid = json['seriesid'];
    teamBImage = json['TeamBImage'];
    imgeURL = json['ImgeURL'];
    matchType = json['MatchType'];
    matchDate = json['MatchDate'];
    matchId = json['MatchId'];
    appversion = json['Appversion'];
    adphone = json['adphone'];
    adimage = json['adimage'];
    admsg = json['admsg'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['jsonruns'] = this.jsonruns;
    data['jsondata'] = this.jsondata;
    data['Title'] = this.title;
    data['Matchtime'] = this.matchtime;
    data['venue'] = this.venue;
    data['Result'] = this.result;
    data['isfinished'] = this.isfinished;
    data['ispriority'] = this.ispriority;
    data['TeamA'] = this.teamA;
    data['TeamAImage'] = this.teamAImage;
    data['TeamB'] = this.teamB;
    data['seriesid'] = this.seriesid;
    data['TeamBImage'] = this.teamBImage;
    data['ImgeURL'] = this.imgeURL;
    data['MatchType'] = this.matchType;
    data['MatchDate'] = this.matchDate;
    data['MatchId'] = this.matchId;
    data['Appversion'] = this.appversion;
    data['adphone'] = this.adphone;
    data['adimage'] = this.adimage;
    data['admsg'] = this.admsg;
    return data;
  }
}
