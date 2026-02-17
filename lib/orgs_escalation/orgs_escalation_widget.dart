import '/components/orgs_escalations_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'orgs_escalation_model.dart';
export 'orgs_escalation_model.dart';

/// Create a premium “Official Orgs & Escalation” panel centered on the page.
///
/// Layout:
///
/// Title: “Step 4 of 5: Recipient”
///
/// Subtitle: “File directly with official organizations. Choose the path that
/// matches your claim.”
///
/// Two sections with headers:
///
/// “Royalties”
///
/// “Disputes & Escalation”
///
/// Each section uses a responsive 2-column grid (Wrap) of cards. Each card
/// has: org name, 1-line description, and a primary button “Open site”.
/// Cards + URLs:
/// Royalties:
///
/// The MLC — https://www.themlc.com/
///
/// SoundExchange — https://www.soundexchange.com/
///
/// PRO Lookup (Songview) — https://www.songview.com/
///
/// Disputes/Escalation:
///
/// Copyright Claims Board (CCB) — https://www.ccb.gov/
///
/// U.S. Copyright Office — https://www.copyright.gov/
///
/// Federal Courts — https://www.uscourts.gov/
///
/// Bottom row: helper text + button “Generate Packet”.
///
/// Use existing dark theme. Keep spacing generous, rounded corners, subtle
/// borders.
class OrgsEscalationWidget extends StatefulWidget {
  const OrgsEscalationWidget({super.key});

  static String routeName = 'OrgsEscalation';
  static String routePath = 'orgsEscalation';

  @override
  State<OrgsEscalationWidget> createState() => _OrgsEscalationWidgetState();
}

class _OrgsEscalationWidgetState extends State<OrgsEscalationWidget> {
  late OrgsEscalationModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OrgsEscalationModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: wrapWithModel(
            model: _model.orgsEscalationsModel,
            updateCallback: () => safeSetState(() {}),
            child: OrgsEscalationsWidget(),
          ),
        ),
      ),
    );
  }
}
