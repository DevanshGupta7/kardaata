import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:csv/csv.dart';
import 'package:synchronized/synchronized.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    secureStorage = FlutterSecureStorage();
    await _safeInitAsync(() async {
      _hasSeenOnBoarding =
          await secureStorage.getBool('ff_hasSeenOnBoarding') ??
              _hasSeenOnBoarding;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late FlutterSecureStorage secureStorage;

  double _annualIncome = 0.0;
  double get annualIncome => _annualIncome;
  set annualIncome(double value) {
    _annualIncome = value;
  }

  double _savingInterestIncome = 0.0;
  double get savingInterestIncome => _savingInterestIncome;
  set savingInterestIncome(double value) {
    _savingInterestIncome = value;
  }

  double _depositInterestIncome = 0.0;
  double get depositInterestIncome => _depositInterestIncome;
  set depositInterestIncome(double value) {
    _depositInterestIncome = value;
  }

  double _rentalIncome = 0.0;
  double get rentalIncome => _rentalIncome;
  set rentalIncome(double value) {
    _rentalIncome = value;
  }

  double _otherIncome = 0.0;
  double get otherIncome => _otherIncome;
  set otherIncome(double value) {
    _otherIncome = value;
  }

  double _grossIncome = 0.0;
  double get grossIncome => _grossIncome;
  set grossIncome(double value) {
    _grossIncome = value;
  }

  double _taxableIncome = 0.0;
  double get taxableIncome => _taxableIncome;
  set taxableIncome(double value) {
    _taxableIncome = value;
  }

  double _calculatedTax = 0.0;
  double get calculatedTax => _calculatedTax;
  set calculatedTax(double value) {
    _calculatedTax = value;
  }

  List<dynamic> _newRegimeSlab = [
    jsonDecode('{\"lower_limit\":0,\"upper_limit\":400000,\"rate\":0}'),
    jsonDecode('{\"lower_limit\":400001,\"upper_limit\":800000,\"rate\":5}'),
    jsonDecode('{\"lower_limit\":800001,\"upper_limit\":1200000,\"rate\":10}'),
    jsonDecode('{\"lower_limit\":1200001,\"upper_limit\":1600000,\"rate\":15}'),
    jsonDecode('{\"lower_limit\":1600001,\"upper_limit\":2000000,\"rate\":20}'),
    jsonDecode('{\"lower_limit\":2000001,\"upper_limit\":2400000,\"rate\":25}'),
    jsonDecode('{\"lower_limit\":2400001,\"upper_limit\":-1,\"rate\":30}')
  ];
  List<dynamic> get newRegimeSlab => _newRegimeSlab;
  set newRegimeSlab(List<dynamic> value) {
    _newRegimeSlab = value;
  }

  void addToNewRegimeSlab(dynamic value) {
    newRegimeSlab.add(value);
  }

  void removeFromNewRegimeSlab(dynamic value) {
    newRegimeSlab.remove(value);
  }

  void removeAtIndexFromNewRegimeSlab(int index) {
    newRegimeSlab.removeAt(index);
  }

  void updateNewRegimeSlabAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    newRegimeSlab[index] = updateFn(_newRegimeSlab[index]);
  }

  void insertAtIndexInNewRegimeSlab(int index, dynamic value) {
    newRegimeSlab.insert(index, value);
  }

  List<dynamic> _oldRegimeSlabLess60 = [
    jsonDecode('{\"lower_limit\":0,\"upper_limit\":250000,\"rate\":0}'),
    jsonDecode('{\"lower_limit\":250001,\"upper_limit\":500000,\"rate\":5}'),
    jsonDecode('{\"lower_limit\":500001,\"upper_limit\":1000000,\"rate\":20}'),
    jsonDecode('{\"lower_limit\":1000001,\"upper_limit\":-1,\"rate\":30}')
  ];
  List<dynamic> get oldRegimeSlabLess60 => _oldRegimeSlabLess60;
  set oldRegimeSlabLess60(List<dynamic> value) {
    _oldRegimeSlabLess60 = value;
  }

  void addToOldRegimeSlabLess60(dynamic value) {
    oldRegimeSlabLess60.add(value);
  }

  void removeFromOldRegimeSlabLess60(dynamic value) {
    oldRegimeSlabLess60.remove(value);
  }

  void removeAtIndexFromOldRegimeSlabLess60(int index) {
    oldRegimeSlabLess60.removeAt(index);
  }

  void updateOldRegimeSlabLess60AtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    oldRegimeSlabLess60[index] = updateFn(_oldRegimeSlabLess60[index]);
  }

  void insertAtIndexInOldRegimeSlabLess60(int index, dynamic value) {
    oldRegimeSlabLess60.insert(index, value);
  }

  List<dynamic> _oldRegimeSlabMore60Less80 = [
    jsonDecode('{\"lower_limit\":0,\"upper_limit\":300000,\"rate\":0}'),
    jsonDecode('{\"lower_limit\":300001,\"upper_limit\":500000,\"rate\":5}'),
    jsonDecode('{\"lower_limit\":500001,\"upper_limit\":1000000,\"rate\":20}'),
    jsonDecode('{\"lower_limit\":1000001,\"upper_limit\":-1,\"rate\":30}')
  ];
  List<dynamic> get oldRegimeSlabMore60Less80 => _oldRegimeSlabMore60Less80;
  set oldRegimeSlabMore60Less80(List<dynamic> value) {
    _oldRegimeSlabMore60Less80 = value;
  }

  void addToOldRegimeSlabMore60Less80(dynamic value) {
    oldRegimeSlabMore60Less80.add(value);
  }

  void removeFromOldRegimeSlabMore60Less80(dynamic value) {
    oldRegimeSlabMore60Less80.remove(value);
  }

  void removeAtIndexFromOldRegimeSlabMore60Less80(int index) {
    oldRegimeSlabMore60Less80.removeAt(index);
  }

  void updateOldRegimeSlabMore60Less80AtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    oldRegimeSlabMore60Less80[index] =
        updateFn(_oldRegimeSlabMore60Less80[index]);
  }

  void insertAtIndexInOldRegimeSlabMore60Less80(int index, dynamic value) {
    oldRegimeSlabMore60Less80.insert(index, value);
  }

  List<dynamic> _oldRegimeSlabMore80 = [
    jsonDecode('{\"lower_limit\":0,\"upper_limit\":500000,\"rate\":0}'),
    jsonDecode('{\"lower_limit\":500001,\"upper_limit\":1000000,\"rate\":20}'),
    jsonDecode('{\"lower_limit\":1000001,\"upper_limit\":-1,\"rate\":30}')
  ];
  List<dynamic> get oldRegimeSlabMore80 => _oldRegimeSlabMore80;
  set oldRegimeSlabMore80(List<dynamic> value) {
    _oldRegimeSlabMore80 = value;
  }

  void addToOldRegimeSlabMore80(dynamic value) {
    oldRegimeSlabMore80.add(value);
  }

  void removeFromOldRegimeSlabMore80(dynamic value) {
    oldRegimeSlabMore80.remove(value);
  }

  void removeAtIndexFromOldRegimeSlabMore80(int index) {
    oldRegimeSlabMore80.removeAt(index);
  }

  void updateOldRegimeSlabMore80AtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    oldRegimeSlabMore80[index] = updateFn(_oldRegimeSlabMore80[index]);
  }

  void insertAtIndexInOldRegimeSlabMore80(int index, dynamic value) {
    oldRegimeSlabMore80.insert(index, value);
  }

  double _cess = 0.0;
  double get cess => _cess;
  set cess(double value) {
    _cess = value;
  }

  double _calculatedTaxAfterCess = 0.0;
  double get calculatedTaxAfterCess => _calculatedTaxAfterCess;
  set calculatedTaxAfterCess(double value) {
    _calculatedTaxAfterCess = value;
  }

  double _taxableIncomeOld = 0.0;
  double get taxableIncomeOld => _taxableIncomeOld;
  set taxableIncomeOld(double value) {
    _taxableIncomeOld = value;
  }

  double _basicDeduction = 0.0;
  double get basicDeduction => _basicDeduction;
  set basicDeduction(double value) {
    _basicDeduction = value;
  }

  double _medicalInsuranceDeduction = 0.0;
  double get medicalInsuranceDeduction => _medicalInsuranceDeduction;
  set medicalInsuranceDeduction(double value) {
    _medicalInsuranceDeduction = value;
  }

  double _educationalInterestDeduction = 0.0;
  double get educationalInterestDeduction => _educationalInterestDeduction;
  set educationalInterestDeduction(double value) {
    _educationalInterestDeduction = value;
  }

  double _npsDeduction = 0.0;
  double get npsDeduction => _npsDeduction;
  set npsDeduction(double value) {
    _npsDeduction = value;
  }

  double _savingsAccountDeduction = 0.0;
  double get savingsAccountDeduction => _savingsAccountDeduction;
  set savingsAccountDeduction(double value) {
    _savingsAccountDeduction = value;
  }

  double _charityDonationDeduction = 0.0;
  double get charityDonationDeduction => _charityDonationDeduction;
  set charityDonationDeduction(double value) {
    _charityDonationDeduction = value;
  }

  double _houseInterestDeduction = 0.0;
  double get houseInterestDeduction => _houseInterestDeduction;
  set houseInterestDeduction(double value) {
    _houseInterestDeduction = value;
  }

  double _otherDeduction = 0.0;
  double get otherDeduction => _otherDeduction;
  set otherDeduction(double value) {
    _otherDeduction = value;
  }

  double _hraExemption = 0.0;
  double get hraExemption => _hraExemption;
  set hraExemption(double value) {
    _hraExemption = value;
  }

  double _specialAllowanceExemption = 0.0;
  double get specialAllowanceExemption => _specialAllowanceExemption;
  set specialAllowanceExemption(double value) {
    _specialAllowanceExemption = value;
  }

  double _dearnessAllowanceExemption = 0.0;
  double get dearnessAllowanceExemption => _dearnessAllowanceExemption;
  set dearnessAllowanceExemption(double value) {
    _dearnessAllowanceExemption = value;
  }

  double _epfContributionExemption = 0.0;
  double get epfContributionExemption => _epfContributionExemption;
  set epfContributionExemption(double value) {
    _epfContributionExemption = value;
  }

  double _otherExemption = 0.0;
  double get otherExemption => _otherExemption;
  set otherExemption(double value) {
    _otherExemption = value;
  }

  double _calculatedTaxAfterCessOld = 0.0;
  double get calculatedTaxAfterCessOld => _calculatedTaxAfterCessOld;
  set calculatedTaxAfterCessOld(double value) {
    _calculatedTaxAfterCessOld = value;
  }

  double _calculatedTaxOld = 0.0;
  double get calculatedTaxOld => _calculatedTaxOld;
  set calculatedTaxOld(double value) {
    _calculatedTaxOld = value;
  }

  double _cessOld = 0.0;
  double get cessOld => _cessOld;
  set cessOld(double value) {
    _cessOld = value;
  }

  String _age = 'Below 60 Years (Regular Citizen)';
  String get age => _age;
  set age(String value) {
    _age = value;
  }

  List<double> _incomeComponents = [];
  List<double> get incomeComponents => _incomeComponents;
  set incomeComponents(List<double> value) {
    _incomeComponents = value;
  }

  void addToIncomeComponents(double value) {
    incomeComponents.add(value);
  }

  void removeFromIncomeComponents(double value) {
    incomeComponents.remove(value);
  }

  void removeAtIndexFromIncomeComponents(int index) {
    incomeComponents.removeAt(index);
  }

  void updateIncomeComponentsAtIndex(
    int index,
    double Function(double) updateFn,
  ) {
    incomeComponents[index] = updateFn(_incomeComponents[index]);
  }

  void insertAtIndexInIncomeComponents(int index, double value) {
    incomeComponents.insert(index, value);
  }

  List<String> _legendLabels = [
    'Taxable Income',
    'Deductions and Exemptions',
    'Tax Liable'
  ];
  List<String> get legendLabels => _legendLabels;
  set legendLabels(List<String> value) {
    _legendLabels = value;
  }

  void addToLegendLabels(String value) {
    legendLabels.add(value);
  }

  void removeFromLegendLabels(String value) {
    legendLabels.remove(value);
  }

  void removeAtIndexFromLegendLabels(int index) {
    legendLabels.removeAt(index);
  }

  void updateLegendLabelsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    legendLabels[index] = updateFn(_legendLabels[index]);
  }

  void insertAtIndexInLegendLabels(int index, String value) {
    legendLabels.insert(index, value);
  }

  String _suggestTax = '';
  String get suggestTax => _suggestTax;
  set suggestTax(String value) {
    _suggestTax = value;
  }

  bool _showFirstContainer = true;
  bool get showFirstContainer => _showFirstContainer;
  set showFirstContainer(bool value) {
    _showFirstContainer = value;
  }

  List<dynamic> _currentOldRegimeSlab = [];
  List<dynamic> get currentOldRegimeSlab => _currentOldRegimeSlab;
  set currentOldRegimeSlab(List<dynamic> value) {
    _currentOldRegimeSlab = value;
  }

  void addToCurrentOldRegimeSlab(dynamic value) {
    currentOldRegimeSlab.add(value);
  }

  void removeFromCurrentOldRegimeSlab(dynamic value) {
    currentOldRegimeSlab.remove(value);
  }

  void removeAtIndexFromCurrentOldRegimeSlab(int index) {
    currentOldRegimeSlab.removeAt(index);
  }

  void updateCurrentOldRegimeSlabAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    currentOldRegimeSlab[index] = updateFn(_currentOldRegimeSlab[index]);
  }

  void insertAtIndexInCurrentOldRegimeSlab(int index, dynamic value) {
    currentOldRegimeSlab.insert(index, value);
  }

  bool _hasSeenOnBoarding = false;
  bool get hasSeenOnBoarding => _hasSeenOnBoarding;
  set hasSeenOnBoarding(bool value) {
    _hasSeenOnBoarding = value;
    secureStorage.setBool('ff_hasSeenOnBoarding', value);
  }

  void deleteHasSeenOnBoarding({bool resetState = false}) {
    if (resetState) {
      _hasSeenOnBoarding = false;
    }
    secureStorage.delete(key: 'ff_hasSeenOnBoarding');
  }

  List<String> _authPageStack = [];
  List<String> get authPageStack => _authPageStack;
  set authPageStack(List<String> value) {
    _authPageStack = value;
  }

  void addToAuthPageStack(String value) {
    authPageStack.add(value);
  }

  void removeFromAuthPageStack(String value) {
    authPageStack.remove(value);
  }

  void removeAtIndexFromAuthPageStack(int index) {
    authPageStack.removeAt(index);
  }

  void updateAuthPageStackAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    authPageStack[index] = updateFn(_authPageStack[index]);
  }

  void insertAtIndexInAuthPageStack(int index, String value) {
    authPageStack.insert(index, value);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}

