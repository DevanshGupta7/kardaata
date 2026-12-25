import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'auth_login_phone_widget.dart' show AuthLoginPhoneWidget;
import 'package:flutter/material.dart';

class AuthLoginPhoneModel extends FlutterFlowModel<AuthLoginPhoneWidget> {
  ///  Local state fields for this page.

  int phoneNumber = 0;

  bool isOTPShown = false;

  int smsCode = 0;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for phoneNumber widget.
  FocusNode? phoneNumberFocusNode;
  TextEditingController? phoneNumberTextController;
  String? Function(BuildContext, String?)? phoneNumberTextControllerValidator;
  String? _phoneNumberTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Phone Number is required';
    }

    if (val.length < 10) {
      return 'Minimum 10 digits';
    }
    if (val.length > 10) {
      return 'Maximum 10 digits';
    }

    return null;
  }

  // State field(s) for otp widget.
  FocusNode? otpFocusNode;
  TextEditingController? otpTextController;
  String? Function(BuildContext, String?)? otpTextControllerValidator;

  @override
  void initState(BuildContext context) {
    phoneNumberTextControllerValidator = _phoneNumberTextControllerValidator;
  }

  @override
  void dispose() {
    phoneNumberFocusNode?.dispose();
    phoneNumberTextController?.dispose();

    otpFocusNode?.dispose();
    otpTextController?.dispose();
  }
}
