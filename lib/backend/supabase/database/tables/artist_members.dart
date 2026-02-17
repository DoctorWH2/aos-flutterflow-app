import '../database.dart';

class ArtistMembersTable extends SupabaseTable<ArtistMembersRow> {
  @override
  String get tableName => 'artist_members';

  @override
  ArtistMembersRow createRow(Map<String, dynamic> data) =>
      ArtistMembersRow(data);
}

class ArtistMembersRow extends SupabaseDataRow {
  ArtistMembersRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ArtistMembersTable();

  String get artistId => getField<String>('artist_id')!;
  set artistId(String value) => setField<String>('artist_id', value);

  String get userId => getField<String>('user_id')!;
  set userId(String value) => setField<String>('user_id', value);

  String get role => getField<String>('role')!;
  set role(String value) => setField<String>('role', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);
}
