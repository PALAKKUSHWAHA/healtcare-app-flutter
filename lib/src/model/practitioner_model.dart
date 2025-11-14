import 'dart:convert';

import 'package:flutter/cupertino.dart';

class PractitionerModel {
  String fullName;
  String specialty;
  String professionalSummary;
  double clientRating;
  double positiveReviewPercentage;
  double overallPerformanceScore;
  double clientSatisfactionRate;
  bool isLiked;
  String profilePicture;
  String qualification;
  String practiceLocation;
  String consultationFee;

  PractitionerModel(
      {this.fullName,
      this.specialty,
      this.professionalSummary,
      this.clientRating,
      this.positiveReviewPercentage,
      this.overallPerformanceScore,
      this.clientSatisfactionRate,
      this.isLiked,
      this.profilePicture,
      this.qualification,
      this.practiceLocation,
      this.consultationFee});

  PractitionerModel copyWith({
    String fullName,
    String specialty,
    String professionalSummary,
    double clientRating,
    double positiveReviewPercentage,
    double overallPerformanceScore,
    double clientSatisfactionRate,
    bool isLiked,
    String profilePicture,
    String qualification,
    String practiceLocation,
    String consultationFee,
  }) =>
      PractitionerModel(
          fullName: fullName ?? this.fullName,
          specialty: specialty ?? this.specialty,
          professionalSummary: professionalSummary ?? this.professionalSummary,
          clientRating: clientRating ?? this.clientRating,
          positiveReviewPercentage: positiveReviewPercentage ?? this.positiveReviewPercentage,
          overallPerformanceScore: overallPerformanceScore ?? this.overallPerformanceScore,
          clientSatisfactionRate: clientSatisfactionRate ?? this.clientSatisfactionRate,
          isLiked: isLiked ?? this.isLiked,
          profilePicture: profilePicture ?? this.profilePicture,
          qualification: qualification ?? this.qualification,
          practiceLocation: practiceLocation ?? this.practiceLocation,
          consultationFee: consultationFee ?? this.consultationFee);

  factory PractitionerModel.fromRawJson(String str) =>
      PractitionerModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PractitionerModel.fromJson(Map<String, dynamic> json) => PractitionerModel(
        fullName: json["fullName"] == null ? null : json["fullName"],
        specialty: json["specialty"] == null ? null : json["specialty"],
        professionalSummary: json["professionalSummary"] == null ? null : json["professionalSummary"],
        clientRating: json["clientRating"] == null ? null : json["clientRating"].toDouble(),
        positiveReviewPercentage:
            json["positiveReviewPercentage"] == null ? null : json["positiveReviewPercentage"].toDouble(),
        overallPerformanceScore:
            json["overallPerformanceScore"] == null ? null : json["overallPerformanceScore"].toDouble(),
        clientSatisfactionRate: json["clientSatisfactionRate"] == null
            ? null
            : json["clientSatisfactionRate"].toDouble(),
        isLiked: json["isLiked"] == null ? null : json["isLiked"],
        profilePicture: json["profilePicture"] == null ? null : json["profilePicture"],
        qualification: json["qualification"] == null ? null : json["qualification"],
        practiceLocation: json["practiceLocation"] == null ? null : json["practiceLocation"],
        consultationFee: json["consultationFee"] == null ? null : json["consultationFee"],
      );

  Map<String, dynamic> toJson() => {
        "fullName": fullName == null ? null : fullName,
        "specialty": specialty == null ? null : specialty,
        "professionalSummary": professionalSummary == null ? null : professionalSummary,
        "clientRating": clientRating == null ? null : clientRating,
        "positiveReviewPercentage": positiveReviewPercentage == null ? null : positiveReviewPercentage,
        "overallPerformanceScore": overallPerformanceScore == null ? null : overallPerformanceScore,
        "clientSatisfactionRate": clientSatisfactionRate == null ? null : clientSatisfactionRate,
        "isLiked": isLiked == null ? null : isLiked,
        "profilePicture": profilePicture == null ? null : profilePicture,
        "qualification": qualification == null ? null : qualification,
        "practiceLocation": practiceLocation == null ? null : practiceLocation,
        "consultationFee": consultationFee == null ? null : consultationFee,
      };
}

