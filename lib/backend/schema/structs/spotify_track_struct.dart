// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SpotifyTrackStruct extends BaseStruct {
  SpotifyTrackStruct({
    String? trackTitle,
    String? albumName,
    String? artistName,
    DateTime? releaseDate,
    int? durationSec,
    String? isrc,
    DateTime? releaseYear,
    DateTime? reclaimYear,
    String? catalogAlbumTitle,
    String? isrcNormalized,
    String? duplicateKey,
  })  : _trackTitle = trackTitle,
        _albumName = albumName,
        _artistName = artistName,
        _releaseDate = releaseDate,
        _durationSec = durationSec,
        _isrc = isrc,
        _releaseYear = releaseYear,
        _reclaimYear = reclaimYear,
        _catalogAlbumTitle = catalogAlbumTitle,
        _isrcNormalized = isrcNormalized,
        _duplicateKey = duplicateKey;

  // "track_title" field.
  String? _trackTitle;
  String get trackTitle => _trackTitle ?? '';
  set trackTitle(String? val) => _trackTitle = val;

  bool hasTrackTitle() => _trackTitle != null;

  // "album_name" field.
  String? _albumName;
  String get albumName => _albumName ?? '';
  set albumName(String? val) => _albumName = val;

  bool hasAlbumName() => _albumName != null;

  // "artist_name" field.
  String? _artistName;
  String get artistName => _artistName ?? '';
  set artistName(String? val) => _artistName = val;

  bool hasArtistName() => _artistName != null;

  // "release_date" field.
  DateTime? _releaseDate;
  DateTime? get releaseDate => _releaseDate;
  set releaseDate(DateTime? val) => _releaseDate = val;

  bool hasReleaseDate() => _releaseDate != null;

  // "duration_sec" field.
  int? _durationSec;
  int get durationSec => _durationSec ?? 0;
  set durationSec(int? val) => _durationSec = val;

  void incrementDurationSec(int amount) => durationSec = durationSec + amount;

  bool hasDurationSec() => _durationSec != null;

  // "isrc" field.
  String? _isrc;
  String get isrc => _isrc ?? '';
  set isrc(String? val) => _isrc = val;

  bool hasIsrc() => _isrc != null;

  // "release_year" field.
  DateTime? _releaseYear;
  DateTime? get releaseYear => _releaseYear;
  set releaseYear(DateTime? val) => _releaseYear = val;

  bool hasReleaseYear() => _releaseYear != null;

  // "reclaim_year" field.
  DateTime? _reclaimYear;
  DateTime? get reclaimYear => _reclaimYear;
  set reclaimYear(DateTime? val) => _reclaimYear = val;

  bool hasReclaimYear() => _reclaimYear != null;

  // "catalog_album_title" field.
  String? _catalogAlbumTitle;
  String get catalogAlbumTitle => _catalogAlbumTitle ?? '';
  set catalogAlbumTitle(String? val) => _catalogAlbumTitle = val;

  bool hasCatalogAlbumTitle() => _catalogAlbumTitle != null;

  // "isrc_normalized" field.
  String? _isrcNormalized;
  String get isrcNormalized => _isrcNormalized ?? '';
  set isrcNormalized(String? val) => _isrcNormalized = val;

  bool hasIsrcNormalized() => _isrcNormalized != null;

  // "duplicate_key" field.
  String? _duplicateKey;
  String get duplicateKey => _duplicateKey ?? '';
  set duplicateKey(String? val) => _duplicateKey = val;

  bool hasDuplicateKey() => _duplicateKey != null;

  static SpotifyTrackStruct fromMap(Map<String, dynamic> data) =>
      SpotifyTrackStruct(
        trackTitle: data['track_title'] as String?,
        albumName: data['album_name'] as String?,
        artistName: data['artist_name'] as String?,
        releaseDate: data['release_date'] as DateTime?,
        durationSec: castToType<int>(data['duration_sec']),
        isrc: data['isrc'] as String?,
        releaseYear: data['release_year'] as DateTime?,
        reclaimYear: data['reclaim_year'] as DateTime?,
        catalogAlbumTitle: data['catalog_album_title'] as String?,
        isrcNormalized: data['isrc_normalized'] as String?,
        duplicateKey: data['duplicate_key'] as String?,
      );

  static SpotifyTrackStruct? maybeFromMap(dynamic data) => data is Map
      ? SpotifyTrackStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'track_title': _trackTitle,
        'album_name': _albumName,
        'artist_name': _artistName,
        'release_date': _releaseDate,
        'duration_sec': _durationSec,
        'isrc': _isrc,
        'release_year': _releaseYear,
        'reclaim_year': _reclaimYear,
        'catalog_album_title': _catalogAlbumTitle,
        'isrc_normalized': _isrcNormalized,
        'duplicate_key': _duplicateKey,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'track_title': serializeParam(
          _trackTitle,
          ParamType.String,
        ),
        'album_name': serializeParam(
          _albumName,
          ParamType.String,
        ),
        'artist_name': serializeParam(
          _artistName,
          ParamType.String,
        ),
        'release_date': serializeParam(
          _releaseDate,
          ParamType.DateTime,
        ),
        'duration_sec': serializeParam(
          _durationSec,
          ParamType.int,
        ),
        'isrc': serializeParam(
          _isrc,
          ParamType.String,
        ),
        'release_year': serializeParam(
          _releaseYear,
          ParamType.DateTime,
        ),
        'reclaim_year': serializeParam(
          _reclaimYear,
          ParamType.DateTime,
        ),
        'catalog_album_title': serializeParam(
          _catalogAlbumTitle,
          ParamType.String,
        ),
        'isrc_normalized': serializeParam(
          _isrcNormalized,
          ParamType.String,
        ),
        'duplicate_key': serializeParam(
          _duplicateKey,
          ParamType.String,
        ),
      }.withoutNulls;

  static SpotifyTrackStruct fromSerializableMap(Map<String, dynamic> data) =>
      SpotifyTrackStruct(
        trackTitle: deserializeParam(
          data['track_title'],
          ParamType.String,
          false,
        ),
        albumName: deserializeParam(
          data['album_name'],
          ParamType.String,
          false,
        ),
        artistName: deserializeParam(
          data['artist_name'],
          ParamType.String,
          false,
        ),
        releaseDate: deserializeParam(
          data['release_date'],
          ParamType.DateTime,
          false,
        ),
        durationSec: deserializeParam(
          data['duration_sec'],
          ParamType.int,
          false,
        ),
        isrc: deserializeParam(
          data['isrc'],
          ParamType.String,
          false,
        ),
        releaseYear: deserializeParam(
          data['release_year'],
          ParamType.DateTime,
          false,
        ),
        reclaimYear: deserializeParam(
          data['reclaim_year'],
          ParamType.DateTime,
          false,
        ),
        catalogAlbumTitle: deserializeParam(
          data['catalog_album_title'],
          ParamType.String,
          false,
        ),
        isrcNormalized: deserializeParam(
          data['isrc_normalized'],
          ParamType.String,
          false,
        ),
        duplicateKey: deserializeParam(
          data['duplicate_key'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'SpotifyTrackStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is SpotifyTrackStruct &&
        trackTitle == other.trackTitle &&
        albumName == other.albumName &&
        artistName == other.artistName &&
        releaseDate == other.releaseDate &&
        durationSec == other.durationSec &&
        isrc == other.isrc &&
        releaseYear == other.releaseYear &&
        reclaimYear == other.reclaimYear &&
        catalogAlbumTitle == other.catalogAlbumTitle &&
        isrcNormalized == other.isrcNormalized &&
        duplicateKey == other.duplicateKey;
  }

  @override
  int get hashCode => const ListEquality().hash([
        trackTitle,
        albumName,
        artistName,
        releaseDate,
        durationSec,
        isrc,
        releaseYear,
        reclaimYear,
        catalogAlbumTitle,
        isrcNormalized,
        duplicateKey
      ]);
}

SpotifyTrackStruct createSpotifyTrackStruct({
  String? trackTitle,
  String? albumName,
  String? artistName,
  DateTime? releaseDate,
  int? durationSec,
  String? isrc,
  DateTime? releaseYear,
  DateTime? reclaimYear,
  String? catalogAlbumTitle,
  String? isrcNormalized,
  String? duplicateKey,
}) =>
    SpotifyTrackStruct(
      trackTitle: trackTitle,
      albumName: albumName,
      artistName: artistName,
      releaseDate: releaseDate,
      durationSec: durationSec,
      isrc: isrc,
      releaseYear: releaseYear,
      reclaimYear: reclaimYear,
      catalogAlbumTitle: catalogAlbumTitle,
      isrcNormalized: isrcNormalized,
      duplicateKey: duplicateKey,
    );
