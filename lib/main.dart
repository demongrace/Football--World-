import 'package:flutter/material.dart';

void main() {
  runApp(const FootballWorld());
}

class FootballWorld extends StatelessWidget {
  const FootballWorld({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Football World',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101812),
        primaryColor: Colors.green,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final List<Widget> screens = const [
    HomeScreen(),
    ScoresScreen(),
    LeaguesScreen(),
    NewsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF18231B),
        indicatorColor: Colors.green.withOpacity(0.25),
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.sports_soccer),
            label: 'Scores',
          ),
          NavigationDestination(
            icon: Icon(Icons.emoji_events_outlined),
            label: 'Leagues',
          ),
          NavigationDestination(
            icon: Icon(Icons.article_outlined),
            label: 'News',
          ),
        ],
      ),
    );
  }
}

// HOME SCREEN

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Row(
            children: [
              const Icon(
                Icons.sports_soccer,
                color: Colors.green,
                size: 35,
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'FOOTBALL WORLD',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_none),
              ),
            ],
          ),

          const SizedBox(height: 25),

          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF087A36),
                  Color(0xFF123B25),
                ],
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'WELCOME TO',
                  style: TextStyle(
                    color: Colors.white70,
                    letterSpacing: 2,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'THE WORLD OF FOOTBALL',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'Your home for football news, scores and teams.',
                  style: TextStyle(color: Colors.white),
                ),
                SizedBox(height: 15),
                Icon(
                  Icons.sports_soccer,
                  size: 65,
                  color: Colors.white70,
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          const SectionTitle(title: 'Featured Matches'),

          const MatchCard(
            home: 'Arsenal',
            away: 'Chelsea',
            homeScore: '2',
            awayScore: '1',
            status: 'FULL TIME',
          ),

          const MatchCard(
            home: 'Barcelona',
            away: 'Real Madrid',
            homeScore: '1',
            awayScore: '1',
            status: 'FULL TIME',
          ),

          const SizedBox(height: 25),

          const SectionTitle(title: 'Popular Leagues'),

          const LeagueTile(
            name: 'Premier League',
            country: 'England',
            icon: Icons.emoji_events,
          ),

          const LeagueTile(
            name: 'La Liga',
            country: 'Spain',
            icon: Icons.emoji_events,
          ),

          const LeagueTile(
            name: 'Champions League',
            country: 'Europe',
            icon: Icons.emoji_events,
          ),

          const SizedBox(height: 20),

          const SectionTitle(title: 'Popular Teams'),

          const Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              TeamChip(name: 'Manchester United'),
              TeamChip(name: 'Liverpool'),
              TeamChip(name: 'Arsenal'),
              TeamChip(name: 'Chelsea'),
              TeamChip(name: 'Real Madrid'),
              TeamChip(name: 'Barcelona'),
            ],
          ),
        ],
      ),
    );
  }
}

// SCORES SCREEN

class ScoresScreen extends StatelessWidget {
  const ScoresScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'Football Scores',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          const MatchCard(
            home: 'Manchester City',
            away: 'Liverpool',
            homeScore: '2',
            awayScore: '2',
            status: 'SAMPLE SCORE',
          ),

          const MatchCard(
            home: 'Arsenal',
            away: 'Tottenham',
            homeScore: '3',
            awayScore: '1',
            status: 'SAMPLE SCORE',
          ),

          const MatchCard(
            home: 'Bayern Munich',
            away: 'Dortmund',
            homeScore: '2',
            awayScore: '0',
            status: 'SAMPLE SCORE',
          ),

          const SizedBox(height: 15),

          const Text(
            'These are demonstration scores, not live match results.',
            style: TextStyle(color: Colors.white54),
          ),
        ],
      ),
    );
  }
}

// LEAGUES SCREEN

class LeaguesScreen extends StatelessWidget {
  const LeaguesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: const [
          Text(
            'Football Leagues',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 20),

          LeagueTile(
            name: 'Premier League',
            country: 'England',
            icon: Icons.emoji_events,
          ),

          LeagueTile(
            name: 'La Liga',
            country: 'Spain',
            icon: Icons.emoji_events,
          ),

          LeagueTile(
            name: 'Serie A',
            country: 'Italy',
            icon: Icons.emoji_events,
          ),

          LeagueTile(
            name: 'Bundesliga',
            country: 'Germany',
            icon: Icons.emoji_events,
          ),

          LeagueTile(
            name: 'Ligue 1',
            country: 'France',
            icon: Icons.emoji_events,
          ),

          LeagueTile(
            name: 'Champions League',
            country: 'Europe',
            icon: Icons.emoji_events,
          ),
        ],
      ),
    );
  }
}

// NEWS SCREEN

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final news = [
      'Latest football transfer updates',
      'Premier League match updates',
      'Champions League news',
      'International football updates',
      'Latest football team announcements',
    ];

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'Football News',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          for (final headline in news)
            Card(
              color: const Color(0xFF1C2920),
              margin: const EdgeInsets.only(bottom: 14),
              child: ListTile(
                leading: const Icon(
                  Icons.newspaper,
                  color: Colors.green,
                  size: 30,
                ),
                title: Text(
                  headline,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: const Text(
                  'Football World updates',
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                ),
              ),
            ),

          const Text(
            'News headlines are placeholders. Live news will be connected later.',
            style: TextStyle(color: Colors.white54),
          ),
        ],
      ),
    );
  }
}

// REUSABLE WIDGETS

class SectionTitle extends StatelessWidget {
  final String title;

  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class MatchCard extends StatelessWidget {
  final String home;
  final String away;
  final String homeScore;
  final String awayScore;
  final String status;

  const MatchCard({
    super.key,
    required this.home,
    required this.away,
    required this.homeScore,
    required this.awayScore,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1C2920),
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(17),
        child: Column(
          children: [
            Text(
              status,
              style: const TextStyle(
                color: Colors.greenAccent,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    home,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Text(
                  '$homeScore : $awayScore',
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: Colors.greenAccent,
                  ),
                ),

                Expanded(
                  child: Text(
                    away,
                    textAlign: TextAlign.end,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class LeagueTile extends StatelessWidget {
  final String name;
  final String country;
  final IconData icon;

  const LeagueTile({
    super.key,
    required this.name,
    required this.country,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1C2920),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(
          icon,
          color: Colors.greenAccent,
          size: 30,
        ),
        title: Text(
          name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(country),
        trailing: const Icon(Icons.arrow_forward_ios, size: 15),
      ),
    );
  }
}

class TeamChip extends StatelessWidget {
  final String name;

  const TeamChip({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Chip(
      backgroundColor: const Color(0xFF1C2920),
      avatar: const Icon(
        Icons.sports_soccer,
        color: Colors.greenAccent,
        size: 18,
      ),
      label: Text(name),
    );
  }
}
