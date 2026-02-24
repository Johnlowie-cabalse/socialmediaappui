import 'package:flutter/material.dart';
// Note: google_fonts and dart:math are no longer used and could be removed.
// import 'package:google_fonts/google_fonts.dart';
// import 'dart:math';

// Updated the custom color hex value.
const Color customMustard = Color(0xFFFFB22C);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Social Media App',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: customMustard,
        scaffoldBackgroundColor: Colors.black,
        colorScheme: ColorScheme.fromSeed(
          seedColor: customMustard,
          brightness: Brightness.dark,
          primary: customMustard,
        ),
        appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF1A1A1A), // Off-black for app bars
            elevation: 0.5,
            titleTextStyle: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold)),
        useMaterial3: true,
      ),
      home: const MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Main screen with Top TabBar navigation
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // Change: Replaced the screen widgets with simple placeholders.
  static const List<Widget> _widgetOptions = <Widget>[
    Center(child: Text('Chats Screen', style: TextStyle(fontSize: 24))),
    Center(child: Text('Discover Screen', style: TextStyle(fontSize: 24))),
    Center(child: Text('Contacts Page', style: TextStyle(fontSize: 24))),
    Center(child: Text('Me Screen', style: TextStyle(fontSize: 24))),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[400]!, width: 1.5),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // "We" part
                  Container(
                    color: customMustard,
                    padding: const EdgeInsets.fromLTRB(12, 6, 6, 6),
                    child: const Text(
                      'We',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Roboto',
                        color: Colors.black,
                      ),
                    ),
                  ),
                  // "-X" part
                  Container(
                    color: Colors.black,
                    padding: const EdgeInsets.fromLTRB(6, 6, 12, 6),
                    child: const Text(
                      '-X',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Roboto',
                        color: customMustard,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          centerTitle: true,
          elevation: 1,
          bottom: TabBar(
            controller: _tabController,
            onTap: null,
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.black,
            indicator: const BoxDecoration(
              color: Colors.transparent, // No moving indicator line
            ),
            tabs: const [
              Tab(icon: Icon(Icons.chat_bubble)),
              Tab(icon: Icon(Icons.explore)),
              Tab(icon: Icon(Icons.contacts)),
              Tab(icon: Icon(Icons.person)),
            ],
            indicatorPadding: EdgeInsets.zero,
            padding: EdgeInsets.zero,
          ),
          flexibleSpace: Container(
            color: Theme.of(context).appBarTheme.backgroundColor,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: kTextTabBarHeight,
                color: customMustard,
              ),
            ),
          ),
        ),
        body: TabBarView(
          physics: const NeverScrollableScrollPhysics(),
          controller: _tabController,
          children: _widgetOptions,
        ),
        // Change: Removed the FloatingActionButton as its screen is gone.
      ),
    );
  }
}

// Change: The classes for WeChatChatsScreen, XDiscoverScreen, XPostCard,
// and WeChatMeScreen have been completely removed.
