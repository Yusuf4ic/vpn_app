import 'package:flutter/material.dart';
import 'package:vpn_app_ui/pages/welcome_log_reg_screen.dart';
import 'package:vpn_app_ui/styles/style.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const WelcomeLogRegScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Style.backgroundColor,
      body: Center(
        child: Column(
          children: [
            SizedBox(
              height: 140,
            ),
            Column(
              children: [
                Container(
                  child: Image.network(
                    'https://cdn-icons-png.flaticon.com/512/7921/7921058.png',
                    width: 150,
                    height: 150,
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  'AegisVPN',
                  style: TextStyle(fontSize: 34, color: Style.whiteTextColor),
                ),
              ],
            ),
            Spacer(),
            Text(
              'Ваш личный VPN.',
              style: TextStyle(color: Style.whiteTextColor, fontSize: 18),
            ),
            SizedBox(
              height: 35,
            )
          ],
        ),
      ),
    );
  }
}
