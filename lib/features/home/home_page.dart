import 'package:flutter/material.dart';
import '../leagues/brazil_leagues.dart';
import '../matches/matches_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("FutsalCore BR"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: brazilLeagues.length,
        itemBuilder: (context, index) {
          final league = brazilLeagues[index];

          return ListTile(
            leading: const Icon(Icons.sports_soccer),
            title: Text(league.name),
            subtitle: Text(league.country),
            trailing: const Icon(Icons.arrow_forward_ios),

            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MatchesPage(
                    leagueName: league.name,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
