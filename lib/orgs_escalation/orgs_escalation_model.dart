import '/components/orgs_escalations_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'orgs_escalation_widget.dart' show OrgsEscalationWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class OrgsEscalationModel extends FlutterFlowModel<OrgsEscalationWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for OrgsEscalations component.
  late OrgsEscalationsModel orgsEscalationsModel;

  @override
  void initState(BuildContext context) {
    orgsEscalationsModel = createModel(context, () => OrgsEscalationsModel());
  }

  @override
  void dispose() {
    orgsEscalationsModel.dispose();
  }
}
