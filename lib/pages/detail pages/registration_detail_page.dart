import 'package:flutter/material.dart';
import 'package:vpn_app_ui/pages/detail%20pages/accept_reg_page.dart';
import 'package:vpn_app_ui/styles/style.dart';

class RegistrationDetailPage extends StatelessWidget {
  const RegistrationDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Style.backgroundColor,
        body: SafeArea(
            child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30),
              Text(
                'Регистрация',
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  color: Style.whiteTextColor,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Введите адрес электронной почты\n для регистрации в Aegis VPN.",
                style: TextStyle(
                  fontSize: 16,
                  color: Style.greyTextColor,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 100),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text('Электронная почта',
                    style:
                        TextStyle(color: Style.whiteTextColor, fontSize: 15)),
              ),
              TextField(
                decoration: InputDecoration(
                  labelStyle: TextStyle(color: Style.whiteTextColor),
                  hintText: 'Введите адрес эл. почты',
                  hintStyle:
                      TextStyle(color: Style.whiteTextColor.withOpacity(0.5)),
                  floatingLabelStyle: TextStyle(color: Style.whiteTextColor),
                  filled: true,
                  fillColor: Style.whiteTextColor.withOpacity(0.1),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              Spacer(),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Style.whiteTextColor,
                    side: BorderSide(),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AcceptRegPage(),
                      ),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(width: 10),
                      Text(
                        'Зарегистрироваться',
                        style: TextStyle(
                            color: Style.backgroundColor, fontSize: 18),
                      ),
                    ],
                  ),
                ),
              ),
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Назад",
                    style: TextStyle(color: Style.greyTextColor),
                  ),
                ),
              )
            ],
          ),
        )),
      ),
    );
  }
}
