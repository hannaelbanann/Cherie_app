import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import 'main_screen.dart';

class AuthScreen extends StatefulWidget {
  final bool isLogin;

  const AuthScreen({
    super.key,
    required this.isLogin,
  });

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscurePassword = true;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void continueToApp() {
    if (!widget.isLogin && nameController.text.trim().isEmpty) {
      showError('Please enter your name.');
      return;
    }

    if (emailController.text.trim().isEmpty) {
      showError('Please enter a username or email.');
      return;
    }

    if (passwordController.text.isEmpty) {
      showError('Please enter a password.');
      return;
    }

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const MainScreen(),
      ),
          (route) => false,
    );
  }

  void showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: burgundy,
      ),
    );
  }

  Widget inputField({
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    bool password = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: password && obscurePassword,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, color: burgundy),
        suffixIcon: password
            ? IconButton(
          onPressed: () {
            setState(() {
              obscurePassword = !obscurePassword;
            });
          },
          icon: Icon(
            obscurePassword
                ? Icons.visibility_off
                : Icons.visibility,
            color: muted,
          ),
        )
            : null,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: cream,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: burgundy),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'CHÉRIE',
          style: GoogleFonts.playfairDisplay(
            color: burgundy,
            letterSpacing: 3,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 35),
              Text(
                widget.isLogin ? 'Welcome back ♡' : 'Join our world ♡',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 33,
                  color: wine,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                widget.isLogin
                    ? 'Your inspiration is waiting for you.'
                    : 'Create your little corner of inspiration.',
                style: const TextStyle(
                  color: muted,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 35),

              if (!widget.isLogin) ...[
                const Text('YOUR NAME'),
                const SizedBox(height: 9),
                inputField(
                  hint: 'Enter your name',
                  icon: Icons.person_outline,
                  controller: nameController,
                ),
                const SizedBox(height: 20),
              ],

              const Text('USERNAME / EMAIL'),
              const SizedBox(height: 9),
              inputField(
                hint: 'Anything you like',
                icon: Icons.alternate_email,
                controller: emailController,
              ),
              const SizedBox(height: 20),

              const Text('PASSWORD'),
              const SizedBox(height: 9),
              inputField(
                hint: 'Enter any password',
                icon: Icons.lock_outline,
                controller: passwordController,
                password: true,
              ),

              const SizedBox(height: 15),
              const Text(
                'Demo mode: use any information. No real account is created.',
                style: TextStyle(
                  color: muted,
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: continueToApp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: burgundy,
                    foregroundColor: cream,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    widget.isLogin ? 'LOG IN' : 'CREATE ACCOUNT',
                    style: const TextStyle(
                      letterSpacing: 2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 22),
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AuthScreen(
                          isLogin: !widget.isLogin,
                        ),
                      ),
                    );
                  },
                  child: Text(
                    widget.isLogin
                        ? "Don't have an account? Sign up"
                        : 'Already have an account? Log in',
                    style: const TextStyle(color: burgundy),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
