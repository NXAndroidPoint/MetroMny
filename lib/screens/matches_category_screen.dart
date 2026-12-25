
import 'package:flutter/material.dart';

class MatchesCategoryScreen extends StatelessWidget {
  const MatchesCategoryScreen({super.key});

  static const Color coral = Color(0xFFE6535D);

  final List<Map<String, dynamic>> sections = const [
    {
      'title': 'Based on activity',
      'items': [
        ['★', 'Shortlisted by you', 'Matches you have shortlisted', Color(0xFFC66B20)],
        ['◉', 'Viewed you', 'Matches who have viewed your profile', Color(0xFF438C9B)],
        ['☆', 'Shortlisted you', 'Matches who have shortlisted your profile', Color(0xFF9A963B)],
        ['♧', 'Viewed by you', 'Matches you have viewed', Color(0xFF4B9C91)],
      ],
    },
    {
      'title': 'Recently joined & nearby matches',
      'items': [
        ['♙', 'Newly joined', 'Matches who joined within last 30 days', Color(0xFF9876A7)],
        ['◎', 'Nearby matches', 'Matches near your location', Color(0xFFB5A23A)],
      ],
    },
    {
      'title': 'Based on profile details',
      'items': [
        ['▣', 'Photo matches', 'Matches that have added photos', Color(0xFFB45D83)],
        ['◎', 'Matches with horoscope', 'Matches that have added horoscope', Color(0xFF7787A9)],
      ],
    },
    {
      'title': 'Based on astrological compatibility',
      'items': [
        ['☼', 'Star matches', 'Matches with compatible star sign', Color(0xFFB98245)],
        ['☾', 'Horoscope matches', 'Matches with horoscope matching yours', Color(0xFFB77B91)],
      ],
    },
    {
      'title': 'Members who are looking for someone like you',
      'items': [
        ['♡', 'Mutual matches', 'Matches whose profile matches your preferences', Color(0xFF91A34B)],
        ['♧', 'Looking for you', 'Matches whose preferences match your profile', Color(0xFF9476A8)],
      ],
    },
    {
      'title': 'Matches based on preferences',
      'items': [
        ['♙', 'Education preference', 'Matches based on your preferred education', Color(0xFF8D9B48)],
        ['▣', 'Professional preference', 'Matches based on your preferred profession', Color(0xFFAA6685)],
        ['♧', 'City/location preference', 'Matches based on your preferred city/location', Color(0xFF429B91)],
        ['◎', 'NRI matches', 'Matches from outside India', Color(0xFFA85C77)],
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F1F1),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(6, 6, 6, 12),
                itemCount: sections.length,
                itemBuilder: (context, index) {
                  final section = sections[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 7),
                    padding: const EdgeInsets.fromLTRB(12, 13, 10, 5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          section['title'],
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 5),
                        ...(section['items'] as List).map((item) {
                          return InkWell(
                            onTap: () {
                              Navigator.pop(context, item[1]);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 12,
                              ),
                              decoration: const BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    color: Color(0xFFF2F2F2),
                                  ),
                                ),
                              ),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 25,
                                    child: Text(
                                      item[0],
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: item[3],
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item[1],
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          item[2],
                                          style: const TextStyle(
                                            fontSize: 10,
                                            color: Colors.black87,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Icon(
                                    Icons.chevron_right,
                                    size: 21,
                                    color: Colors.black,
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Bottom close button
            Container(
              height: 58,
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF888888),
                    Color(0xFF111111),
                    Colors.black,
                  ],
                ),
              ),
              child: Center(
                child: InkWell(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    height: 32,
                    width: 32,
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white70),
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 21,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
