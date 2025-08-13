import 'dart:convert';

import 'package:absence_manager/core/constants/app_assets.dart';
import 'package:absence_manager/domain/models/absences.dart';
import 'package:absence_manager/domain/models/members.dart';
import 'package:flutter/services.dart';

class ApiClient {
  Future<List<Absences>> getAbsences() async {
    final json = await _loadAsset(AppAssets.absences);
    return json.map<Absences>(Absences.fromJson).toList();
  }

  Future<List<Members>> getMembers() async {
    final json = await _loadAsset(AppAssets.members);
    return json.map<Members>(Members.fromJson).toList();
  }

  Future<List<Map<String, dynamic>>> _loadAsset(String asset) async {
    final localData = await rootBundle.loadString(asset);
    return (jsonDecode(localData) as List).cast<Map<String, dynamic>>();
  }
}
