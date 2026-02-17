import '../database.dart';

class CatalogMetricsTable extends SupabaseTable<CatalogMetricsRow> {
  @override
  String get tableName => 'catalog_metrics';

  @override
  CatalogMetricsRow createRow(Map<String, dynamic> data) =>
      CatalogMetricsRow(data);
}

class CatalogMetricsRow extends SupabaseDataRow {
  CatalogMetricsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CatalogMetricsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  DateTime? get periodStart => getField<DateTime>('period_start');
  set periodStart(DateTime? value) => setField<DateTime>('period_start', value);

  DateTime? get periodEnd => getField<DateTime>('period_end');
  set periodEnd(DateTime? value) => setField<DateTime>('period_end', value);

  double get top3Share => getField<double>('top3_share')!;
  set top3Share(double value) => setField<double>('top3_share', value);

  double get topPlatformShare => getField<double>('top_platform_share')!;
  set topPlatformShare(double value) =>
      setField<double>('top_platform_share', value);

  int? get daysSinceRelease => getField<int>('days_since_release');
  set daysSinceRelease(int? value) =>
      setField<int>('days_since_release', value);

  String get trend => getField<String>('trend')!;
  set trend(String value) => setField<String>('trend', value);
}
