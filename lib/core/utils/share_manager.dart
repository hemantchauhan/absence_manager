import 'dart:io';

import 'package:share_plus/share_plus.dart';

class AbsenceShareManager {
  static void shareICal(File file) {
    Share.shareXFiles([
      XFile(file.path),
    ], text: "Here are the absences as calendar events");
  }
}
