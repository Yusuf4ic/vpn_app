import 'package:flutter/material.dart';
import 'package:vpn_app_ui/styles/style.dart';
import 'package:vpn_app_ui/widgets/verif_code_widget.dart';

class AcceptRegPage extends StatelessWidget {
  const AcceptRegPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Style.backgroundColor,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: Column(
                children: [
                  SizedBox(height: 50),
                  Text(
                    'Подтверждение',
                    style: TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                      color: Style.whiteTextColor,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Введите 6-ти значный код, который находится\n в письме, отправленный на вашу эл. почту.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Style.greyTextColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 40),
                  const VerificationCodeScreen(),
                  Spacer(),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Style.whiteTextColor,
                        shape: RoundedRectangleBorder(
                          side: BorderSide(),
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: () {
                        // Navigator.push(
                        //     context,
                        //     MaterialPageRoute(
                        //         builder: (_) => const LoginDetailPage()));
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Продолжить',
                            style: TextStyle(
                                color: Style.backgroundColor, fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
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
                        // Navigator.push(
                        //     context,
                        //     MaterialPageRoute(
                        //         builder: (_) => const LoginDetailPage()));
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(width: 10),
                          Text(
                            'Попробовать снова',
                            style: TextStyle(
                                color: Style.whiteTextColor, fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  ),
                  TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        "Назад",
                        style: TextStyle(color: Style.greyTextColor),
                      ))
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
