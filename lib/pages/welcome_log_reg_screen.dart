import 'package:flutter/material.dart';
import 'package:vpn_app_ui/pages/log_screen.dart';
import 'package:vpn_app_ui/pages/reg_screen.dart';
import 'package:vpn_app_ui/styles/style.dart';

class WelcomeLogRegScreen extends StatelessWidget {
  const WelcomeLogRegScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Style.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 80),
              Image.network(
                'https://cdn-icons-png.flaticon.com/512/7921/7921058.png',
                width: 120,
                height: 120,
              ),
              SizedBox(height: 24),
              Text(
                'Добро пожаловать\n в Aegis VPN',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Style.whiteTextColor,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Получите безопасный и свободный интернет\nбез ограничений по скорости',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Style.greyTextColor,
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const RegistrationScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    'Создать аккаунт',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Style.whiteTextColor,
                    side: BorderSide(
                      color: const Color.fromARGB(0, 255, 255, 255),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LogScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    'Войти',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
