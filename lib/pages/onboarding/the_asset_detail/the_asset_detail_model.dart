import '/backend/supabase/supabase.dart';
import '/components/recent_request_item_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'the_asset_detail_widget.dart' show TheAssetDetailWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TheAssetDetailModel extends FlutterFlowModel<TheAssetDetailWidget> {
  ///  State fields for stateful widgets in this page.

  // Models for RecentRequestItem dynamic component.
  late FlutterFlowDynamicModels<RecentRequestItemModel> recentRequestItemModels;

  @override
  void initState(BuildContext context) {
    recentRequestItemModels =
        FlutterFlowDynamicModels(() => RecentRequestItemModel());
  }

  @override
  void dispose() {
    recentRequestItemModels.dispose();
  }
}
