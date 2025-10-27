import 'package:flutter/widgets.dart';

/// Service for retrieving localized response messages.
abstract class IResponseMessageService {
  /// Initializes the service by loading message data.
  Future<void> init();

  /// Sets the default locale for retrieving messages.
  void setDefaultLocale(Locale locale);

  /// Returns the localized message for the given [code].
  ///
  /// Returns `null` if no message exists for the provided code.
  String? getMessage(String code);
}
