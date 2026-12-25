import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_header.dart';

class MyProfileScreen extends StatelessWidget {
  const MyProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    const items = ['Edit my profile', 'Partner preferences', 'My photos', 'Membership & payments', 'Privacy settings', 'Help & support'];
    const icons = [Icons.edit_outlined, Icons.favorite_border, Icons.photo_library_outlined, Icons.workspace_premium_outlined, Icons.lock_outline, Icons.help_outline];
    return ListView(padding: const EdgeInsets.symmetric(horizontal: 18), children: [
      const AppHeader(title: 'My profile', subtitle: 'Manage your matrimonial profile', showLogo: true),
      Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: AppTheme.line)), child: Column(children: [
        const CircleAvatar(radius: 45, backgroundImage: NetworkImage('https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=500')),
        const SizedBox(height: 10),
        const Text('Ankit Singh', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: AppTheme.navy)),
        const SizedBox(height: 4),
        const Text('Profile ID: DM20481 · Delhi', style: TextStyle(fontSize: 11, color: AppTheme.muted)),
        const SizedBox(height: 17),
        ClipRRect(borderRadius: BorderRadius.circular(8), child: const LinearProgressIndicator(value: .8, minHeight: 6, color: AppTheme.purple, backgroundColor: AppTheme.pale)),
        const SizedBox(height: 6),
        const Align(alignment: Alignment.centerRight, child: Text('Profile 80% complete', style: TextStyle(fontSize: 10, color: AppTheme.muted))),
      ])),
      const SizedBox(height: 15),
      ...List.generate(items.length, (i) => Card(color: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13), side: const BorderSide(color: AppTheme.line)), child: ListTile(leading: Icon(icons[i], color: AppTheme.purple), title: Text(items[i], style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.navy)), trailing: const Icon(Icons.chevron_right, color: AppTheme.muted), onTap: () {}))),
    ]);
  }
}
