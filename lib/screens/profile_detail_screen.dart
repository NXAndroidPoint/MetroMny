import 'package:flutter/material.dart';
import '../models/match_profile.dart';
import '../theme/app_theme.dart';

class ProfileDetailScreen extends StatelessWidget {
  final MatchProfile profile;
  const ProfileDetailScreen({super.key, required this.profile});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppTheme.page,
    body: CustomScrollView(slivers: [
      SliverAppBar(
        expandedHeight: 350,
        pinned: true,
        backgroundColor: AppTheme.navy,
        foregroundColor: Colors.white,
        flexibleSpace: FlexibleSpaceBar(
          background: Image.network(
            profile.image,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const ColoredBox(color: AppTheme.pale),
          ),
        ),
      ),
      SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(profile.name, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900, color: AppTheme.navy)),
              const SizedBox(height: 5),
              Text('${profile.city}  ·  Profile ID ${profile.id}', style: const TextStyle(fontSize: 12, color: AppTheme.muted)),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(color: AppTheme.pale, borderRadius: BorderRadius.circular(20)),
                child: const Text('♥  92% Compatible', style: TextStyle(color: AppTheme.purple, fontWeight: FontWeight.w800, fontSize: 12)),
              ),
              const SizedBox(height: 24),
              const Text('About', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.navy)),
              const SizedBox(height: 8),
              Text(profile.about, style: const TextStyle(fontSize: 13, height: 1.6, color: AppTheme.ink)),
              const SizedBox(height: 22),
              const Text('Basic details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.navy)),
              const SizedBox(height: 8),
              _detail('Marital status', profile.maritalStatus),
              _detail('Height', profile.height),
              _detail('Profession', profile.profession),
              _detail('Location', profile.city),
              const SizedBox(height: 85),
            ],
          ),
        ),
      ),
    ]),
    bottomNavigationBar: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.purple,
                  side: const BorderSide(color: AppTheme.purple, width: 1.5),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('♡  Shortlist', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: FilledButton(
                onPressed: () {},
                style: FilledButton.styleFrom(
                  backgroundColor: AppTheme.purple,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Send interest  →', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _detail(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 12),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, color: AppTheme.muted)),
        Flexible(child: Text(value, textAlign: TextAlign.end, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.navy))),
      ],
    ),
  );
}
