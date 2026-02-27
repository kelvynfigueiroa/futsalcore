import 'package:flutter/material.dart';
import '../match_model.dart';

class MatchCard extends StatelessWidget {
  final MatchModel match;

  const MatchCard({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            Row(
              children: [
                Image.asset(match.homeLogo, width: 30),
                const SizedBox(width: 8),

                Expanded(child: Text(match.homeTeam)),

                Text(
                  "${match.homeScore} x ${match.awayScore}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                Expanded(
                  child: Text(
                    match.awayTeam,
                    textAlign: TextAlign.right,
                  ),
                ),

                const SizedBox(width: 8),
                Image.asset(match.awayLogo, width: 30),
              ],
            ),

            const SizedBox(height: 8),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Horário: ${match.time}"),

                match.live
                    ? Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          "AO VIVO",
                          style: TextStyle(color: Colors.white),
                        ),
                      )
                    : const Text("FT"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}