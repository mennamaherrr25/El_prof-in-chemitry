import 'package:flutter/material.dart';
import 'package:youtube_player_test/features/home/presentation/views/home_view.dart';
import 'package:youtube_player_test/features/login/presentation/widgets/login_as_card.dart';
import 'package:youtube_player_test/placeHolder.dart';

class LoginAs extends StatelessWidget {
  const LoginAs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          //mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/playstore.png', width: 180, height: 180),
            Text(
              'البروف في الكيمياء',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
            ),
            SizedBox(height: 10),
            Text(
              'اختر نوع الحساب للدخول',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 25),
            LoginAsCard(
              image: 'assets/cap.png',
              text: 'طالب',
              subText: 'شاهد جميع الفيديوهات التعليمية',
              borderColor: Color(0xff3762C0),
              onTap: () {},
              hoverColor: Color(0xff3762C0),
            ),
            SizedBox(height: 20),
            LoginAsCard(
              image: 'assets/person (2).png',
              text: 'معلم',
              subText: 'إدارة الفيديوهات وإضافة محتوى جديد',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HoverCard()),
                );
              },
              hoverColor: Color(0xff65CD18),
              borderColor: Color(0xff65CD18),
            ),
          ],
        ),
      ),
    );
  }
}
