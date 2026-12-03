import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import 'resume_downloader_web.dart'
    if (dart.library.io) 'resume_downloader_stub.dart' as platform_downloader;

/// Utility class to handle cross-platform PDF resume downloads.
/// Downloads 'assets/files/naveen_resume.pdf' directly as 'Naveen_Kumar_Resume.pdf'.
class ResumeDownloader {
  ResumeDownloader._();

  static const String pdfAssetPath = 'assets/files/naveen_resume.pdf';
  static const String downloadFileName = 'Naveen_Kumar_Resume.pdf';

  static Future<bool> downloadResume() async {
    try {
      if (kIsWeb) {
        return await platform_downloader.downloadWebResume(
          pdfAssetPath,
          downloadFileName,
        );
      } else {
        final Uri uri = Uri.parse(pdfAssetPath);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
          return true;
        }
        return false;
      }
    } catch (e) {
      debugPrint('Error downloading resume: $e');
      return false;
    }
  }
}
