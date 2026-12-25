import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TaxCollectionsRecord extends FirestoreRecord {
  TaxCollectionsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "annual_income" field.
  double? _annualIncome;
  double get annualIncome => _annualIncome ?? 0.0;
  bool hasAnnualIncome() => _annualIncome != null;

  // "saving_income" field.
  double? _savingIncome;
  double get savingIncome => _savingIncome ?? 0.0;
  bool hasSavingIncome() => _savingIncome != null;

  // "deposit_income" field.
  double? _depositIncome;
  double get depositIncome => _depositIncome ?? 0.0;
  bool hasDepositIncome() => _depositIncome != null;

  // "rental_income" field.
  double? _rentalIncome;
  double get rentalIncome => _rentalIncome ?? 0.0;
  bool hasRentalIncome() => _rentalIncome != null;

  // "other_income" field.
  double? _otherIncome;
  double get otherIncome => _otherIncome ?? 0.0;
  bool hasOtherIncome() => _otherIncome != null;

  // "total_income" field.
  double? _totalIncome;
  double get totalIncome => _totalIncome ?? 0.0;
  bool hasTotalIncome() => _totalIncome != null;

  // "basic_deduction" field.
  double? _basicDeduction;
  double get basicDeduction => _basicDeduction ?? 0.0;
  bool hasBasicDeduction() => _basicDeduction != null;

  // "medical_deduction" field.
  double? _medicalDeduction;
  double get medicalDeduction => _medicalDeduction ?? 0.0;
  bool hasMedicalDeduction() => _medicalDeduction != null;

  // "educational_deduction" field.
  double? _educationalDeduction;
  double get educationalDeduction => _educationalDeduction ?? 0.0;
  bool hasEducationalDeduction() => _educationalDeduction != null;

  // "nps_deduction" field.
  double? _npsDeduction;
  double get npsDeduction => _npsDeduction ?? 0.0;
  bool hasNpsDeduction() => _npsDeduction != null;

  // "saving_deduction" field.
  double? _savingDeduction;
  double get savingDeduction => _savingDeduction ?? 0.0;
  bool hasSavingDeduction() => _savingDeduction != null;

  // "charity_deduction" field.
  double? _charityDeduction;
  double get charityDeduction => _charityDeduction ?? 0.0;
  bool hasCharityDeduction() => _charityDeduction != null;

  // "houseinterest_deduction" field.
  double? _houseinterestDeduction;
  double get houseinterestDeduction => _houseinterestDeduction ?? 0.0;
  bool hasHouseinterestDeduction() => _houseinterestDeduction != null;

  // "other_deduction" field.
  double? _otherDeduction;
  double get otherDeduction => _otherDeduction ?? 0.0;
  bool hasOtherDeduction() => _otherDeduction != null;

  // "total_deduction" field.
  double? _totalDeduction;
  double get totalDeduction => _totalDeduction ?? 0.0;
  bool hasTotalDeduction() => _totalDeduction != null;

  // "hra_exemption" field.
  double? _hraExemption;
  double get hraExemption => _hraExemption ?? 0.0;
  bool hasHraExemption() => _hraExemption != null;

  // "special_exemption" field.
  double? _specialExemption;
  double get specialExemption => _specialExemption ?? 0.0;
  bool hasSpecialExemption() => _specialExemption != null;

  // "dearness_exemption" field.
  double? _dearnessExemption;
  double get dearnessExemption => _dearnessExemption ?? 0.0;
  bool hasDearnessExemption() => _dearnessExemption != null;

  // "epf_exemption" field.
  double? _epfExemption;
  double get epfExemption => _epfExemption ?? 0.0;
  bool hasEpfExemption() => _epfExemption != null;

  // "other_exemption" field.
  double? _otherExemption;
  double get otherExemption => _otherExemption ?? 0.0;
  bool hasOtherExemption() => _otherExemption != null;

  // "total_exemption" field.
  double? _totalExemption;
  double get totalExemption => _totalExemption ?? 0.0;
  bool hasTotalExemption() => _totalExemption != null;

  // "taxable_income" field.
  double? _taxableIncome;
  double get taxableIncome => _taxableIncome ?? 0.0;
  bool hasTaxableIncome() => _taxableIncome != null;

  // "taxable_incomeold" field.
  double? _taxableIncomeold;
  double get taxableIncomeold => _taxableIncomeold ?? 0.0;
  bool hasTaxableIncomeold() => _taxableIncomeold != null;

  // "calculated_tax_after_cess" field.
  double? _calculatedTaxAfterCess;
  double get calculatedTaxAfterCess => _calculatedTaxAfterCess ?? 0.0;
  bool hasCalculatedTaxAfterCess() => _calculatedTaxAfterCess != null;

  // "cess" field.
  double? _cess;
  double get cess => _cess ?? 0.0;
  bool hasCess() => _cess != null;

  // "calculated_tax_aftercessold" field.
  double? _calculatedTaxAftercessold;
  double get calculatedTaxAftercessold => _calculatedTaxAftercessold ?? 0.0;
  bool hasCalculatedTaxAftercessold() => _calculatedTaxAftercessold != null;

  // "cessold" field.
  double? _cessold;
  double get cessold => _cessold ?? 0.0;
  bool hasCessold() => _cessold != null;

  // "timestamp" field.
  DateTime? _timestamp;
  DateTime? get timestamp => _timestamp;
  bool hasTimestamp() => _timestamp != null;

  // "age" field.
  String? _age;
  String get age => _age ?? '';
  bool hasAge() => _age != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _annualIncome = castToType<double>(snapshotData['annual_income']);
    _savingIncome = castToType<double>(snapshotData['saving_income']);
    _depositIncome = castToType<double>(snapshotData['deposit_income']);
    _rentalIncome = castToType<double>(snapshotData['rental_income']);
    _otherIncome = castToType<double>(snapshotData['other_income']);
    _totalIncome = castToType<double>(snapshotData['total_income']);
    _basicDeduction = castToType<double>(snapshotData['basic_deduction']);
    _medicalDeduction = castToType<double>(snapshotData['medical_deduction']);
    _educationalDeduction =
        castToType<double>(snapshotData['educational_deduction']);
    _npsDeduction = castToType<double>(snapshotData['nps_deduction']);
    _savingDeduction = castToType<double>(snapshotData['saving_deduction']);
    _charityDeduction = castToType<double>(snapshotData['charity_deduction']);
    _houseinterestDeduction =
        castToType<double>(snapshotData['houseinterest_deduction']);
    _otherDeduction = castToType<double>(snapshotData['other_deduction']);
    _totalDeduction = castToType<double>(snapshotData['total_deduction']);
    _hraExemption = castToType<double>(snapshotData['hra_exemption']);
    _specialExemption = castToType<double>(snapshotData['special_exemption']);
    _dearnessExemption = castToType<double>(snapshotData['dearness_exemption']);
    _epfExemption = castToType<double>(snapshotData['epf_exemption']);
    _otherExemption = castToType<double>(snapshotData['other_exemption']);
    _totalExemption = castToType<double>(snapshotData['total_exemption']);
    _taxableIncome = castToType<double>(snapshotData['taxable_income']);
    _taxableIncomeold = castToType<double>(snapshotData['taxable_incomeold']);
    _calculatedTaxAfterCess =
        castToType<double>(snapshotData['calculated_tax_after_cess']);
    _cess = castToType<double>(snapshotData['cess']);
    _calculatedTaxAftercessold =
        castToType<double>(snapshotData['calculated_tax_aftercessold']);
    _cessold = castToType<double>(snapshotData['cessold']);
    _timestamp = snapshotData['timestamp'] as DateTime?;
    _age = snapshotData['age'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('tax_collections')
          : FirebaseFirestore.instance.collectionGroup('tax_collections');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('tax_collections').doc(id);

  static Stream<TaxCollectionsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TaxCollectionsRecord.fromSnapshot(s));

  static Future<TaxCollectionsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TaxCollectionsRecord.fromSnapshot(s));

  static TaxCollectionsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      TaxCollectionsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TaxCollectionsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TaxCollectionsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TaxCollectionsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TaxCollectionsRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createTaxCollectionsRecordData({
  double? annualIncome,
  double? savingIncome,
  double? depositIncome,
  double? rentalIncome,
  double? otherIncome,
  double? totalIncome,
  double? basicDeduction,
  double? medicalDeduction,
  double? educationalDeduction,
  double? npsDeduction,
  double? savingDeduction,
  double? charityDeduction,
  double? houseinterestDeduction,
  double? otherDeduction,
  double? totalDeduction,
  double? hraExemption,
  double? specialExemption,
  double? dearnessExemption,
  double? epfExemption,
  double? otherExemption,
  double? totalExemption,
  double? taxableIncome,
  double? taxableIncomeold,
  double? calculatedTaxAfterCess,
  double? cess,
  double? calculatedTaxAftercessold,
  double? cessold,
  DateTime? timestamp,
  String? age,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'annual_income': annualIncome,
      'saving_income': savingIncome,
      'deposit_income': depositIncome,
      'rental_income': rentalIncome,
      'other_income': otherIncome,
      'total_income': totalIncome,
      'basic_deduction': basicDeduction,
      'medical_deduction': medicalDeduction,
      'educational_deduction': educationalDeduction,
      'nps_deduction': npsDeduction,
      'saving_deduction': savingDeduction,
      'charity_deduction': charityDeduction,
      'houseinterest_deduction': houseinterestDeduction,
      'other_deduction': otherDeduction,
      'total_deduction': totalDeduction,
      'hra_exemption': hraExemption,
      'special_exemption': specialExemption,
      'dearness_exemption': dearnessExemption,
      'epf_exemption': epfExemption,
      'other_exemption': otherExemption,
      'total_exemption': totalExemption,
      'taxable_income': taxableIncome,
      'taxable_incomeold': taxableIncomeold,
      'calculated_tax_after_cess': calculatedTaxAfterCess,
      'cess': cess,
      'calculated_tax_aftercessold': calculatedTaxAftercessold,
      'cessold': cessold,
      'timestamp': timestamp,
      'age': age,
    }.withoutNulls,
  );

  return firestoreData;
}

