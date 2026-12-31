import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../provider/statements_provider.dart';
import '../models/heritage_event.dart';
import '../widgets/event_card.dart';

/// Home Screen for CALIVA Application
/// Features a bottom navigation bar with 4 tabs:
/// - Explore: Cultural events search and discovery
/// - Calendar: Heritage calendar events
/// - My Plan: User-created tasks and milestones
/// - Saved Tasks/Bookmarks: Bookmarked events and saved tasks

class CALIVAHome extends StatefulWidget {
  const CALIVAHome({super.key});

  @override
  State<CALIVAHome> createState() => _CALIVAHomeState();
}

class _CALIVAHomeState extends State<CALIVAHome>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late StatementsProvider _provider;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _provider = context.read<StatementsProvider>();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _provider = context.read<StatementsProvider>();
    _provider.saveState();

    return Scaffold(
      appBar: AppBar(
        title: const Text('CALIVA - Cultural Calendar'),
        backgroundColor: const Color(0xFF6B4210),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
            tooltip: 'Search',
          ),
        ],
      ),
      body: Column(
        children: [
          // Tab bar
          Container(
            color: const Color(0xFFF5EDE3),
            child: TabBar(
              controller: _tabController,
              labelColor: const Color(0xFF6B4210),
              unselectedLabelColor: Colors.grey,
              indicatorColor: const Color(0xFF6B4210),
              tabs: const [
                Tab(icon: Icon(Icons.explore), text: 'Explore'),
                Tab(icon: Icon(Icons.calendar_today), text: 'Calendar'),
                Tab(icon: Icon(Icons.checklist), text: 'My Plan'),
                Tab(icon: Icon(Icons.bookmark), text: 'Saved'),
              ],
            ),
          ),
          // Tab body
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [
                Text('Explore Tab'),
                Text('Calendar Tab'),
                Text('My Plan Tab'),
                Text('Saved Tab'),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tabController.index,
        onTap: (index) {
          _tabController.animateTo(index);
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF6B4210),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Calendar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.checklist),
            label: 'My Plan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark),
            label: 'Saved',
          ),
        ],
      ),
    );
  }
}