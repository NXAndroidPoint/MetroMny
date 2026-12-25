import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/registration_ui.dart';
import 'registration_flow_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.white,
    body: SafeArea(
      child: Column(
        children: [
          ClipPath(
            clipper: _CurveClipper(),
            child: Container(
              height: MediaQuery.of(context).size.height * .32,
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: AppTheme.logoGradient,
              ),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: Colors.black26, blurRadius: 15, offset: Offset(0, 4)),
                    ],
                  ),
                  child: Image.asset(
                    'assets/logo.png',
                    height: 90,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            AppTheme.appName,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w900,
              color: AppTheme.navy,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 6),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              AppTheme.tagline,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.purple,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(35, 14, 35, 0),
            child: Text(
              'No. 1 & Most Trusted Matrimony Service for Divorcees',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: AppTheme.muted, height: 1.4),
            ),
          ),
          const Spacer(),
          const Text(
            'New user?',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700, color: AppTheme.ink),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 16, 28, 16),
            child: PrimaryButton(
              text: 'Create profile',
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RegistrationFlowScreen()),
              ),
            ),
          ),
          const Text(
            '────────────  or  ────────────',
            style: TextStyle(color: AppTheme.muted, fontSize: 14),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Already registered?', style: TextStyle(fontSize: 15, color: AppTheme.ink)),
              const SizedBox(width: 12),
              OutlinedButton(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Login UI can be connected next.')),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.purple,
                  side: const BorderSide(color: AppTheme.purple, width: 1.5),
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                ),
                child: const Text('Login', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 32),
        ],
      ),
    ),
  );
}

class _CurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size s) => Path()
    ..lineTo(0, s.height - 35)
    ..quadraticBezierTo(s.width * .5, s.height + 30, s.width, s.height - 35)
    ..lineTo(s.width, 0)
    ..close();

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
