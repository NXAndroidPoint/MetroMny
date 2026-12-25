import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class UpgradeScreen extends StatefulWidget {
  const UpgradeScreen({super.key});

  @override
  State<UpgradeScreen> createState() => _UpgradeScreenState();
}

class _UpgradeScreenState extends State<UpgradeScreen> {
  int selectedPlan = 0;

  static const Color purple = AppTheme.purple;
  static const Color navy = AppTheme.navy;

  final plans = [
    {
      'name': 'Gold',
      'duration': '3 Months',
      'oldPrice': '₹5,500',
      'price': '₹2,750',
      'monthly': '₹917 per month',
      'discount': '50% OFF!',
    },
    {
      'name': 'Prime Gold',
      'duration': '3 Months',
      'oldPrice': '₹7,500',
      'price': '₹3,750',
      'monthly': '₹1,250 per month',
      'discount': '50% OFF!',
    },
    {
      'name': 'Till U Marry',
      'duration': 'Unlimited',
      'oldPrice': '₹12,000',
      'price': '₹3,840',
      'monthly': 'One time payment',
      'discount': '68% OFF',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final plan = plans[selectedPlan];

    return Scaffold(
      backgroundColor: const Color(0xFFFAF5FF),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _offerBanner(),
              const SizedBox(height: 25),
              _planSelector(),
              const SizedBox(height: 25),
              _planCard(plan),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  plans.length,
                  (index) => Container(
                    margin: const EdgeInsets.all(4),
                    width: selectedPlan == index ? 25 : 9,
                    height: 9,
                    decoration: BoxDecoration(
                      color: selectedPlan == index
                          ? purple
                          : AppTheme.line,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.arrow_forward_ios, size: 14),
                label: const Text('View All Packages'),
                style: TextButton.styleFrom(
                  foregroundColor: purple,
                ),
              ),
              const SizedBox(height: 30),
              const Divider(),
              const SizedBox(height: 20),
              const Text(
                'Need any help in making payment?',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: navy),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _contactButton(Icons.chat_bubble_outline, 'Chat with us'),
                  const SizedBox(width: 12),
                  _contactButton(Icons.call_outlined, 'Call us'),
                ],
              ),
              const SizedBox(height: 35),
              const Text(
                'Note: 21 Days money back guarantee Terms & Conditions applied.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11, color: AppTheme.muted),
              ),
              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }

  Widget _offerBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 28),
      decoration: const BoxDecoration(
        gradient: AppTheme.logoGradient,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(25),
        ),
      ),
      child: Column(
        children: const [
          Text(
            '🎉  EXCLUSIVELY FOR YOU',
            style: TextStyle(
              color: AppTheme.accent,
              fontWeight: FontWeight.bold,
              fontSize: 16,
              letterSpacing: 0.5,
            ),
          ),
          SizedBox(height: 14),
          Text(
            '2X Benefits. Same Price.',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 23,
            ),
          ),
          SizedBox(height: 12),
          Text(
            'Save up to 68%  +  21 Days Money Back Guarantee!',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white70,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _planSelector() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: List.generate(plans.length, (index) {
          final selected = selectedPlan == index;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => selectedPlan = index),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: selected ? purple : Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: selected ? purple : AppTheme.line),
                ),
                child: Column(
                  children: [
                    Text(
                      plans[index]['name']!,
                      style: TextStyle(
                        color: selected ? Colors.white : navy,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      plans[index]['duration']!,
                      style: TextStyle(
                        color: selected ? Colors.white70 : AppTheme.muted,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _planCard(Map<String, String> plan) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 35),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: AppTheme.line, width: 2),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Column(
        children: [
          Text(
            plan['name']!,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 20,
              color: navy,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            plan['discount']!,
            style: const TextStyle(
              color: AppTheme.accent,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            plan['oldPrice']!,
            style: const TextStyle(
              fontSize: 17,
              color: Colors.grey,
              decoration: TextDecoration.lineThrough,
            ),
          ),
          Text(
            plan['price']!,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w900,
              color: purple,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 7,
            ),
            decoration: BoxDecoration(
              color: AppTheme.pale,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              plan['monthly']!,
              style: const TextStyle(fontWeight: FontWeight.w700, color: purple),
            ),
          ),
          const SizedBox(height: 22),
          _benefit('Valid for ${plan['duration']}'),
          _benefit('View 50 Phone Nos*'),
          _benefit('Send unlimited messages'),
          _benefit('Unlimited Horoscope views'),
          _benefit('View verified profiles with photos'),
          const SizedBox(height: 25),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Payment gateway not connected yet'),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: purple,
                foregroundColor: Colors.white,
                shape: const StadiumBorder(),
              ),
              child: const Text(
                'Pay Now',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _benefit(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: purple, size: 19),
          const SizedBox(width: 10),
          Expanded(
            child: Text(title, style: const TextStyle(fontSize: 13, color: navy)),
          ),
        ],
      ),
    );
  }

  Widget _contactButton(IconData icon, String title) {
    return OutlinedButton.icon(
      onPressed: () {},
      icon: Icon(icon, size: 17),
      label: Text(title),
      style: OutlinedButton.styleFrom(
        foregroundColor: navy,
        side: const BorderSide(color: AppTheme.line),
        shape: const StadiumBorder(),
      ),
    );
  }
}
