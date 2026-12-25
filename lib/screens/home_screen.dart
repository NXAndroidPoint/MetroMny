import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'matches_category_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const Color purple = AppTheme.purple;
  static const Color navy = AppTheme.navy;
  static const Color cream = Color(0xFFFAF5FF);
  bool primeSelected = false;

  void _message(String value) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(value), duration: const Duration(seconds: 2)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFFAFAFC),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _topHeader()),
          SliverToBoxAdapter(child: _taglineBanner()),
          SliverToBoxAdapter(child: _trialBanner()),
          SliverToBoxAdapter(child: _quickActions()),
          SliverToBoxAdapter(child: _trialReminder()),
          SliverToBoxAdapter(child: _assistedService()),
          SliverToBoxAdapter(child: _happyMarriages()),
          SliverToBoxAdapter(child: _otherServices()),
          SliverToBoxAdapter(child: _mandapBanner()),
          SliverToBoxAdapter(child: _adBanner()),
          SliverToBoxAdapter(child: _helpSection()),
          const SliverToBoxAdapter(child: SizedBox(height: 18)),
        ],
      ),
    );
  }

  Widget _topHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppTheme.logoGradient,
      ),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 15),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
                ),
                child: Row(
                  children: [
                    Image.asset('assets/logo.png', height: 26, fit: BoxFit.contain),
                    const SizedBox(width: 8),
                    const Text(
                      AppTheme.appName,
                      style: TextStyle(
                        color: navy,
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _modeButton('Regular', !primeSelected, () => setState(() => primeSelected = false)),
                    _modeButton('PRIME', primeSelected, () => setState(() => primeSelected = true)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const CircleAvatar(
                radius: 20,
                backgroundColor: Colors.white,
                child: Icon(Icons.person, color: purple, size: 24),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Hi, Ankit', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                    Text('Welcome back! Find your life partner', style: TextStyle(color: Colors.white70, fontSize: 11)),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => _message('Notifications'),
                icon: const Icon(Icons.notifications_none, color: Colors.white),
              ),
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MatchesCategoryScreen(),
                    ),
                  );
                },
                icon: const Icon(
                  Icons.menu,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _taglineBanner() {
    return Container(
      width: double.infinity,
      color: AppTheme.pale,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.favorite_rounded, color: purple, size: 16),
          SizedBox(width: 8),
          Text(
            AppTheme.tagline,
            style: TextStyle(
              color: purple,
              fontWeight: FontWeight.w700,
              fontSize: 13,
              fontStyle: FontStyle.italic,
            ),
          ),
          SizedBox(width: 8),
          Icon(Icons.favorite_rounded, color: purple, size: 16),
        ],
      ),
    );
  }

  Widget _modeButton(String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 80,
        padding: const EdgeInsets.symmetric(vertical: 7),
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: active ? navy : Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _trialBanner() {
    return Container(
      color: cream,
      padding: const EdgeInsets.fromLTRB(17, 16, 17, 15),
      child: Row(children: [
        Container(
          width: 55,
          height: 58,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(color: AppTheme.line),
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
          ),
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('7', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: purple)),
              Text('days', style: TextStyle(fontSize: 10, color: purple, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        const SizedBox(width: 13),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Free Trial Ends Soon!', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: navy)),
          const SizedBox(height: 4),
          const Text('Explore profiles and connect with your preferred matches.', style: TextStyle(fontSize: 11, height: 1.3, color: AppTheme.muted)),
          const SizedBox(height: 8),
          _smallPurpleButton('♛  Upgrade now', () => _message('Membership plans')),
        ])),
      ]),
    );
  }

  Widget _quickActions() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 15, 14, 18),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Explore your profile', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: navy)),
        const Text('Make the most of your membership', style: TextStyle(fontSize: 11, color: AppTheme.muted)),
        const SizedBox(height: 12),
        Row(children: [
          _quickTile(Icons.photo_camera_back_outlined, 'Add\nPhotos', () => _message('Add photos')),
          _quickTile(Icons.assignment_ind_outlined, 'Profile\nDetails', () => _message('Profile details')),
          _quickTile(Icons.favorite_border, 'Add\nInterests', () => _message('Add interests')),
        ]),
      ]),
    );
  }

  Widget _quickTile(IconData icon, String label, VoidCallback onTap) {
    return Expanded(child: GestureDetector(onTap: onTap, child: Container(
      margin: const EdgeInsets.symmetric(horizontal: 5),
      padding: const EdgeInsets.symmetric(vertical: 13),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppTheme.line), boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 5)]),
      child: Column(children: [Icon(icon, color: purple, size: 25), const SizedBox(height: 7), Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, height: 1.2, color: navy))]),
    )));
  }

  Widget _trialReminder() {
    return Container(
      color: const Color(0xFFF5EEFF),
      padding: const EdgeInsets.fromLTRB(15, 16, 15, 18),
      child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Your Free Trial', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900, color: navy)),
          const Text('Ends Soon!', style: TextStyle(fontSize: 19, color: purple, fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          const Text('Enjoy these benefits during your free trial:', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: navy)),
          const SizedBox(height: 7),
          _bullet('View and shortlist profiles'),
          _bullet('Send interests to matches'),
          _bullet('Discover compatible profiles'),
          const SizedBox(height: 10),
          _smallPurpleButton('♛  Upgrade now', () => _message('Membership plans')),
        ])),
        const SizedBox(width: 5),
        ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.network('https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=350&h=500&fit=crop', width: 105, height: 180, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const SizedBox(width: 95, height: 150, child: Icon(Icons.person, size: 70, color: purple)))),
      ]),
    );
  }

  Widget _bullet(String text) => Padding(padding: const EdgeInsets.only(bottom: 5), child: Row(children: [const Icon(Icons.check_circle, size: 14, color: purple), const SizedBox(width: 6), Expanded(child: Text(text, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: navy)))]));

  Widget _assistedService() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [navy, Color(0xFF1E1B4B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.fromLTRB(16, 18, 12, 18),
      child: Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('✺  Assisted Service', style: TextStyle(color: AppTheme.accent, fontSize: 16, fontWeight: FontWeight.w900)),
          const SizedBox(height: 7),
          const Text('Find your match 3x faster with our Matrimony Expert.', style: TextStyle(color: Colors.white, fontSize: 12, height: 1.4)),
          const SizedBox(height: 10),
          _bulletWhite('Personalised matchmaking support'),
          _bulletWhite('Dedicated relationship manager'),
          _bulletWhite('Handpicked profiles for you'),
          const SizedBox(height: 12),
          OutlinedButton(onPressed: () => _message('Assisted service details'), style: OutlinedButton.styleFrom(foregroundColor: AppTheme.accent, side: const BorderSide(color: AppTheme.accent), padding: const EdgeInsets.symmetric(horizontal: 13)), child: const Text('Know more about service', style: TextStyle(fontSize: 10))),
        ])),
        ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.network('https://images.unsplash.com/photo-1551836022-d5d88e9218df?w=300&h=420&fit=crop', width: 90, height: 170, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const SizedBox(width: 80, height: 140, child: Icon(Icons.support_agent, color: Colors.white, size: 55)))),
      ]),
    );
  }

  Widget _bulletWhite(String text) => Padding(padding: const EdgeInsets.only(bottom: 5), child: Row(children: [const Icon(Icons.check, size: 13, color: AppTheme.accent), const SizedBox(width: 5), Expanded(child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 10)))]));

  Widget _happyMarriages() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 19, 0, 17),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Stories of Happy Marriages!', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: navy)),
        const Text('Real stories. New beginnings. Beautiful journeys.', style: TextStyle(fontSize: 11, color: AppTheme.muted)),
        const SizedBox(height: 12),
        SizedBox(height: 205, child: ListView(scrollDirection: Axis.horizontal, children: [
          _storyCard('https://images.unsplash.com/photo-1519741497674-611481863552?w=500&h=350&fit=crop', 'A beautiful new beginning', 'Two hearts found their second chance.'),
          _storyCard('https://images.unsplash.com/photo-1537633552985-df8429e8048b?w=500&h=350&fit=crop', 'Together, happily ever after', 'A journey built on trust and care.'),
        ])),
        Center(child: TextButton(onPressed: () => _message('More success stories'), child: const Text('View more stories  ›', style: TextStyle(color: purple, fontSize: 12, fontWeight: FontWeight.bold)))),
      ]),
    );
  }

  Widget _storyCard(String image, String title, String subtitle) {
    return Container(width: 230, margin: const EdgeInsets.only(right: 12), padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppTheme.line), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)]), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.network(image, height: 120, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(height: 120, color: AppTheme.pale, child: const Icon(Icons.favorite, color: purple, size: 35)))),
      const SizedBox(height: 8), Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: navy)), const SizedBox(height: 4), Text(subtitle, style: const TextStyle(fontSize: 10, color: AppTheme.muted)),
    ]));
  }

  Widget _otherServices() {
    return Padding(padding: const EdgeInsets.fromLTRB(14, 5, 14, 18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('${AppTheme.appName} - Services', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: navy)),
      const SizedBox(height: 10),
      Container(padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: AppTheme.pale, borderRadius: BorderRadius.circular(15), border: Border.all(color: AppTheme.line)), child: Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Ask our expert to guide you!', style: TextStyle(color: purple, fontWeight: FontWeight.w900, fontSize: 14)),
          const SizedBox(height: 8), const Text('Get assistance with your matrimony journey and profile.', style: TextStyle(fontSize: 11, height: 1.4, color: AppTheme.ink)),
          const SizedBox(height: 10), _smallPurpleButton('Talk to us', () => _message('Contact support')),
        ])),
        const SizedBox(width: 6), const Icon(Icons.support_agent, size: 75, color: purple),
      ])),
    ]));
  }

  Widget _mandapBanner() {
    return Container(margin: const EdgeInsets.fromLTRB(14, 0, 14, 18), padding: const EdgeInsets.all(18), decoration: BoxDecoration(gradient: AppTheme.logoGradient, borderRadius: BorderRadius.circular(15)), child: Column(children: [
      const Text('Finding the perfect venue just got easier', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w900, height: 1.3)),
      const SizedBox(height: 12), const Text('✓  Explore beautiful venues\n✓  Compare trusted services\n✓  Plan your special day', style: TextStyle(color: Colors.white, fontSize: 11, height: 1.8)),
      const SizedBox(height: 13), ElevatedButton(onPressed: () => _message('Venue services'), style: ElevatedButton.styleFrom(backgroundColor: AppTheme.accent, foregroundColor: Colors.white, shape: const StadiumBorder()), child: const Text('Explore Venues')),
    ]));
  }

  Widget _adBanner() {
    return Container(margin: const EdgeInsets.fromLTRB(14, 0, 14, 20), height: 155, decoration: BoxDecoration(color: navy, borderRadius: BorderRadius.circular(12)), clipBehavior: Clip.antiAlias, child: Stack(fit: StackFit.expand, children: [
      Image.network('https://images.unsplash.com/photo-1529636798458-92182e662485?w=900&h=500&fit=crop', fit: BoxFit.cover, errorBuilder: (_, __, ___) => const ColoredBox(color: navy)),
      Container(decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.centerLeft, end: Alignment.centerRight, colors: [Color(0xCC0C1033), Color(0x22000000)]))),
      Align(alignment: Alignment.centerLeft, child: Padding(padding: const EdgeInsets.all(18), child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: const [
        Text(AppTheme.tagline, style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w900, fontStyle: FontStyle.italic)),
        SizedBox(height: 6),
        Text('Begin your beautiful new chapter.', style: TextStyle(color: Colors.white70, fontSize: 12)),
      ]))),
    ]));
  }

  Widget _helpSection() {
    return Padding(padding: const EdgeInsets.fromLTRB(18, 8, 18, 8), child: Column(children: [
      Text('Need help in using ${AppTheme.appName}?', textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: navy)),
      const SizedBox(height: 7), const Text('Our support team is happy to help you.', style: TextStyle(fontSize: 11, color: AppTheme.muted)),
      const SizedBox(height: 14), OutlinedButton(onPressed: () => _message('Help centre'), style: OutlinedButton.styleFrom(foregroundColor: purple, side: const BorderSide(color: purple, width: 1.5), shape: const StadiumBorder()), child: const Text('Contact support', style: TextStyle(fontWeight: FontWeight.bold))),
    ]));
  }

  Widget _smallPurpleButton(String title, VoidCallback onTap) => SizedBox(height: 32, child: ElevatedButton(onPressed: onTap, style: ElevatedButton.styleFrom(backgroundColor: purple, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 16), shape: const StadiumBorder(), textStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)), child: Text(title)));
}
