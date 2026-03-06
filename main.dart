import 'package:flutter/material.dart';

void main() {
  runApp(const CricketApp());
}

class CricketApp extends StatefulWidget {
  const CricketApp({super.key});

  @override
  State<CricketApp> createState() => _CricketAppState();
}

class _CricketAppState extends State<CricketApp> {
  bool isDarkMode = false;

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.red,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.red,
        brightness: Brightness.dark,
      ),
      home: PlayerScreen(
        isDarkMode: isDarkMode,
        toggleTheme: toggleTheme,
      ),
    );
  }
}

class Player {
  final String name;
  final String team;

  Player({required this.name, required this.team});
}

class PlayerScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback toggleTheme;

  const PlayerScreen({
    super.key,
    required this.isDarkMode,
    required this.toggleTheme,
  });

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController teamController = TextEditingController();

  final List<Player> players = [];

  void showSnack(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void addPlayer() {
    if (nameController.text.isEmpty || teamController.text.isEmpty) {
      showSnack("Enter player & team name ⚠", Colors.orange);
      return;
    }

    setState(() {
      players.add(
        Player(
          name: nameController.text,
          team: teamController.text,
        ),
      );
    });

    nameController.clear();
    teamController.clear();
    showSnack("Player Added ✅", Colors.green);
  }

  void confirmSupport(Player player) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Support Player ❤️"),
        content: Text("Support ${player.name} from ${player.team}?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("No"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              showSnack("You support ${player.team} 🎉", Colors.green);
            },
            child: const Text("Yes"),
          ),
        ],
      ),
    );
  }

  void removePlayer(int index) {
    setState(() {
      players.removeAt(index);
    });
    showSnack("Player Removed 🗑", Colors.red);
  }

  @override
  Widget build(BuildContext context) {
    final gradient = widget.isDarkMode
        ? const LinearGradient(
            colors: [Colors.black, Colors.grey],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          )
        : const LinearGradient(
            colors: [Colors.redAccent, Colors.black87],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          );

    return Scaffold(
      appBar: AppBar(
        title: const Text("🏏 Cricket Players"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              widget.isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: widget.toggleTheme,
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(gradient: gradient),
        child: Column(
          children: [

            /// INPUT SECTION
            Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      TextField(
                        controller: nameController,
                        decoration: const InputDecoration(
                          labelText: "Player Name",
                          prefixIcon: Icon(Icons.person),
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: teamController,
                        decoration: const InputDecoration(
                          labelText: "Team Name",
                          prefixIcon: Icon(Icons.group),
                        ),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: addPlayer,
                          icon: const Icon(Icons.add),
                          label: const Text("Add Player"),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),

            /// PLAYER LIST
            Expanded(
              child: players.isEmpty
                  ? const Center(
                      child: Text(
                        "No Players Added",
                        style: TextStyle(fontSize: 18),
                      ),
                    )
                  : ListView.builder(
                      itemCount: players.length,
                      itemBuilder: (context, index) {
                        final player = players[index];

                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          child: Card(
                            elevation: 6,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20)),
                            child: ListTile(
                              leading: const CircleAvatar(
                                backgroundColor: Colors.red,
                                child: Icon(Icons.sports_cricket,
                                    color: Colors.white),
                              ),
                              title: Text(
                                player.name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                              subtitle: Text(player.team),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.favorite,
                                        color: Colors.green),
                                    onPressed: () =>
                                        confirmSupport(player),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete,
                                        color: Colors.red),
                                    onPressed: () =>
                                        removePlayer(index),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}