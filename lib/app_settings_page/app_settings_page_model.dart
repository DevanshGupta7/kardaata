import '/flutter_flow/flutter_flow_util.dart';
import 'app_settings_page_widget.dart' show AppSettingsPageWidget;
import 'package:flutter/material.dart';

class AppSettingsPageModel extends FlutterFlowModel<AppSettingsPageWidget> {
  ///  Local state fields for this page.

  bool isTextShown = false;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for nameInput widget.
  FocusNode? nameInputFocusNode;
  TextEditingController? nameInputTextController;
  String? Function(BuildContext, String?)? nameInputTextControllerValidator;
  String? _nameInputTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    if (val.length < 3) {
      return 'Pls fill your Name';
    }

    return null;
  }

  // State field(s) for emailIDInput widget.
  FocusNode? emailIDInputFocusNode;
  TextEditingController? emailIDInputTextController;
  String? Function(BuildContext, String?)? emailIDInputTextControllerValidator;
  String? _emailIDInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    if (val.length < 3) {
      return 'Pls fill your Email ID';
    }

    return null;
  }

  // State field(s) for mobileInput widget.
  FocusNode? mobileInputFocusNode;
  TextEditingController? mobileInputTextController;
  String? Function(BuildContext, String?)? mobileInputTextControllerValidator;
  // State field(s) for descriptionInput widget.
  FocusNode? descriptionInputFocusNode;
  TextEditingController? descriptionInputTextController;
  String? Function(BuildContext, String?)?
      descriptionInputTextControllerValidator;

  @override
  void initState(BuildContext context) {
    nameInputTextControllerValidator = _nameInputTextControllerValidator;
    emailIDInputTextControllerValidator = _emailIDInputTextControllerValidator;
  }

  @override
  void dispose() {
    nameInputFocusNode?.dispose();
    nameInputTextController?.dispose();

    emailIDInputFocusNode?.dispose();
    emailIDInputTextController?.dispose();

    mobileInputFocusNode?.dispose();
    mobileInputTextController?.dispose();

    descriptionInputFocusNode?.dispose();
    descriptionInputTextController?.dispose();
  }
}
