import 'package:flutter/material.dart';
import 'package:vpn_app_ui/animation/anim_screen.dart';
import 'package:vpn_app_ui/pages/detail%20pages/login_detail_page.dart';
import 'package:vpn_app_ui/styles/style.dart';

class LogScreen extends StatelessWidget {
  const LogScreen({super.key});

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
              const SizedBox(height: 160),
              AnimatedTopArc(),
              Text(
                'Вход в аккаунт',
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  color: Style.whiteTextColor,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'Войдите в аккаунт любым удобным\n для вас методом, доступным ниже.',
                style: TextStyle(
                  fontSize: 16,
                  color: Style.greyTextColor,
                ),
                textAlign: TextAlign.center,
              ),

              const Spacer(),

              // EMAIL
              SizedBox(
                width: double.infinity,
                height: 56,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Style.whiteTextColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const LoginDetailPage()));
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/icons/Gmail_icon_(2020).svg.png',
                          width: 24, height: 24),
                      SizedBox(width: 10),
                      Text(
                        'Войти с E-Mail',
                        style: TextStyle(
                            color: Style.backgroundColor, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 3),

              // TELEGRAMMmmm

              SizedBox(
                width: double.infinity,
                height: 56,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Style.greyBottonColor,
                    side: BorderSide(),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    // переход на email
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/icons/Telegram - Original.png'),
                      SizedBox(width: 10),
                      Text(
                        'Telegram',
                        style: TextStyle(
                            color: Style.whiteTextColor, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 3),

              // APPLE
              Row(
                children: [
                  SizedBox(
                    width: 178,
                    height: 56,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Style.greyBottonColor,
                        side: BorderSide(),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: () {},
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('assets/icons/Apple - Original.png'),
                          SizedBox(width: 10),
                          Text(
                            'Apple',
                            style: TextStyle(
                                color: Style.whiteTextColor, fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 3,
                  ),
                  SizedBox(
                    width: 178,
                    height: 56,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Style.greyBottonColor,
                        side: BorderSide(),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: () {},
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('assets/icons/Google - Original.png'),
                          SizedBox(width: 10),
                          Text(
                            'Google',
                            style: TextStyle(
                                color: Style.whiteTextColor, fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  'Назад',
                  style: TextStyle(color: Style.greyTextColor),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
