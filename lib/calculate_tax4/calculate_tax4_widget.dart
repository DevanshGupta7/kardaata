import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'calculate_tax4_model.dart';
export 'calculate_tax4_model.dart';

class CalculateTax4Widget extends StatefulWidget {
  const CalculateTax4Widget({super.key});

  static String routeName = 'CalculateTax4';
  static String routePath = '/calculateTax4';

  @override
  State<CalculateTax4Widget> createState() => _CalculateTax4WidgetState();
}

class _CalculateTax4WidgetState extends State<CalculateTax4Widget> {
  late CalculateTax4Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CalculateTax4Model());

    _model.hreRecievedInputTextController ??=
        TextEditingController(text: FFAppState().hraExemption.toString());
    _model.hreRecievedInputFocusNode ??= FocusNode();

    _model.specialAllowanceInputTextController ??= TextEditingController(
        text: FFAppState().specialAllowanceExemption.toString());
    _model.specialAllowanceInputFocusNode ??= FocusNode();

    _model.dearnessAllowanceInputTextController ??= TextEditingController(
        text: FFAppState().dearnessAllowanceExemption.toString());
    _model.dearnessAllowanceInputFocusNode ??= FocusNode();

    _model.epfContributionInputTextController ??= TextEditingController(
        text: FFAppState().epfContributionExemption.toString());
    _model.epfContributionInputFocusNode ??= FocusNode();

    _model.otherExemptionInputTextController ??=
        TextEditingController(text: FFAppState().otherExemption.toString());
    _model.otherExemptionInputFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: Color(0xFF4B34A2),
          automaticallyImplyLeading: true,
          title: Text(
            'Exemptions',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  font: GoogleFonts.outfit(
                    fontWeight:
                        FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                  ),
                  color: Colors.white,
                  fontSize: 30.0,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                  fontStyle:
                      FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: false,
          elevation: 2.0,
        ),
        body: SafeArea(
          top: true,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Form(
                  key: _model.formKey,
                  autovalidateMode: AutovalidateMode.disabled,
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            20.0, 30.0, 20.0, 0.0),
                        child: TextFormField(
                          controller: _model.hreRecievedInputTextController,
                          focusNode: _model.hreRecievedInputFocusNode,
                          onChanged: (_) => EasyDebounce.debounce(
                            '_model.hreRecievedInputTextController',
                            Duration(milliseconds: 2000),
                            () async {
                              FFAppState().hraExemption = double.parse(
                                  _model.hreRecievedInputTextController.text);
                              safeSetState(() {});
                            },
                          ),
                          autofocus: false,
                          textInputAction: TextInputAction.next,
                          obscureText: false,
                          decoration: InputDecoration(
                            labelText: 'HRA Recieved',
                            labelStyle: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  font: GoogleFonts.readexPro(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).error,
                                  fontSize: 20.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                            hintStyle: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  font: GoogleFonts.readexPro(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                            errorStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.readexPro(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).error,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).alternate,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).primary,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            errorBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).error,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            focusedErrorBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).error,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.readexPro(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 23.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          validator: _model
                              .hreRecievedInputTextControllerValidator
                              .asValidator(context),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp('[0-9]'))
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            20.0, 30.0, 20.0, 0.0),
                        child: TextFormField(
                          controller:
                              _model.specialAllowanceInputTextController,
                          focusNode: _model.specialAllowanceInputFocusNode,
                          onChanged: (_) => EasyDebounce.debounce(
                            '_model.specialAllowanceInputTextController',
                            Duration(milliseconds: 2000),
                            () async {
                              FFAppState().specialAllowanceExemption =
                                  double.parse(_model
                                      .specialAllowanceInputTextController
                                      .text);
                              safeSetState(() {});
                            },
                          ),
                          autofocus: false,
                          textInputAction: TextInputAction.next,
                          obscureText: false,
                          decoration: InputDecoration(
                            labelText: 'Special Allowance',
                            labelStyle: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  font: GoogleFonts.readexPro(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).error,
                                  fontSize: 20.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                            hintStyle: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  font: GoogleFonts.readexPro(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).alternate,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).primary,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            errorBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).error,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            focusedErrorBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).error,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.readexPro(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 23.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          validator: _model
                              .specialAllowanceInputTextControllerValidator
                              .asValidator(context),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp('[0-9]'))
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            20.0, 30.0, 20.0, 0.0),
                        child: TextFormField(
                          controller:
                              _model.dearnessAllowanceInputTextController,
                          focusNode: _model.dearnessAllowanceInputFocusNode,
                          onChanged: (_) => EasyDebounce.debounce(
                            '_model.dearnessAllowanceInputTextController',
                            Duration(milliseconds: 2000),
                            () async {
                              FFAppState().dearnessAllowanceExemption =
                                  double.parse(_model
                                      .dearnessAllowanceInputTextController
                                      .text);
                              safeSetState(() {});
                            },
                          ),
                          autofocus: false,
                          textInputAction: TextInputAction.next,
                          obscureText: false,
                          decoration: InputDecoration(
                            labelText: 'Dearness Allowance',
                            labelStyle: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  font: GoogleFonts.readexPro(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).error,
                                  fontSize: 20.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                            hintStyle: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  font: GoogleFonts.readexPro(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).alternate,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).primary,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            errorBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).error,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            focusedErrorBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).error,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.readexPro(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 23.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          validator: _model
                              .dearnessAllowanceInputTextControllerValidator
                              .asValidator(context),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp('[0-9]'))
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            20.0, 30.0, 20.0, 0.0),
                        child: TextFormField(
                          controller: _model.epfContributionInputTextController,
                          focusNode: _model.epfContributionInputFocusNode,
                          onChanged: (_) => EasyDebounce.debounce(
                            '_model.epfContributionInputTextController',
                            Duration(milliseconds: 2000),
                            () async {
                              FFAppState().epfContributionExemption =
                                  double.parse(_model
                                      .epfContributionInputTextController.text);
                              safeSetState(() {});
                            },
                          ),
                          autofocus: false,
                          textInputAction: TextInputAction.next,
                          obscureText: false,
                          decoration: InputDecoration(
                            labelText: 'EPF Contribution By Self',
                            labelStyle: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  font: GoogleFonts.readexPro(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).error,
                                  fontSize: 20.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                            hintStyle: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  font: GoogleFonts.readexPro(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).alternate,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).primary,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            errorBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).error,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            focusedErrorBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).error,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.readexPro(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 23.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          validator: _model
                              .epfContributionInputTextControllerValidator
                              .asValidator(context),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp('[0-9]'))
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            20.0, 30.0, 20.0, 0.0),
                        child: TextFormField(
                          controller: _model.otherExemptionInputTextController,
                          focusNode: _model.otherExemptionInputFocusNode,
                          onChanged: (_) => EasyDebounce.debounce(
                            '_model.otherExemptionInputTextController',
                            Duration(milliseconds: 2000),
                            () async {
                              FFAppState().otherExemption = double.parse(_model
                                  .otherExemptionInputTextController.text);
                              safeSetState(() {});
                            },
                          ),
                          autofocus: false,
                          textInputAction: TextInputAction.done,
                          obscureText: false,
                          decoration: InputDecoration(
                            labelText: 'Other Exemptions',
                            labelStyle: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  font: GoogleFonts.readexPro(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).error,
                                  fontSize: 20.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                            hintStyle: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  font: GoogleFonts.readexPro(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).alternate,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).primary,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            errorBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).error,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            focusedErrorBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).error,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.readexPro(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 23.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          validator: _model
                              .otherExemptionInputTextControllerValidator
                              .asValidator(context),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp('[0-9]'))
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            20.0, 100.0, 20.0, 30.0),
                        child: FFButtonWidget(
                          onPressed: () async {
                            if (_model.formKey.currentState == null ||
                                !_model.formKey.currentState!.validate()) {
                              return;
                            }
                            FFAppState().incomeComponents = [];
                            safeSetState(() {});
                            FFAppState().calculatedTax = 0.0;
                            FFAppState().calculatedTaxAfterCess = 0.0;
                            FFAppState().calculatedTaxAfterCessOld = 0.0;
                            FFAppState().calculatedTaxOld = 0.0;
                            FFAppState().cess = 0.0;
                            FFAppState().cessOld = 0.0;
                            safeSetState(() {});
                            _model.tempTaxableAmount = 0.0;
                            _model.loopCounter = 0;
                            safeSetState(() {});
                            FFAppState().showFirstContainer = true;
                            safeSetState(() {});
                            FFAppState().grossIncome =
                                FFAppState().annualIncome +
                                    FFAppState().savingInterestIncome +
                                    FFAppState().depositInterestIncome +
                                    FFAppState().rentalIncome +
                                    FFAppState().otherIncome;
                            safeSetState(() {});
                            FFAppState().taxableIncome =
                                FFAppState().grossIncome -
                                    FFAppConstants.newRegimeStandardDeduction;
                            FFAppState().taxableIncomeOld =
                                FFAppState().grossIncome -
                                    FFAppState().basicDeduction -
                                    FFAppState().medicalInsuranceDeduction -
                                    FFAppState().educationalInterestDeduction -
                                    FFAppState().npsDeduction -
                                    FFAppState().savingsAccountDeduction -
                                    FFAppState().charityDonationDeduction -
                                    FFAppState().houseInterestDeduction -
                                    FFAppState().otherDeduction -
                                    FFAppState().hraExemption -
                                    FFAppState().specialAllowanceExemption -
                                    FFAppState().dearnessAllowanceExemption -
                                    FFAppState().epfContributionExemption -
                                    FFAppState().otherExemption -
                                    FFAppConstants.oldRegimeStandardDeduction;
                            safeSetState(() {});
                            if (FFAppState().taxableIncome >
                                FFAppConstants.newTaxableIncome) {
                              while (_model.loopCounter <
                                  FFAppState().newRegimeSlab.length) {
                                _model.newRegimeSlabList = FFAppState()
                                    .newRegimeSlab
                                    .elementAtOrNull(_model.loopCounter);
                                safeSetState(() {});
                                _model.loopCounter = _model.loopCounter + 1;
                                safeSetState(() {});
                                if (FFAppState().taxableIncome >
                                    getJsonField(
                                      _model.newRegimeSlabList,
                                      r'''$.lower_limit''',
                                    )) {
                                  if ((FFAppState().taxableIncome >
                                          getJsonField(
                                            _model.newRegimeSlabList,
                                            r'''$.upper_limit''',
                                          )) &&
                                      valueOrDefault<bool>(
                                        getJsonField(
                                              _model.newRegimeSlabList,
                                              r'''$.upper_limit''',
                                            ) !=
                                            getJsonField(
                                              FFAppState()
                                                  .newRegimeSlab
                                                  .lastOrNull,
                                              r'''$.upper_limit''',
                                            ),
                                        false,
                                      )) {
                                    _model.tempTaxableAmount = (getJsonField(
                                              _model.newRegimeSlabList,
                                              r'''$.upper_limit''',
                                            ) -
                                            getJsonField(
                                              _model.newRegimeSlabList,
                                              r'''$.lower_limit''',
                                            ))
                                        .toDouble();
                                    safeSetState(() {});
                                  } else {
                                    _model.tempTaxableAmount =
                                        FFAppState().taxableIncome -
                                            getJsonField(
                                              _model.newRegimeSlabList,
                                              r'''$.lower_limit''',
                                            ).toInt();
                                    safeSetState(() {});
                                  }

                                  FFAppState().calculatedTax =
                                      FFAppState().calculatedTax +
                                          (_model.tempTaxableAmount *
                                              (getJsonField(
                                                    _model.newRegimeSlabList,
                                                    r'''$.rate''',
                                                  ) /
                                                  100));
                                  safeSetState(() {});
                                  FFAppState().cess =
                                      FFAppState().calculatedTax *
                                          (FFAppConstants.cessRate / 100);
                                  safeSetState(() {});
                                  FFAppState().calculatedTaxAfterCess =
                                      ((FFAppState().calculatedTax +
                                                  FFAppState().cess)
                                              .round())
                                          .toDouble();
                                  safeSetState(() {});
                                }
                              }
                            } else {
                              FFAppState().calculatedTax = 0.0;
                              safeSetState(() {});
                            }

                            _model.loopCounter = 0;
                            _model.tempTaxableAmount = 0.0;
                            safeSetState(() {});
                            if (FFAppState().taxableIncomeOld >
                                FFAppConstants.oldTaxableIncome) {
                              if (FFAppState().age ==
                                  'Below 60 Years (Regular Citizen)') {
                                FFAppState().currentOldRegimeSlab = FFAppState()
                                    .oldRegimeSlabLess60
                                    .toList()
                                    .cast<dynamic>();
                                safeSetState(() {});
                                _model.oldRegimeSlabUpperLimit = getJsonField(
                                  FFAppState().oldRegimeSlabLess60.lastOrNull,
                                  r'''$.upper_limit''',
                                );
                                safeSetState(() {});
                              } else if (FFAppState().age ==
                                  'B/W 60 to 80 Years (Senior Citizen)') {
                                FFAppState().currentOldRegimeSlab = FFAppState()
                                    .oldRegimeSlabMore60Less80
                                    .toList()
                                    .cast<dynamic>();
                                safeSetState(() {});
                                _model.oldRegimeSlabUpperLimit = getJsonField(
                                  FFAppState()
                                      .oldRegimeSlabMore60Less80
                                      .lastOrNull,
                                  r'''$.upper_limit''',
                                );
                                safeSetState(() {});
                              } else {
                                FFAppState().currentOldRegimeSlab = FFAppState()
                                    .oldRegimeSlabMore80
                                    .toList()
                                    .cast<dynamic>();
                                safeSetState(() {});
                                _model.oldRegimeSlabUpperLimit = getJsonField(
                                  FFAppState().oldRegimeSlabMore80.lastOrNull,
                                  r'''$.upper_limit''',
                                );
                                safeSetState(() {});
                              }

                              while (_model.loopCounter <
                                  FFAppState().currentOldRegimeSlab.length) {
                                _model.oldRegimeSlabList = FFAppState()
                                    .currentOldRegimeSlab
                                    .elementAtOrNull(_model.loopCounter);
                                safeSetState(() {});
                                _model.loopCounter = _model.loopCounter + 1;
                                safeSetState(() {});
                                if (FFAppState().taxableIncomeOld >
                                    getJsonField(
                                      _model.oldRegimeSlabList,
                                      r'''$.lower_limit''',
                                    )) {
                                  if ((FFAppState().taxableIncomeOld >
                                          getJsonField(
                                            _model.oldRegimeSlabList,
                                            r'''$.upper_limit''',
                                          )) &&
                                      valueOrDefault<bool>(
                                        getJsonField(
                                              _model.oldRegimeSlabList,
                                              r'''$.upper_limit''',
                                            ) !=
                                            _model.oldRegimeSlabUpperLimit,
                                        false,
                                      )) {
                                    _model.tempTaxableAmount = (getJsonField(
                                              _model.oldRegimeSlabList,
                                              r'''$.upper_limit''',
                                            ) -
                                            getJsonField(
                                              _model.oldRegimeSlabList,
                                              r'''$.lower_limit''',
                                            ))
                                        .toDouble();
                                    safeSetState(() {});
                                  } else {
                                    _model.tempTaxableAmount =
                                        FFAppState().taxableIncomeOld -
                                            getJsonField(
                                              _model.oldRegimeSlabList,
                                              r'''$.lower_limit''',
                                            ).toInt();
                                    safeSetState(() {});
                                  }

                                  FFAppState().calculatedTaxOld =
                                      FFAppState().calculatedTaxOld +
                                          (_model.tempTaxableAmount *
                                              (getJsonField(
                                                    _model.oldRegimeSlabList,
                                                    r'''$.rate''',
                                                  ) /
                                                  100));
                                  safeSetState(() {});
                                  FFAppState().cessOld =
                                      FFAppState().calculatedTaxOld *
                                          (FFAppConstants.cessRate / 100);
                                  safeSetState(() {});
                                  FFAppState().calculatedTaxAfterCessOld =
                                      ((FFAppState().calculatedTaxOld +
                                                  FFAppState().cessOld)
                                              .round())
                                          .toDouble();
                                  safeSetState(() {});
                                }
                              }

                              safeSetState(() {});
                            } else {
                              FFAppState().calculatedTaxOld = 0.0;
                              safeSetState(() {});
                            }

                            await TaxCollectionsRecord.createDoc(
                              currentUserReference!,
                              id: getCurrentTimestamp.toString(),
                            ).set(createTaxCollectionsRecordData(
                              annualIncome: FFAppState().annualIncome,
                              savingIncome: FFAppState().savingInterestIncome,
                              depositIncome: FFAppState().depositInterestIncome,
                              rentalIncome: FFAppState().rentalIncome,
                              otherIncome: FFAppState().otherIncome,
                              totalIncome: FFAppState().grossIncome,
                              basicDeduction: FFAppState().basicDeduction,
                              medicalDeduction:
                                  FFAppState().medicalInsuranceDeduction,
                              educationalDeduction:
                                  FFAppState().educationalInterestDeduction,
                              npsDeduction: FFAppState().npsDeduction,
                              savingDeduction:
                                  FFAppState().savingsAccountDeduction,
                              charityDeduction:
                                  FFAppState().charityDonationDeduction,
                              houseinterestDeduction:
                                  FFAppState().houseInterestDeduction,
                              otherDeduction: FFAppState().otherDeduction,
                              totalDeduction: FFAppState().basicDeduction +
                                  FFAppState().medicalInsuranceDeduction +
                                  FFAppState().educationalInterestDeduction +
                                  FFAppState().npsDeduction +
                                  FFAppState().savingsAccountDeduction +
                                  FFAppState().charityDonationDeduction +
                                  FFAppState().houseInterestDeduction +
                                  FFAppState().otherDeduction,
                              hraExemption: FFAppState().hraExemption,
                              specialExemption:
                                  FFAppState().specialAllowanceExemption,
                              dearnessExemption:
                                  FFAppState().dearnessAllowanceExemption,
                              epfExemption:
                                  FFAppState().epfContributionExemption,
                              otherExemption: FFAppState().otherExemption,
                              totalExemption: FFAppState().hraExemption +
                                  FFAppState().specialAllowanceExemption +
                                  FFAppState().dearnessAllowanceExemption +
                                  FFAppState().epfContributionExemption +
                                  FFAppState().otherExemption,
                              taxableIncome: FFAppState().taxableIncome,
                              taxableIncomeold: FFAppState().taxableIncomeOld,
                              calculatedTaxAfterCess:
                                  FFAppState().calculatedTaxAfterCess,
                              cess: FFAppState().cess,
                              calculatedTaxAftercessold:
                                  FFAppState().calculatedTaxAfterCessOld,
                              cessold: FFAppState().cessOld,
                              timestamp: getCurrentTimestamp,
                              age: FFAppState().age,
                            ));

                            context.pushNamed(TaxResultPageWidget.routeName);
                          },
                          text: 'Calculate',
                          options: FFButtonOptions(
                            width: 120.0,
                            height: 50.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                24.0, 0.0, 24.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: Color(0xFF4B34A2),
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                                  font: GoogleFonts.readexPro(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: Colors.white,
                                  fontSize: 25.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                            elevation: 3.0,
                            borderSide: BorderSide(
                              color: Colors.transparent,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
