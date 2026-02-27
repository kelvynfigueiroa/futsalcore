import 'package:flutter/material.dart';
import 'sample_matches.dart';

class MatchesPage extends StatelessWidget {
  final String leagueName;

  const MatchesPage({
    super.key,
    required this.leagueName,
  });

  @override
  Widget build(BuildContext context) {
    final matches = sampleMatches[leagueName] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text(leagueName),
      ),
      body: matches.isEmpty
          ? const Center(child: Text("Nenhum jogo encontrado"))
          : ListView.builder(
              itemCount: matches.length,
              itemBuilder: (context, index) {
                final match = matches[index];

                return Card(
                  margin: const EdgeInsets.all(8),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(match['home']),
                            Text(
                              match['score'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(match['away']),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text("Horário: ${match['time']}"),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}