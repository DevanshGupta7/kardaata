import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'plan_tax_widget.dart' show PlanTaxWidget;
import 'package:flutter/material.dart';

class PlanTaxModel extends FlutterFlowModel<PlanTaxWidget> {
  ///  Local state fields for this page.

  double textLeftPadding = 10.0;

  double textHeadingPadding = 15.0;

  double textTopPadding = 10.0;

  int test = 0;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in PlanTax widget.
  TaxCollectionsRecord? userLatestTaxDetail;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
