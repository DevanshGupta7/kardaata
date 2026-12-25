import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'auth_login_password_widget.dart' show AuthLoginPasswordWidget;
import 'package:flutter/material.dart';

class AuthLoginPasswordModel extends FlutterFlowModel<AuthLoginPasswordWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for EmailField widget.
  FocusNode? emailFieldFocusNode;
  TextEditingController? emailFieldTextController;
  String? Function(BuildContext, String?)? emailFieldTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    emailFieldFocusNode?.dispose();
    emailFieldTextController?.dispose();
  }
}