extension FlutterSecureStorageExtensions on FlutterSecureStorage {
  static final _lock = Lock();

  Future<void> writeSync({required String key, String? value}) async =>
      await _lock.synchronized(() async {
        await write(key: key, value: value);
      });

  void remove(String key) => delete(key: key);

  Future<String?> getString(String key) async => await read(key: key);
  Future<void> setString(String key, String value) async =>
      await writeSync(key: key, value: value);

  Future<bool?> getBool(String key) async {
    final value = await read(key: key);
    return value == null ? null : value == 'true';
  }

  Future<void> setBool(String key, bool value) async =>
      await writeSync(key: key, value: value.toString());

  Future<int?> getInt(String key) async =>
      int.tryParse(await read(key: key) ?? '');
  Future<void> setInt(String key, int value) async =>
      await writeSync(key: key, value: value.toString());

  Future<double?> getDouble(String key) async =>
      double.tryParse(await read(key: key) ?? '');
  Future<void> setDouble(String key, double value) async =>
      await writeSync(key: key, value: value.toString());

  Future<List<String>?> getStringList(String key) async =>
      await read(key: key).then((result) {
        if (result == null || result.isEmpty) {
          return null;
        }
        // Lists are stored as JSON. Older versions stored CSV, which never
        // starts with `["` because CSV quotes any field containing a quote.
        if (result == '[]' || result.startsWith('["')) {
          return (jsonDecode(result) as List).map((e) => e.toString()).toList();
        }
        return const CsvToListConverter(shouldParseNumbers: false)
            .convert(result)
            .first
            .map((e) => e.toString())
            .toList();
      });
  Future<void> setStringList(String key, List<String> value) async =>
      await writeSync(key: key, value: jsonEncode(value));
}
