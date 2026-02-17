import '../database.dart';

class AiInsightsTable extends SupabaseTable<AiInsightsRow> {
  @override
  String get tableName => 'ai_insights';

  @override
  AiInsightsRow createRow(Map<String, dynamic> data) => AiInsightsRow(data);
}

class AiInsightsRow extends SupabaseDataRow {
  AiInsightsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AiInsightsTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String get userId => getField<String>('user_id')!;
  set userId(String value) => setField<String>('user_id', value);

  dynamic? get signals => getField<dynamic>('signals');
  set signals(dynamic? value) => setField<dynamic>('signals', value);

  String? get summary => getField<String>('summary');
  set summary(String? value) => setField<String>('summary', value);

  dynamic? get nextMoves => getField<dynamic>('next_moves');
  set nextMoves(dynamic? value) => setField<dynamic>('next_moves', value);

  String? get model => getField<String>('model');
  set model(String? value) => setField<String>('model', value);

  int? get metricsId => getField<int>('metrics_id');
  set metricsId(int? value) => setField<int>('metrics_id', value);
}
