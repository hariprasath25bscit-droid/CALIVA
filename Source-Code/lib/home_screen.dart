import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'provider/statements_provider.dart';
import 'screens/calendar_screen.dart';
import 'screens/my_plan_screen.dart';
import 'screens/saved_screen.dart';
import 'widgets/empty_state_widget.dart';

/// Home Screen for CALIVA Application
/// Features a bottom navigation bar with 4 tabs:
/// - Explore: Cultural events search and discovery
/// - Calendar: Heritage calendar events
/// - My Plan: User-created tasks and milestones
/// - Saved Tasks/Bookmarks: Bookmarked events and saved tasks

class CALIVAHome extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback? onToggleDarkMode;

  const CALIVAHome({
    super.key,
    this.isDarkMode = false,
    this.onToggleDarkMode,
  });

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

  // Explorer tab content
  Widget _buildExploreTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search bar
          TextField(
            decoration: const InputDecoration(
              labelText: 'Search cultural events',
              border: OutlineInputBorder(),
              hintText: 'Search by title, category, or region',
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (value) => _provider.searchQuery = value,
          ),
          const SizedBox(height: 16),

          // Category filter
          Wrap(
            spacing: 8.0,
            children: [
              FilterChip(
                label: const Text('All'),
                selected: true,
                onSelected: (_) {},
              ),
              FilterChip(
                label: const Text('Festival'),
                onSelected: (_) {},
              ),
              FilterChip(
                label: const Text('Religious'),
                onSelected: (_) {},
              ),
              FilterChip(
                label: const Text('Ancestor'),
                onSelected: (_) {},
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Events list placeholder
          const Text(
            'Cultural events will appear here',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  // Calendar tab content
  Widget _buildCalendarTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Heritage Calendar',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          const Text(
            'Cultural calendar events across all months',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 24),
          const Text(
            'Calendar events will appear here',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  // My Plan tab content
  Widget _buildMyPlanTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'My Plan',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _buildTaskSummary(),
          const SizedBox(height: 24),
          const Text(
            'Your plan tasks will appear here',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  // Widget building task summary
  Widget _buildTaskSummary() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Tasks:',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                Text(
                  '${_provider.planTasksCount}',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Completed:',
                  style: TextStyle(fontSize: 16, color: Colors.green),
                ),
                Text(
                  '${_provider.completedTasksCount}',
                  style: const TextStyle(
                      fontSize: 16, color: Colors.green, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Remaining:',
                  style: TextStyle(fontSize: 16, color: Colors.red),
                ),
                Text(
                  '${_provider.incompleteTasksCount}',
                  style: const TextStyle(
                      fontSize: 16, color: Colors.red, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Saved tab content (bookmarks + saved tasks)
  Widget _buildSavedTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Saved',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          const Text(
            'Bookmarked events and saved tasks will appear here',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 24),
          const Text(
            'No saved items yet',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  // Bottom navigation bar builder
  Widget _buildBottomNav() {
    return BottomNavigationBar(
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
    );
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
          IconButton(
            tooltip: widget.isDarkMode
                ? 'Switch to light mode'
                : 'Switch to dark mode',
            icon: Icon(
              widget.isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: widget.onToggleDarkMode,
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
                ExploreTab(),
                CalendarScreen(),
                MyPlanScreen(),
                SavedScreen(),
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

class ExploreTab extends StatelessWidget {
  const ExploreTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyStateWidget(
      icon: Icons.search_off,
      title: 'No matching events found',
      message: 'Try searching by event title, category, or region.',
    );
  }
}