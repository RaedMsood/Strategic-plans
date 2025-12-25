// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "badGateway": MessageLookupByLibrary.simpleMessage("Bad gateway"),
    "badGateway2": MessageLookupByLibrary.simpleMessage(
      "Please try again shortly",
    ),
    "cannotReachServer": MessageLookupByLibrary.simpleMessage(
      "Unable to reach the server",
    ),
    "checkInternetOrServiceUrl": MessageLookupByLibrary.simpleMessage(
      "Check your internet connection or service URL",
    ),
    "gatewayTimeout": MessageLookupByLibrary.simpleMessage("Gateway timeout"),
    "gatewayTimeout2": MessageLookupByLibrary.simpleMessage(
      "Check your internet connection or try again later",
    ),
    "httpVersionNotSupported": MessageLookupByLibrary.simpleMessage(
      "HTTP version not supported",
    ),
    "httpVersionNotSupported2": MessageLookupByLibrary.simpleMessage(
      "Please update the app to the latest version",
    ),
    "internalServerError": MessageLookupByLibrary.simpleMessage(
      "Internal server error",
    ),
    "internalServerError2": MessageLookupByLibrary.simpleMessage(
      "Please try again later or contact support",
    ),
    "invalidApiUrl": MessageLookupByLibrary.simpleMessage(
      "Invalid service URL",
    ),
    "invalidApiUrl2": MessageLookupByLibrary.simpleMessage(
      "Check the server address (Base URL) and try again",
    ),
    "network": MessageLookupByLibrary.simpleMessage(
      "Sorry, no internet connection",
    ),
    "network2": MessageLookupByLibrary.simpleMessage(
      "Check your internet connection",
    ),
    "notImplemented": MessageLookupByLibrary.simpleMessage(
      "Feature not supported on the server",
    ),
    "notImplemented2": MessageLookupByLibrary.simpleMessage(
      "Make sure the app is updated or contact support",
    ),
    "pleaseTryAgain": MessageLookupByLibrary.simpleMessage("Please try again"),
    "receiveTimeout": MessageLookupByLibrary.simpleMessage(
      "Receiving data timed out",
    ),
    "receiveTimeout2": MessageLookupByLibrary.simpleMessage(
      "Please try again later or reduce the data size",
    ),
    "requestCancelled": MessageLookupByLibrary.simpleMessage(
      "Request was cancelled",
    ),
    "requestCancelled2": MessageLookupByLibrary.simpleMessage(
      "Retry if the cancellation was unintentional",
    ),
    "sendTimeout": MessageLookupByLibrary.simpleMessage(
      "Sending data timed out",
    ),
    "sendTimeout2": MessageLookupByLibrary.simpleMessage(
      "Check your connection and try again",
    ),
    "serviceUnavailable": MessageLookupByLibrary.simpleMessage(
      "Service unavailable",
    ),
    "serviceUnavailable2": MessageLookupByLibrary.simpleMessage(
      "Please try again later",
    ),
    "somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "Something went wrong",
    ),
    "sslError": MessageLookupByLibrary.simpleMessage("SSL certificate error"),
    "sslError2": MessageLookupByLibrary.simpleMessage(
      "Ensure your certificate is configured or try again later",
    ),
    "timeout": MessageLookupByLibrary.simpleMessage(
      "Sorry, there is an internet issue",
    ),
  };
}
