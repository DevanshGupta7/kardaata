import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'calculate_tax3_widget.dart' show CalculateTax3Widget;
import 'package:flutter/material.dart';

class CalculateTax3Model extends FlutterFlowModel<CalculateTax3Widget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for basicDeductionInput widget.
  FocusNode? basicDeductionInputFocusNode;
  TextEditingController? basicDeductionInputTextController;
  String? Function(BuildContext, String?)?
      basicDeductionInputTextControllerValidator;
  String? _basicDeductionInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    if (val.length < 1) {
      return 'Pls fill your income';
    }
    if (val.length > 150000) {
      return 'Cannot exceed 150000';
    }

    return null;
  }

  // State field(s) for medicalInsuranceInput widget.
  FocusNode? medicalInsuranceInputFocusNode;
  TextEditingController? medicalInsuranceInputTextController;
  String? Function(BuildContext, String?)?
      medicalInsuranceInputTextControllerValidator;
  // State field(s) for educationalLoanInterestInput widget.
  FocusNode? educationalLoanInterestInputFocusNode;
  TextEditingController? educationalLoanInterestInputTextController;
  String? Function(BuildContext, String?)?
      educationalLoanInterestInputTextControllerValidator;
  // State field(s) for employeeContributionNPSInput widget.
  FocusNode? employeeContributionNPSInputFocusNode;
  TextEditingController? employeeContributionNPSInputTextController;
  String? Function(BuildContext, String?)?
      employeeContributionNPSInputTextControllerValidator;
  // State field(s) for savingsAccountDeductionInput widget.
  FocusNode? savingsAccountDeductionInputFocusNode;
  TextEditingController? savingsAccountDeductionInputTextController;
  String? Function(BuildContext, String?)?
      savingsAccountDeductionInputTextControllerValidator;
  // State field(s) for charityDonationInput widget.
  FocusNode? charityDonationInputFocusNode;
  TextEditingController? charityDonationInputTextController;
  String? Function(BuildContext, String?)?
      charityDonationInputTextControllerValidator;
  // State field(s) for housingLoanInterestInput widget.
  FocusNode? housingLoanInterestInputFocusNode;
  TextEditingController? housingLoanInterestInputTextController;
  String? Function(BuildContext, String?)?
      housingLoanInterestInputTextControllerValidator;
  // State field(s) for otherDeductionInput widget.
  FocusNode? otherDeductionInputFocusNode;
  TextEditingController? otherDeductionInputTextController;
  String? Function(BuildContext, String?)?
      otherDeductionInputTextControllerValidator;

  @override
  void initState(BuildContext context) {
    basicDeductionInputTextControllerValidator =
        _basicDeductionInputTextControllerValidator;
  }

  @override
  void dispose() {
    basicDeductionInputFocusNode?.dispose();
    basicDeductionInputTextController?.dispose();

    medicalInsuranceInputFocusNode?.dispose();
    medicalInsuranceInputTextController?.dispose();

    educationalLoanInterestInputFocusNode?.dispose();
    educationalLoanInterestInputTextController?.dispose();

    employeeContributionNPSInputFocusNode?.dispose();
    employeeContributionNPSInputTextController?.dispose();

    savingsAccountDeductionInputFocusNode?.dispose();
    savingsAccountDeductionInputTextController?.dispose();

    charityDonationInputFocusNode?.dispose();
    charityDonationInputTextController?.dispose();

    housingLoanInterestInputFocusNode?.dispose();
    housingLoanInterestInputTextController?.dispose();

    otherDeductionInputFocusNode?.dispose();
    otherDeductionInputTextController?.dispose();
  }
}
