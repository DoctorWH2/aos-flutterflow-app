import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:async';
import 'dart:ui';
import 'claim_builder_wizard_widget.dart' show ClaimBuilderWizardWidget;
import 'package:smooth_page_indicator/smooth_page_indicator.dart'
    as smooth_page_indicator;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ClaimBuilderWizardModel
    extends FlutterFlowModel<ClaimBuilderWizardWidget> {
  ///  Local state fields for this page.

  String? selectedTrack;

  String? claimType;

  String? claimSummary;

  String? outcome;

  int? evidenceCompleted;

  String? recipientName;

  String? recipientEmail;

  String? deliveryMethod;

  DateTime? deadline;

  String? claimPacketText;

  int? wizardStep = 1;

  int? one = 1;

  int? two = 2;

  int? three = 3;

  int? four = 4;

  int? five = 5;

  bool? isClaimSummaryValid = true;

  String? selectedTrackArtist;

  String? selectedTrackISRC;

  String? evidenceFileName;

  String? evidenceLink;

  String? recipientOrgName;

  String? recipientUrl;

  bool? canSubmit = true;

  bool? canDownload = true;

  String? selectedTrackTitle;

  String? selectedTrackId;

  String? hasEvidence;

  ///  State fields for stateful widgets in this page.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();
  }
}
