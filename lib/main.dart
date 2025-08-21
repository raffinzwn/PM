import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LINE Clone',
      theme: ThemeData(
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const ChatListPage(),
    const Center(child: Text("Timeline Page")),
    const Center(child: Text("Calls Page")),
    const Center(child: Text("More Page")),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            activeIcon: Icon(Icons.chat_bubble),
            label: "Chats",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_outline),
            activeIcon: Icon(Icons.people),
            label: "Timeline",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.call_outlined),
            activeIcon: Icon(Icons.call),
            label: "Calls",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.more_horiz),
            activeIcon: Icon(Icons.more),
            label: "More",
          ),
        ],
      ),
    );
  }
}

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 🔽 dummy chat data (20 items)
    final List<Map<String, dynamic>> chats = [
      {
        "name": "Nadip Puyuh",
        "message": "Wan ajarin gua 8-0",
        "time": "09:40",
        "avatar": "https://i.pravatar.cc/150?img=5",
        "unread": 8
      },
      {
        "name": "Galing Kroco",
        "message": "p wan rematch pes sama gua",
        "time": "09:39",
        "avatar": "https://i.pravatar.cc/150?img=47",
        "unread": 2
      },
      {
        "name": "Bnting",
        "message": "Really appreciate the help!",
        "time": "09:25",
        "avatar": "https://i.pravatar.cc/150?img=12",
        "unread": 2
      },
      {
        "name": "Rapopopot",
        "message": "lu mau bayarin hp gua yg mahal ini ga?",
        "time": "08:57",
        "avatar": null,
        "unread": 2
      },
      {
        "name": "Izan Apasehhh",
        "message": "Did you see the news?",
        "time": "08:25",
        "avatar": "https://i.pravatar.cc/150?img=32",
        "unread": 8
      },
      {
        "name": "Ramli Katsu",
        "message": "Hi Zeng, this discussion in regarding...",
        "time": "08:15",
        "avatar": null,
        "unread": 0
      },
      {
        "name": "Rijoy",
        "message": "How are things going?",
        "time": "07:50",
        "avatar": "https://i.pravatar.cc/150?img=56",
        "unread": 0
      },
      {
        "name": "Fathur",
        "message": "See you tomorrow then.",
        "time": "07:30",
        "avatar": "https://i.pravatar.cc/150?img=60",
        "unread": 0
      },
      {
        "name": "Kyo Layangan",
        "message": "Let's meet at the cafe around 3pm.",
        "time": "07:10",
        "avatar": "https://i.pravatar.cc/150?img=10",
        "unread": 1
      },
      {
        "name": "Rakun",
        "message": "Sure, I’ll send you the file later.",
        "time": "06:55",
        "avatar": "https://i.pravatar.cc/150?img=22",
        "unread": 0
      },
      {
        "name": "Brighit",
        "message": "Can we reschedule our meeting?",
        "time": "06:30",
        "avatar": "https://i.pravatar.cc/150?img=45",
        "unread": 3
      },
      {
        "name": "Abi",
        "message": "Good night! 🌙",
        "time": "23:15",
        "avatar": "https://i.pravatar.cc/150?img=18",
        "unread": 0
      },
      {
        "name": "Fadhilah",
        "message": "Thanks for the quick update!",
        "time": "22:40",
        "avatar": "https://i.pravatar.cc/150?img=4",
        "unread": 0
      },
      {
        "name": "Fay Pisang",
        "message": "I'll get back to you tomorrow.",
        "time": "21:55",
        "avatar": "https://i.pravatar.cc/150?img=30",
        "unread": 4
      },
      {
        "name": "Rasya Akbar",
        "message": "Where are you right now?",
        "time": "21:30",
        "avatar": "https://i.pravatar.cc/150?img=8",
        "unread": 2
      },
      {
        "name": "Tramdol",
        "message": "That’s awesome news 🎉",
        "time": "20:45",
        "avatar": "https://i.pravatar.cc/150?img=11",
        "unread": 0
      },
      {
        "name": "Bernad",
        "message": "Don’t forget the documents tomorrow.",
        "time": "20:10",
        "avatar": "https://i.pravatar.cc/150?img=28",
        "unread": 1
      },
      {
        "name": "Bandot",
        "message": "Happy Birthday! 🎂🥳",
        "time": "19:20",
        "avatar": "https://i.pravatar.cc/150?img=36",
        "unread": 0
      },
      {
        "name": "Daus Kevin",
        "message": "Let's play football this weekend.",
        "time": "18:40",
        "avatar": "https://i.pravatar.cc/150?img=40",
        "unread": 5
      },
      {
        "name": "Bagus Gangster",
        "message": "I'll be back 😉",
        "time": "18:00",
        "avatar": "https://i.pravatar.cc/150?img=50",
        "unread": 0
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: const Text(
          "Chats",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Colors.black),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.add_box_outlined, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.separated(
        itemCount: chats.length,
        separatorBuilder: (context, index) => const Divider(
          height: 1,
          indent: 70,
          endIndent: 10,
        ),
        itemBuilder: (context, index) {
          final chat = chats[index];
          return ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: CircleAvatar(
              radius: 26,
              backgroundColor: Colors.grey.shade300,
              backgroundImage:
                  chat["avatar"] != null ? NetworkImage(chat["avatar"]) : null,
              child: chat["avatar"] == null
                  ? const Icon(Icons.business, color: Colors.blue)
                  : null,
            ),
            title: Text(
              chat["name"],
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            subtitle: Text(
              chat["message"],
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
              ),
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  chat["time"],
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
                if (chat["unread"] > 0)
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      chat["unread"].toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

