import 'package:flutter/material.dart';
import '../models/match_profile.dart';
import '../theme/app_theme.dart';
import '../widgets/profile_card.dart';

class MatchesScreen extends StatelessWidget {
  const MatchesScreen({super.key});

  @override
  Widget build(BuildContext context) => DefaultTabController(
    length: 2,
    child: Scaffold(
      backgroundColor: AppTheme.page,
      appBar: AppBar(
        title: const Text('Matches', style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.navy)),
        bottom: const TabBar(
          labelColor: AppTheme.purple,
          unselectedLabelColor: AppTheme.muted,
          indicatorColor: AppTheme.purple,
          indicatorWeight: 3,
          tabs: [
            Tab(text: 'All matches'),
            Tab(text: 'Newly joined'),
          ],
        ),
      ),
      body: TabBarView(
        children: [
          ListView(
            padding: const EdgeInsets.all(16),
            children: demoProfiles.map((p) => ProfileCard(profile: p)).toList(),
          ),
          ListView(
            padding: const EdgeInsets.all(16),
            children: demoProfiles.reversed.map((p) => ProfileCard(profile: p)).toList(),
          ),
        ],
      ),
    ),
  );
}
