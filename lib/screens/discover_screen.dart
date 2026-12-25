import 'package:flutter/material.dart';
import '../models/match_profile.dart';
import '../theme/app_theme.dart';
import '../widgets/app_header.dart';
import '../widgets/profile_card.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});
  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}
class _DiscoverScreenState extends State<DiscoverScreen> {
  String filter = 'All';
  @override
  Widget build(BuildContext context) {
    final filtered = demoProfiles.where((p) => filter == 'All' || p.maritalStatus == filter).toList();
    return ListView(padding: const EdgeInsets.symmetric(horizontal: 18), children: [
      const AppHeader(title: 'Discover', subtitle: 'Find someone who feels right', showLogo: true),
      TextField(decoration: InputDecoration(hintText: 'Search by name, city or profession', prefixIcon: const Icon(Icons.search, color: AppTheme.purple), filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppTheme.line)), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppTheme.line)), focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppTheme.purple, width: 1.8)))),
      const SizedBox(height: 13),
      Wrap(spacing: 7, children: ['All', 'Divorced', 'Widowed', 'Separated'].map((x) => ChoiceChip(label: Text(x), selected: filter == x, onSelected: (_) => setState(() => filter = x), selectedColor: AppTheme.pale, labelStyle: TextStyle(color: filter == x ? AppTheme.purple : AppTheme.muted, fontWeight: filter == x ? FontWeight.bold : FontWeight.normal))).toList()),
      const SizedBox(height: 16),
      Text('${filtered.length} profiles for you', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppTheme.navy)),
      const SizedBox(height: 12),
      ...filtered.map((p) => ProfileCard(profile: p)),
    ]);
  }
}
