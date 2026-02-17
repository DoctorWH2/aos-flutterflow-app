import '../database.dart';

class AssetActionsTable extends SupabaseTable<AssetActionsRow> {
  @override
  String get tableName => 'asset_actions';

  @override
  AssetActionsRow createRow(Map<String, dynamic> data) => AssetActionsRow(data);
}

class AssetActionsRow extends SupabaseDataRow {
  AssetActionsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AssetActionsTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String get trackId => getField<String>('track_id')!;
  set trackId(String value) => setField<String>('track_id', value);

  String? get actionType => getField<String>('action_type');
  set actionType(String? value) => setField<String>('action_type', value);

  String? get purpose => getField<String>('purpose');
  set purpose(String? value) => setField<String>('purpose', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);
}
