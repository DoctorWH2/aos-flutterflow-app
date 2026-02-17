import 'dart:convert';
import 'dart:typed_data';
import '../schema/structs/index.dart';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class GetSpotifyImportCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'GetSpotifyImport',
      apiUrl: 'https://artistos.replit.app/api/import/spotify',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List? tracks(dynamic response) => getJsonField(
        response,
        r'''$''',
        true,
      ) as List?;
}

class RunSpotifyImportCall {
  static Future<ApiCallResponse> call({
    String? spotifyUrl = '',
    String? userId = '',
    String? authKey = 'aos_live_secret_key_2026',
  }) async {
    final ffApiRequestBody = '''
{
  "spotify_url": "https://open.spotify.com/track/4cC...",
  "user_id": "9fd14589-af95-47a4-8b15-908ffe75f7bc"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'RunSpotifyImport',
      apiUrl: '/api/import/spotify',
      callType: ApiCallType.POST,
      headers: {
        'Key': 'Content-Type',
        'Value': 'application/json',
        'Key': 'X-AOS-API-KEY',
        'Value': '{{authKey}}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ImportSpotifyCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
    String? importId = '',
  }) async {
    final ffApiRequestBody = '''
{ "import_id": "[import_id]" }''';
    return ApiManager.instance.makeApiCall(
      callName: 'ImportSpotify',
      apiUrl:
          'https://YOUR_PROJECT_REF.supabase.co/functions/v1/import_spotify',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
