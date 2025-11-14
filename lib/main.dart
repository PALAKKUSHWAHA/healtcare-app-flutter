import 'package:flutter/material.dart';
import 'package:telehealth_platform/src/config/route.dart';
import 'package:telehealth_platform/src/model/appointment_model.dart';
import 'package:telehealth_platform/src/viewModel/appointment_view_model.dart';
import 'package:telehealth_platform/src/viewModel/auth_view_model.dart';
import 'package:telehealth_platform/src/viewModel/doctor_view_model.dart';
import 'package:telehealth_platform/src/theme/theme.dart';
import 'package:telehealth_platform/src/viewModel/eshop_view_model.dart';
import 'package:telehealth_platform/src/viewModel/lab_test_view_model.dart';
import 'package:telehealth_platform/src/viewModel/patient_appointment_View_model.dart';
import 'package:telehealth_platform/src/viewModel/service_view_model.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(
        create: (context) => PractitionerViewModel(),
      ),
      ChangeNotifierProvider(
        create: (context) => AuthViewModel(),
      ),
      ChangeNotifierProvider(
        create: (context) => ServiceViewModel(),
      ),
      ChangeNotifierProvider(
        create: (context) => AppointmentViewModel(),
      ),
      ChangeNotifierProvider(
        create: (context) => LabTestViewModel(),
      ),
      ChangeNotifierProvider(
        create: (context) => EShopViewModel(),
      ),
      ChangeNotifierProvider(
        create: (context) => PatientAppointmentViewModel(),
      ),
    ],
    child: TelehealthApp(),
  ));
}

class TelehealthApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Telehealth Platform',
      theme: AppTheme.lightTheme,
      routes: Routes.getRoute(),
      onGenerateRoute: (settings) => Routes.onGenerateRoute(settings),
      debugShowCheckedModeBanner: false,
      initialRoute: "SplashPage",
    );
  }
}

