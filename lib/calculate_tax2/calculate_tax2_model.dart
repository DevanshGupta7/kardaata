import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'calculate_tax2_widget.dart' show CalculateTax2Widget;
import 'package:flutter/material.dart';

class CalculateTax2Model extends FlutterFlowModel<CalculateTax2Widget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for annualIncomeInput widget.
  FocusNode? annualIncomeInputFocusNode;
  TextEditingController? annualIncomeInputTextController;
  String? Function(BuildContext, String?)?
      annualIncomeInputTextControllerValidator;
  String? _annualIncomeInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    if (val.length < 4) {
      return 'Pls fill your income';
    }

    return null;
  }

  // State field(s) for savingInterestInput widget.
  FocusNode? savingInterestInputFocusNode;
  TextEditingController? savingInterestInputTextController;
  String? Function(BuildContext, String?)?
      savingInterestInputTextControllerValidator;
  // State field(s) for depositInterestInput widget.
  FocusNode? depositInterestInputFocusNode;
  TextEditingController? depositInterestInputTextController;
  String? Function(BuildContext, String?)?
      depositInterestInputTextControllerValidator;
  // State field(s) for rentalIncomeInput widget.
  FocusNode? rentalIncomeInputFocusNode;
  TextEditingController? rentalIncomeInputTextController;
  String? Function(BuildContext, String?)?
      rentalIncomeInputTextControllerValidator;
  // State field(s) for otherIncomeInput widget.
  FocusNode? otherIncomeInputFocusNode;
  TextEditingController? otherIncomeInputTextController;
  String? Function(BuildContext, String?)?
      otherIncomeInputTextControllerValidator;

  @override
  void initState(BuildContext context) {
    annualIncomeInputTextControllerValidator =
        _annualIncomeInputTextControllerValidator;
  }

  @override
  void dispose() {
    annualIncomeInputFocusNode?.dispose();
    annualIncomeInputTextController?.dispose();

    savingInterestInputFocusNode?.dispose();
    savingInterestInputTextController?.dispose();

    depositInterestInputFocusNode?.dispose();
    depositInterestInputTextController?.dispose();

    rentalIncomeInputFocusNode?.dispose();
    rentalIncomeInputTextController?.dispose();

    otherIncomeInputFocusNode?.dispose();
    otherIncomeInputTextController?.dispose();
  }
}