class TaxCollectionsRecordDocumentEquality
    implements Equality<TaxCollectionsRecord> {
  const TaxCollectionsRecordDocumentEquality();

  @override
  bool equals(TaxCollectionsRecord? e1, TaxCollectionsRecord? e2) {
    return e1?.annualIncome == e2?.annualIncome &&
        e1?.savingIncome == e2?.savingIncome &&
        e1?.depositIncome == e2?.depositIncome &&
        e1?.rentalIncome == e2?.rentalIncome &&
        e1?.otherIncome == e2?.otherIncome &&
        e1?.totalIncome == e2?.totalIncome &&
        e1?.basicDeduction == e2?.basicDeduction &&
        e1?.medicalDeduction == e2?.medicalDeduction &&
        e1?.educationalDeduction == e2?.educationalDeduction &&
        e1?.npsDeduction == e2?.npsDeduction &&
        e1?.savingDeduction == e2?.savingDeduction &&
        e1?.charityDeduction == e2?.charityDeduction &&
        e1?.houseinterestDeduction == e2?.houseinterestDeduction &&
        e1?.otherDeduction == e2?.otherDeduction &&
        e1?.totalDeduction == e2?.totalDeduction &&
        e1?.hraExemption == e2?.hraExemption &&
        e1?.specialExemption == e2?.specialExemption &&
        e1?.dearnessExemption == e2?.dearnessExemption &&
        e1?.epfExemption == e2?.epfExemption &&
        e1?.otherExemption == e2?.otherExemption &&
        e1?.totalExemption == e2?.totalExemption &&
        e1?.taxableIncome == e2?.taxableIncome &&
        e1?.taxableIncomeold == e2?.taxableIncomeold &&
        e1?.calculatedTaxAfterCess == e2?.calculatedTaxAfterCess &&
        e1?.cess == e2?.cess &&
        e1?.calculatedTaxAftercessold == e2?.calculatedTaxAftercessold &&
        e1?.cessold == e2?.cessold &&
        e1?.timestamp == e2?.timestamp &&
        e1?.age == e2?.age;
  }

  @override
  int hash(TaxCollectionsRecord? e) => const ListEquality().hash([
        e?.annualIncome,
        e?.savingIncome,
        e?.depositIncome,
        e?.rentalIncome,
        e?.otherIncome,
        e?.totalIncome,
        e?.basicDeduction,
        e?.medicalDeduction,
        e?.educationalDeduction,
        e?.npsDeduction,
        e?.savingDeduction,
        e?.charityDeduction,
        e?.houseinterestDeduction,
        e?.otherDeduction,
        e?.totalDeduction,
        e?.hraExemption,
        e?.specialExemption,
        e?.dearnessExemption,
        e?.epfExemption,
        e?.otherExemption,
        e?.totalExemption,
        e?.taxableIncome,
        e?.taxableIncomeold,
        e?.calculatedTaxAfterCess,
        e?.cess,
        e?.calculatedTaxAftercessold,
        e?.cessold,
        e?.timestamp,
        e?.age
      ]);

  @override
  bool isValidKey(Object? o) => o is TaxCollectionsRecord;
}
