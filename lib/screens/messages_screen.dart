import 'package:flutter/material.dart';
import '../models/match_profile.dart';
import '../theme/app_theme.dart';
import '../widgets/app_header.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final previews = ['Hi! Thank you for connecting.', 'That sounds lovely.', 'Would love to know more.'];
    final times = ['10:42 AM', 'Yesterday', 'Mon'];
    return ListView(padding: const EdgeInsets.symmetric(horizontal: 18), children: [
      const AppHeader(title: 'Messages', subtitle: 'Conversations that matter', showLogo: true),
      TextField(decoration: InputDecoration(hintText: 'Search conversations', prefixIcon: const Icon(Icons.search, color: AppTheme.purple), filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppTheme.line)), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppTheme.line)), focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppTheme.purple, width: 1.8)))),
      const SizedBox(height: 8),
      ...List.generate(demoProfiles.length, (i) {
        final p = demoProfiles[i];
        return ListTile(contentPadding: const EdgeInsets.symmetric(vertical: 8), leading: CircleAvatar(radius: 26, backgroundImage: NetworkImage(p.image)), title: Text(p.name, style: const TextStyle(fontWeight: FontWeight.w800, color: AppTheme.navy)), subtitle: Text(previews[i], style: const TextStyle(fontSize: 12, color: AppTheme.muted)), trailing: Text(times[i], style: const TextStyle(fontSize: 10, color: AppTheme.muted)));
      }),
    ]);
  }
}
