import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'loading_screen_widget.dart' show LoadingScreenWidget;
import 'package:flutter/material.dart';

class LoadingScreenModel extends FlutterFlowModel<LoadingScreenWidget> {
  ///  Local state fields for this page.

  List<String> quotesList = [
    'Paying taxes is a responsibility we owe to society.',
    'Your taxes help build schools, roads, and hospitals.',
    'A responsible citizen pays taxes and contributes to the nation.'
  ];
  void addToQuotesList(String item) => quotesList.add(item);
  void removeFromQuotesList(String item) => quotesList.remove(item);
  void removeAtIndexFromQuotesList(int index) => quotesList.removeAt(index);
  void insertAtIndexInQuotesList(int index, String item) =>
      quotesList.insert(index, item);
  void updateQuotesListAtIndex(int index, Function(String) updateFn) =>
      quotesList[index] = updateFn(quotesList[index]);

  String selectedQuote = 'hello';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
