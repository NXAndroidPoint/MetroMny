import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/registration_ui.dart';
import 'main_navigation.dart';

class CompletionScreen extends StatelessWidget {
  const CompletionScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Center(child: Padding(padding: const EdgeInsets.all(28), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Icon(Icons.check_circle, color: AppTheme.purple, size: 145),
      const SizedBox(height: 35),
      const Text('Congratulations! Your profile has been created!', textAlign: TextAlign.center, style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: AppTheme.navy)),
      const SizedBox(height: 18),
      const Text('Just a few more details to complete! Add them to make your profile better and find your perfect match faster.', textAlign: TextAlign.center, style: TextStyle(fontSize: 16, height: 1.5, color: AppTheme.muted)),
      const SizedBox(height: 45),
      PrimaryButton(text: 'Continue', onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileExtrasScreen()))),
    ])))),
  );
}

class ProfileExtrasScreen extends StatefulWidget {
  const ProfileExtrasScreen({super.key});
  @override
  State<ProfileExtrasScreen> createState() => _ProfileExtrasScreenState();
}
class _ProfileExtrasScreenState extends State<ProfileExtrasScreen> {
  int page = 0;
  String food = 'Vegetarian', time = 'Not sure';
  final selected = <String>{'Art/Handicraft','Film Songs','Adventure Sports','Punjabi'};
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(['Add your photos','Verify with a selfie','Select your interests','Add horoscope details','Select eating habit','Membership plans'][page], style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.navy))),
    body: SafeArea(child: Padding(padding: const EdgeInsets.all(22), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(child: SingleChildScrollView(child: _extraBody())),
      if (page == 0) PrimaryButton(text: 'Upload from gallery', onPressed: () => setState(() => page = 1)),
      if (page == 1) PrimaryButton(text: 'Verify with a live selfie', onPressed: () => setState(() => page = 2)),
      if (page == 2 || page == 3 || page == 4) PrimaryButton(text: 'Submit', onPressed: () => setState(() => page++)),
      if (page == 5) PrimaryButton(text: 'Go to Dashboard', onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const MainNavigation()), (route) => false)),
      if (page < 5) Center(child: TextButton(onPressed: () => setState(() => page++), child: const Text('I will do this later  ›', style: TextStyle(color: AppTheme.purple, fontWeight: FontWeight.bold)))),
    ]))),
  );
  Widget _extraBody() {
    switch (page) {
      case 0:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
          Icon(Icons.add_a_photo_outlined, color: AppTheme.purple, size: 100), SizedBox(height: 25),
          Text('Add photo for better responses', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: AppTheme.navy)),
          SizedBox(height: 28), Text('Benefits of adding photo', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.navy)),
          SizedBox(height: 18), Text('✓  90% members prefer to contact only profiles with photo\n\n✓  More profile views and responses\n\n✓  You can protect your photos with privacy settings', style: TextStyle(fontSize: 16, height: 1.5, color: AppTheme.ink)),
        ]);
      case 1:
        return Column(children: const [SizedBox(height: 40), Icon(Icons.verified_user_outlined, size: 125, color: AppTheme.navy), SizedBox(height: 25), Text('Verify with a selfie', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: AppTheme.navy)), SizedBox(height: 18), Text('To enhance the security of our platform and ensure a safer user experience, add a profile photo and verify with a selfie.', textAlign: TextAlign.center, style: TextStyle(fontSize: 16, height: 1.5, color: AppTheme.muted)), SizedBox(height: 30), Text('Note: Complete selfie verification to view matches.', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.muted))]);
      case 2:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Select your interests', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.navy)), const SizedBox(height: 25),
          const Text('Hobbies & Interests', style: TextStyle(fontWeight: FontWeight.w600, color: AppTheme.navy)), const SizedBox(height: 12),
          MultiChoiceChips(items: const ['Art/Handicraft','Cooking','Dancing','Gardening','Nature','Painting','Pets','Photography','Reading','Travelling'], selected: selected, onChanged: (v) => setState(() { selected..clear()..addAll(v); })),
          const SizedBox(height: 25), const Text('Music, Sports & Favourite Cuisine', style: TextStyle(fontWeight: FontWeight.w600, color: AppTheme.navy)), const SizedBox(height: 12),
          MultiChoiceChips(items: const ['Film Songs','Indian Classical Music','Western Music','Adventure Sports','Badminton','Cricket','Arabic','Bengali','Chinese','Gujarati','Italian','Punjabi','South Indian'], selected: selected, onChanged: (v) => setState(() { selected..clear()..addAll(v); })),
        ]);
      case 3:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Icon(Icons.public, size: 85, color: AppTheme.purple), const SizedBox(height: 20),
          const Text('Add horoscope details', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: AppTheme.navy)), const SizedBox(height: 25),
          const FormFieldBox(label: 'Date of birth', hint: '17-Nov-1998'), const SizedBox(height: 18),
          SelectBox(label: 'Time of birth', value: time, options: const ['Not sure','06:00 AM','09:00 AM','11:03 AM','02:00 PM','06:00 PM'], onChanged: (v) => setState(() => time = v)),
          const SizedBox(height: 18), const FormFieldBox(label: 'Country of birth', hint: 'India'),
          const SizedBox(height: 18), const FormFieldBox(label: 'State of birth', hint: 'Delhi'),
          const SizedBox(height: 18), const FormFieldBox(label: 'City of birth', hint: 'Delhi'),
        ]);
      case 4:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Icon(Icons.restaurant, size: 85, color: AppTheme.purple), const SizedBox(height: 20),
          const Text('Select eating habit', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: AppTheme.navy)), const SizedBox(height: 25),
          ChoiceChips(items: const ['Vegetarian','Non-Vegetarian','Eggetarian'], selected: food, onSelected: (v) => setState(() => food = v)),
        ]);
      default:
        return Column(children: const [
          SizedBox(height: 20), Text('Choose your membership', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: AppTheme.navy)),
          SizedBox(height: 25), Card(child: Padding(padding: EdgeInsets.all(22), child: Column(children: [Text('Gold · 3 Months', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.purple)), SizedBox(height: 15), Text('₹ 2,750', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppTheme.navy)), Text('View phone numbers · Send messages · Horoscope views'), SizedBox(height: 20), Text('Demo membership UI — payment not connected')]))),
          SizedBox(height: 18), Text('7-day free trial available in this demo UI.', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.muted)),
        ]);
    }
  }
}
