import '../database.dart';

class ImportsTable extends SupabaseTable<ImportsRow> {
  @override
  String get tableName => 'imports';

  @override
  ImportsRow createRow(Map<String, dynamic> data) => ImportsRow(data);
}

class ImportsRow extends SupabaseDataRow {
  ImportsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ImportsTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get sourceUrl => getField<String>('source_url');
  set sourceUrl(String? value) => setField<String>('source_url', value);

  String? get sourceType => getField<String>('source_type');
  set sourceType(String? value) => setField<String>('source_type', value);

  String get status => getField<String>('status')!;
  set status(String value) => setField<String>('status', value);

  String? get errorMessage => getField<String>('error_message');
  set errorMessage(String? value) => setField<String>('error_message', value);
}
