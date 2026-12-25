import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'on_boarding_screen_widget.dart' show OnBoardingScreenWidget;
import 'package:flutter/material.dart';

class OnBoardingScreenModel extends FlutterFlowModel<OnBoardingScreenWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for OnBoard widget.
  PageController? onBoardController;

  int get onBoardCurrentIndex => onBoardController != null &&
          onBoardController!.hasClients &&
          onBoardController!.page != null
      ? onBoardController!.page!.round()
      : 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
