// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<List<TracksRow>> searchTracks(
  String? searchText,
  List<TracksRow>? allTracks,
) async {
  final text = (searchText ?? '').trim().toLowerCase();

  // If nothing typed, return full list
  if (text.isEmpty) return allTracks ?? <TracksRow>[];

  final list = allTracks ?? <TracksRow>[];

  return list.where((track) {
    final name = (track.name ?? '').toLowerCase();
    final artist = (track.primaryArtistName ?? '').toLowerCase();
    final album = (track.albumName ?? '').toLowerCase();
    return name.contains(text) || artist.contains(text) || album.contains(text);
  }).toList();
}
