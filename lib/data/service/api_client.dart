import 'dart:convert';

import 'package:absence_manager/core/constants/app_assets.dart';
import 'package:absence_manager/domain/models/absences.dart';
import 'package:absence_manager/domain/models/members.dart';
import 'package:flutter/services.dart';

class ApiClient {
  Future<List<Absences>> getAbsences() async {
    final json = await _loadAsset(AppAssets.absences);
    final listJson = (json["payload"] as List).cast<Map<String, dynamic>>();

    List<Absences> absences =
        listJson.map<Absences>(Absences.fromJson).toList();
    absences.sort((a, b) {
      return a.startDate.compareTo(b.startDate);
    });

    return absences;
  }

  Future<List<Members>> getMembers() async {
    final json = await _loadAsset(AppAssets.members);
    final listJson = (json["payload"] as List).cast<Map<String, dynamic>>();
    return listJson.map<Members>(Members.fromJson).toList();
  }

  Future<Map<String, dynamic>> _loadAsset(String asset) async {
    final localData = await rootBundle.loadString(asset);
    return jsonDecode(localData);
  }
}
