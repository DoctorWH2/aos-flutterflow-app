import '/auth/supabase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'rights_management_dashboard_widget.dart'
    show RightsManagementDashboardWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class RightsManagementDashboardModel
    extends FlutterFlowModel<RightsManagementDashboardWidget> {
  ///  Local state fields for this page.

  String activeTab = 'Rights';

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for SpotifyUrlField widget.
  FocusNode? spotifyUrlFieldFocusNode;
  TextEditingController? spotifyUrlFieldTextController;
  String? Function(BuildContext, String?)?
      spotifyUrlFieldTextControllerValidator;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  ImportsRow? createdImport;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController1?.dispose();

    spotifyUrlFieldFocusNode?.dispose();
    spotifyUrlFieldTextController?.dispose();
  }
}
