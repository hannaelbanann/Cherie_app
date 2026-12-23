import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import 'welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const WelcomeScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: wine,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.auto_awesome,
              color: blush,
              size: 42,
            ),
            const SizedBox(height: 20),
            Text(
              'CHÉRIE',
              style: GoogleFonts.playfairDisplay(
                fontSize: 48,
                color: cream,
                letterSpacing: 9,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'COLLECT YOUR MOOD',
              style: GoogleFonts.poppins(
                color: blush,
                fontSize: 10,
                letterSpacing: 4,
              ),
            ),
            const SizedBox(height: 55),
            const CircularProgressIndicator(
              color: blush,
              strokeWidth: 1.5,
            ),
          ],
        ),
      ),
    );
  }
}
