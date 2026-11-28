// lib/utils/device.dart
//
// Which device SELMS is running on. Employees and IT staff can use a phone
// (the SELMS app or a phone browser); HR signs in on a laptop only. On a
// phone, IT gets a phone layout - the laptop layout is unchanged.

import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform, kIsWeb;

/// Running as the installed Android app (not in a browser).
final bool selmsPhoneApp = !kIsWeb && Platform.isAndroid;

/// On a phone or tablet: the SELMS app, or a phone browser.
final bool selmsOnPhone = selmsPhoneApp ||
    (kIsWeb && (defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS));
