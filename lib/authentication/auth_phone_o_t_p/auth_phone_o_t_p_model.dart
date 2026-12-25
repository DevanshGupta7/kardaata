import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'auth_phone_o_t_p_widget.dart' show AuthPhoneOTPWidget;
import 'package:flutter/material.dart';

class AuthPhoneOTPModel extends FlutterFlowModel<AuthPhoneOTPWidget> {
  ///  Local state fields for this page.

  int otp = 0;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for otp widget.
  FocusNode? otpFocusNode;
  TextEditingController? otpTextController;
  String? Function(BuildContext, String?)? otpTextControllerValidator;
  String? _otpTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    if (val.length < 4) {
      return 'Pls fill your email ID';
    }
    if (val.length > 6) {
      return 'Maximum 6 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    otpTextControllerValidator = _otpTextControllerValidator;
  }

  @override
  void dispose() {
    otpFocusNode?.dispose();
    otpTextController?.dispose();
  }
}
