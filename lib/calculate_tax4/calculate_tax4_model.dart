import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'calculate_tax4_widget.dart' show CalculateTax4Widget;
import 'package:flutter/material.dart';

class CalculateTax4Model extends FlutterFlowModel<CalculateTax4Widget> {
  ///  Local state fields for this page.

  int loopCounter = 0;

  dynamic newRegimeSlabList;

  double tempTaxableAmount = 0.0;

  dynamic oldRegimeSlabList;

  dynamic oldRegimeSlabUpperLimit;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for hreRecievedInput widget.
  FocusNode? hreRecievedInputFocusNode;
  TextEditingController? hreRecievedInputTextController;
  String? Function(BuildContext, String?)?
      hreRecievedInputTextControllerValidator;
  String? _hreRecievedInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    if (val.length < 1) {
      return 'Pls fill your income';
    }

    return null;
  }

  // State field(s) for specialAllowanceInput widget.
  FocusNode? specialAllowanceInputFocusNode;
  TextEditingController? specialAllowanceInputTextController;
  String? Function(BuildContext, String?)?
      specialAllowanceInputTextControllerValidator;
  // State field(s) for dearnessAllowanceInput widget.
  FocusNode? dearnessAllowanceInputFocusNode;
  TextEditingController? dearnessAllowanceInputTextController;
  String? Function(BuildContext, String?)?
      dearnessAllowanceInputTextControllerValidator;
  // State field(s) for epfContributionInput widget.
  FocusNode? epfContributionInputFocusNode;
  TextEditingController? epfContributionInputTextController;
  String? Function(BuildContext, String?)?
      epfContributionInputTextControllerValidator;
  // State field(s) for otherExemptionInput widget.
  FocusNode? otherExemptionInputFocusNode;
  TextEditingController? otherExemptionInputTextController;
  String? Function(BuildContext, String?)?
      otherExemptionInputTextControllerValidator;

  @override
  void initState(BuildContext context) {
    hreRecievedInputTextControllerValidator =
        _hreRecievedInputTextControllerValidator;
  }

  @override
  void dispose() {
    hreRecievedInputFocusNode?.dispose();
    hreRecievedInputTextController?.dispose();

    specialAllowanceInputFocusNode?.dispose();
    specialAllowanceInputTextController?.dispose();

    dearnessAllowanceInputFocusNode?.dispose();
    dearnessAllowanceInputTextController?.dispose();

    epfContributionInputFocusNode?.dispose();
    epfContributionInputTextController?.dispose();

    otherExemptionInputFocusNode?.dispose();
    otherExemptionInputTextController?.dispose();
  }
}
