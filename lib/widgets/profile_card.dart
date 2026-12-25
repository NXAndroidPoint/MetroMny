import 'package:flutter/material.dart';
import '../models/match_profile.dart';
import '../theme/app_theme.dart';
import '../screens/profile_detail_screen.dart';

class ProfileCard extends StatelessWidget {
  final MatchProfile profile;
  const ProfileCard({super.key, required this.profile});

  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(18),
    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProfileDetailScreen(profile: profile))),
    child: Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.line),
        boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8, offset: Offset(0, 2))],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            profile.image,
            height: 190,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              height: 190,
              color: AppTheme.pale,
              child: const Icon(Icons.person, size: 70, color: AppTheme.purple),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        profile.name,
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppTheme.navy),
                      ),
                    ),
                    const Icon(Icons.verified_rounded, color: AppTheme.accent, size: 18),
                  ],
                ),
                const SizedBox(height: 5),
                Text(profile.city, style: const TextStyle(fontSize: 12, color: AppTheme.muted)),
                const SizedBox(height: 4),
                Text('${profile.height}  •  ${profile.maritalStatus}', style: const TextStyle(fontSize: 12, color: AppTheme.muted)),
                const SizedBox(height: 6),
                Text(profile.profession, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppTheme.ink)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                      decoration: BoxDecoration(color: AppTheme.pale, borderRadius: BorderRadius.circular(20)),
                      child: const Text(
                        '♥  92% Match',
                        style: TextStyle(color: AppTheme.purple, fontSize: 11, fontWeight: FontWeight.w800),
                      ),
                    ),
                    const Spacer(),
                    const Text(
                      'View profile  ›',
                      style: TextStyle(color: AppTheme.purple, fontSize: 12, fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
