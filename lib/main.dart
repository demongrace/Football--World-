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
      theme: ThemeData.dark(),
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

  final List<String> titles = [
    'Home',
    'Matches',
    'Competitions',
    'News',
    'Profile'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101820),
      appBar: AppBar(
        backgroundColor: const Color(0xFF101820),
        title: const Text(
          '⚽ FOOTBALL WORLD',
          style: TextStyle(
            color: Colors.greenAccent,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: const [
          Icon(Icons.notifications_none),
          SizedBox(width: 15),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'WELCOME TO FOOTBALL WORLD',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.green, Color(0xFF123D2A)],
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'THE WORLD OF FOOTBALL',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text('Your home for football news and matches.'),
                SizedBox(height: 15),
                Icon(
                  Icons.sports_soccer,
                  size: 65,
                  color: Colors.white,
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            'MATCH CENTRE',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          matchCard('Manchester United', 'Liverpool'),
          matchCard('Real Madrid', 'Barcelona'),
          matchCard('Arsenal', 'Chelsea'),

          const SizedBox(height: 25),

          const Text(
            'EXPLORE FOOTBALL',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          featureCard(Icons.emoji_events, 'Competitions'),
          featureCard(Icons.newspaper, 'Football News'),
          featureCard(Icons.groups, 'Football Teams'),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF17232D),
        selectedItemColor: Colors.greenAccent,
        unselectedItemColor: Colors.white54,
        currentIndex: selectedIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sports_soccer),
            label: 'Matches',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.emoji_events),
            label: 'Leagues',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.newspaper),
            label: 'News',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget matchCard(String team1, String team2) {
    return Card(
      color: const Color(0xFF1D2B36),
      child: ListTile(
        leading: const Icon(
          Icons.sports_soccer,
          color: Colors.greenAccent,
        ),
        title: Text('$team1  VS  $team2'),
        subtitle: const Text('Match information'),
        trailing: const Icon(Icons.arrow_forward_ios, size: 15),
      ),
    );
  }

  Widget featureCard(IconData icon, String title) {
    return Card(
      color: const Color(0xFF1D2B36),
      child: ListTile(
        leading: Icon(icon, color: Colors.greenAccent),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios),
      ),
    );
  }
