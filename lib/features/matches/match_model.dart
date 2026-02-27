class MatchModel {
  final String homeTeam;
  final String awayTeam;
  final int homeScore;
  final int awayScore;
  final String time;
  final String homeLogo;
  final String awayLogo;
  final bool live;

  MatchModel({
    required this.homeTeam,
    required this.awayTeam,
    required this.homeScore,
    required this.awayScore,
    required this.time,
    required this.homeLogo,
    required this.awayLogo,
    required this.live,
  });
}