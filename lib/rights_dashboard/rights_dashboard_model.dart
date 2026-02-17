import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'rights_dashboard_widget.dart' show RightsDashboardWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class RightsDashboardModel extends FlutterFlowModel<RightsDashboardWidget> {
  ///  Local state fields for this page.

  SpotifyTrackStruct? selectedTrackId;
  void updateSelectedTrackIdStruct(Function(SpotifyTrackStruct) updateFn) {
    updateFn(selectedTrackId ??= SpotifyTrackStruct());
  }

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
