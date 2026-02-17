import '../database.dart';

class TracksTable extends SupabaseTable<TracksRow> {
  @override
  String get tableName => 'tracks';

  @override
  TracksRow createRow(Map<String, dynamic> data) => TracksRow(data);
}

class TracksRow extends SupabaseDataRow {
  TracksRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TracksTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String get userId => getField<String>('user_id')!;
  set userId(String value) => setField<String>('user_id', value);

  String? get importId => getField<String>('import_id');
  set importId(String? value) => setField<String>('import_id', value);

  String? get spotifyTrackId => getField<String>('spotify_track_id');
  set spotifyTrackId(String? value) =>
      setField<String>('spotify_track_id', value);

  int? get durationMs => getField<int>('duration_ms');
  set durationMs(int? value) => setField<int>('duration_ms', value);

  String? get imageUrl => getField<String>('image_url');
  set imageUrl(String? value) => setField<String>('image_url', value);

  String? get albumName => getField<String>('album_name');
  set albumName(String? value) => setField<String>('album_name', value);

  String? get primaryArtistName => getField<String>('primary_artist_name');
  set primaryArtistName(String? value) =>
      setField<String>('primary_artist_name', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get rightsStatus => getField<String>('rights_status');
  set rightsStatus(String? value) => setField<String>('rights_status', value);

  String? get artistId => getField<String>('artist_id');
  set artistId(String? value) => setField<String>('artist_id', value);
}
