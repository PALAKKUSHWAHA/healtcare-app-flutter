import 'package:flutter/cupertino.dart';
import 'package:telehealth_platform/src/model/available.dart';
import 'package:telehealth_platform/src/model/doctor.dart';
import 'package:telehealth_platform/src/theme/url.dart';
import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

class PractitionerViewModel extends ChangeNotifier {

  Future<List<Doctor>> getAllPractitioners(String pracName, String latitude,String longitude,String specialization, String rating, String yearsOfExperience) async {
    final response =
        await http.get('${url.BASE_URL}getPractitioners?PracName=$pracName&latitude=$latitude&longitude=$longitude&Specialization=$specialization&yearsExp=$yearsOfExperience&rating=$rating');

    if (response.statusCode == 200) {
      List<Doctor> practitioners;

      Iterable list = json.decode(response.body);
      practitioners = list.map((model) => Doctor.fromJson(model)).toList();
      return practitioners;
    } else {
      throw Exception('Exception: ${response.statusCode}');
    }
  }

  Future<List<Available>> getAvailableSlots(String practitionerID) async {
    final response =
    await http.get('${url.BASE_URL}getAvailableSlots?PracId=$practitionerID');

    if (response.statusCode == 200) {
      List<Available> availableSlots;

      Iterable list = json.decode(response.body);
      availableSlots = list.map((model) => Available.fromJson(model)).toList();


      return availableSlots;
    } else {
      throw Exception('Exception: ${response.statusCode}');
    }
  }
}

