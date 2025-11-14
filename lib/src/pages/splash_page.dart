import 'package:flutter/material.dart';
import 'package:telehealth_platform/src/pages/bottomNavigation/dashboard_screen.dart';
import 'package:telehealth_platform/src/pages/bottomNavigation/doctor_dashboard_screen.dart';
import 'package:telehealth_platform/src/pages/login_page.dart';
import 'package:telehealth_platform/src/theme/light_color.dart';
import 'package:telehealth_platform/src/theme/text_styles.dart';
import 'package:telehealth_platform/src/theme/extention.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashPage extends StatefulWidget {
  SplashPage({Key key}) : super(key: key);

  @override
  _SplashPageState createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  var userId;
  var accountType;

  @override
  void initState() {
    loadUserProfile();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: <Widget>[
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/doctor_face.jpg"),
                fit: BoxFit.fill,
              ),
            ),
          ),
          Positioned.fill(
            child: Opacity(
              opacity: .6,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [
                        ColorResources.themered,
                        ColorResources.themered.withOpacity(0.5)
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      tileMode: TileMode.mirror,
                      stops: [.5, 6]),
                ),
              ),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Expanded(
                flex: 2,
                child: SizedBox(),
              ),
              Image.asset(
                "assets/heartbeat.png",
                color: Colors.white,
                height: 100,
              ),
              Text(
                "Connect with Care",
                style: TextStyles.h1Style.white,
              ),
              Text(
                "Your Telehealth Gateway",
                style: TextStyles.bodySm.white.bold,
              ),
              Expanded(
                flex: 7,
                child: SizedBox(),
              ),
            ],
          ).alignTopCenter,
        ],
      ),
    );
  }

  void loadUserProfile() async {
    SharedPreferences userProfile = await SharedPreferences.getInstance();
    setState(() {
      userId = userProfile.getString('id');
      accountType = userProfile.getString('userType');
    });
    Future.delayed(Duration(seconds: 2)).then((_) {
      if (userId != null) {
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (_) => accountType == 'Patient'
                    ? DashboardScreen()
                    : DoctorDashboardScreen()));
      } else {
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (_) => LoginPage()));
      }
    });
  }
}

