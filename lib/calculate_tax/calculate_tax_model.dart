import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'calculate_tax_widget.dart' show CalculateTaxWidget;
import 'package:flutter/material.dart';

class CalculateTaxModel extends FlutterFlowModel<CalculateTaxWidget> {
  ///  Local state fields for this page.

  double textTopPadding = 30.0;

  double textLeftPadding = 20.0;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for financialYear widget.
  String? financialYearValue;
  FormFieldController<String>? financialYearValueController;
  // State field(s) for age widget.
  String? ageValue;
  FormFieldController<String>? ageValueController;
  // State field(s) for residentialStatus widget.
  String? residentialStatusValue;
  FormFieldController<String>? residentialStatusValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
