import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '/auth/base_auth_user_provider.dart';

import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) => appStateNotifier.loggedIn
          ? HomePageWidget()
          : AuthLoadingScreenWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => appStateNotifier.loggedIn
              ? HomePageWidget()
              : AuthLoadingScreenWidget(),
        ),
        FFRoute(
          name: AuthWelcomeScreenWidget.routeName,
          path: AuthWelcomeScreenWidget.routePath,
          builder: (context, params) => AuthWelcomeScreenWidget(),
        ),
        FFRoute(
          name: AuthCreateWidget.routeName,
          path: AuthCreateWidget.routePath,
          builder: (context, params) => AuthCreateWidget(),
        ),
        FFRoute(
          name: AuthLoginWidget.routeName,
          path: AuthLoginWidget.routePath,
          builder: (context, params) => AuthLoginWidget(),
        ),
        FFRoute(
          name: AuthForgotPassworWidget.routeName,
          path: AuthForgotPassworWidget.routePath,
          builder: (context, params) => AuthForgotPassworWidget(),
        ),
        FFRoute(
          name: HomePageWidget.routeName,
          path: HomePageWidget.routePath,
          builder: (context, params) => HomePageWidget(),
        ),
        FFRoute(
          name: CalculateTaxWidget.routeName,
          path: CalculateTaxWidget.routePath,
          builder: (context, params) => CalculateTaxWidget(),
        ),
        FFRoute(
          name: CalculateTax3Widget.routeName,
          path: CalculateTax3Widget.routePath,
          builder: (context, params) => CalculateTax3Widget(),
        ),
        FFRoute(
          name: CalculateTax4Widget.routeName,
          path: CalculateTax4Widget.routePath,
          builder: (context, params) => CalculateTax4Widget(),
        ),
        FFRoute(
          name: CalculateTax2Widget.routeName,
          path: CalculateTax2Widget.routePath,
          builder: (context, params) => CalculateTax2Widget(),
        ),
        FFRoute(
          name: TaxResultPageWidget.routeName,
          path: TaxResultPageWidget.routePath,
          builder: (context, params) => TaxResultPageWidget(),
        ),
        FFRoute(
          name: ReportTaxWidget.routeName,
          path: ReportTaxWidget.routePath,
          builder: (context, params) => ReportTaxWidget(),
        ),
        FFRoute(
          name: PlanTaxWidget.routeName,
          path: PlanTaxWidget.routePath,
          builder: (context, params) => PlanTaxWidget(),
        ),
        FFRoute(
          name: TaxHistoryWidget.routeName,
          path: TaxHistoryWidget.routePath,
          builder: (context, params) => TaxHistoryWidget(),
        ),
        FFRoute(
          name: TaxHistoryDetailsWidget.routeName,
          path: TaxHistoryDetailsWidget.routePath,
          builder: (context, params) => TaxHistoryDetailsWidget(
            taxDetailsRecieve: params.getParam(
              'taxDetailsRecieve',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['users', 'tax_collections'],
            ),
          ),
        ),
        FFRoute(
          name: AppSettingsPageWidget.routeName,
          path: AppSettingsPageWidget.routePath,
          builder: (context, params) => AppSettingsPageWidget(),
        ),
        FFRoute(
          name: LoadingScreenWidget.routeName,
          path: LoadingScreenWidget.routePath,
          builder: (context, params) => LoadingScreenWidget(),
        ),
        FFRoute(
          name: HelpAndSupportPageWidget.routeName,
          path: HelpAndSupportPageWidget.routePath,
          builder: (context, params) => HelpAndSupportPageWidget(),
        ),
        FFRoute(
          name: AboutPageWidget.routeName,
          path: AboutPageWidget.routePath,
          builder: (context, params) => AboutPageWidget(),
        ),
        FFRoute(
          name: AuthLoginPhoneWidget.routeName,
          path: AuthLoginPhoneWidget.routePath,
          builder: (context, params) => AuthLoginPhoneWidget(),
        ),
        FFRoute(
          name: AuthPhoneOTPWidget.routeName,
          path: AuthPhoneOTPWidget.routePath,
          builder: (context, params) => AuthPhoneOTPWidget(),
        ),
        FFRoute(
          name: OnboardingScreen1Widget.routeName,
          path: OnboardingScreen1Widget.routePath,
          builder: (context, params) => OnboardingScreen1Widget(),
        ),
        FFRoute(
          name: OnBoardingScreenWidget.routeName,
          path: OnBoardingScreenWidget.routePath,
          builder: (context, params) => OnBoardingScreenWidget(),
        ),
        FFRoute(
          name: OnBoardingScreenCopyWidget.routeName,
          path: OnBoardingScreenCopyWidget.routePath,
          builder: (context, params) => OnBoardingScreenCopyWidget(),
        ),
        FFRoute(
          name: AuthCreateAccountWidget.routeName,
          path: AuthCreateAccountWidget.routePath,
          builder: (context, params) => AuthCreateAccountWidget(),
        ),
        FFRoute(
          name: AuthLoginAccountWidget.routeName,
          path: AuthLoginAccountWidget.routePath,
          builder: (context, params) => AuthLoginAccountWidget(),
        ),
        FFRoute(
          name: AuthLoginPasswordWidget.routeName,
          path: AuthLoginPasswordWidget.routePath,
          builder: (context, params) => AuthLoginPasswordWidget(),
        ),
        FFRoute(
          name: TermsConditionsPageWidget.routeName,
          path: TermsConditionsPageWidget.routePath,
          builder: (context, params) => TermsConditionsPageWidget(),
        ),
        FFRoute(
          name: PrivacyPolicyPageWidget.routeName,
          path: PrivacyPolicyPageWidget.routePath,
          builder: (context, params) => PrivacyPolicyPageWidget(),
        ),
        FFRoute(
          name: AuthPasswordWidget.routeName,
          path: AuthPasswordWidget.routePath,
          builder: (context, params) => AuthPasswordWidget(
            isLogin: params.getParam(
              'isLogin',
              ParamType.bool,
            ),
            email: params.getParam(
              'email',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: AuthLoadingScreenWidget.routeName,
          path: AuthLoadingScreenWidget.routePath,
          builder: (context, params) => AuthLoadingScreenWidget(),
        ),
        FFRoute(
          name: AuthForgotPasswordWidget.routeName,
          path: AuthForgotPasswordWidget.routePath,
          builder: (context, params) => AuthForgotPasswordWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/authLoadingScreen';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Container(
                  color: FlutterFlowTheme.of(context).primaryBackground,
                  child: Center(
                    child: Image.asset(
                      'assets/images/Kardaata_main_logo.png',
                      width: 300.0,
                      height: 300.0,
                      fit: BoxFit.contain,
                    ),
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  name: state.name,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    curve: transitionInfo.transitionType ==
                            PageTransitionType.scale
                        ? const Interval(0.0, 0.5)
                        : Curves.linear,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(
                  key: state.pageKey, name: state.name, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
