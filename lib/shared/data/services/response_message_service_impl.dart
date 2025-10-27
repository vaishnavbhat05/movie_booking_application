import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:movie_booking/shared/domain/service/response_message_service.dart';

/// Implementation of [IResponseMessageService] to provide localized
/// response messages based on error codes.
class ResponseMessageServiceImpl implements IResponseMessageService {
  /// Factory constructor to get the singleton instance.
  factory ResponseMessageServiceImpl() => _instance;

  ResponseMessageServiceImpl._internal();
  late Map<String, dynamic> _messages;
  Locale _defaultLocale = const Locale('en', 'US');

  static final ResponseMessageServiceImpl _instance =
      ResponseMessageServiceImpl._internal();

  @override
  Future<void> init() async {
    final jsonString = await rootBundle.loadString(
      'assets/error_codes/response_messages.json',
    );
    _messages = json.decode(jsonString);
  }

  @override
  void setDefaultLocale(Locale locale) {
    _defaultLocale = locale;
  }

  @override
  String? getMessage(String code) {
    final data = _messages[code];
    if (data == null) return null;
    return data[_defaultLocale.languageCode] ?? data['en'];
  }
}
