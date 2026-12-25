import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'report_tax_widget.dart' show ReportTaxWidget;
import 'package:flutter/material.dart';

class ReportTaxModel extends FlutterFlowModel<ReportTaxWidget> {
  ///  Local state fields for this page.

  int test = 0;

  double textHeadingPadding = 15.0;

  double textTopPadding = 10.0;

  double textLeftPadding = 10.0;

  bool activateButtonColor = true;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in ReportTax widget.
  TaxCollectionsRecord? userLatestTaxDetail;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
