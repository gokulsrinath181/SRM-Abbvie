import 'package:auto_route/auto_route.dart';
import 'package:nippoexpress/presentation/page/files_upload/files_upload.dart';

import '../page/content_management_page/page.dart';
import '../page/dashboard_page/StaticScreen.dart';
import '../page/dashboard_page/analytics.dart';
import '../page/dashboard_page/components/signin_page.dart';
import '../page/dashboard_page/cpadash.dart';
import '../page/dashboard_page/dashcase.dart';
import '../page/dashboard_page/page.dart';
import '../page/main_page/page.dart';
import '../page/purchase_order/purchase_order.dart';
import '../page/user_loyalty_and_rewards_page/purchase_receipt_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.material();

  @override
  final List<AutoRoute> routes = [
    /// First screen when app launches (login)
    AutoRoute(page: SignInPageRoute.page, initial: true),

    /// Main shell / authenticated layout
    CustomRoute(
      page: MainRoute.page,
      transitionsBuilder: TransitionsBuilders.noTransition,
      children: <AutoRoute>[
        // ────────────────────────────────────────────────
        // ✅ NEW DEFAULT → CPA Dashboard loads by default
        // when user goes to the main screen (empty path)
        // ────────────────────────────────────────────────
        AutoRoute(
          path: 'CPA-dashboard',                           // ← this makes it the default child
          page: CPADashboardPageRoute.page,
          initial: true,                      // optional but very clear
        ),

        // Other tab / section routes (keep or remove as needed)
        AutoRoute(
          path: 'content-management',
          page: ContentManagementRoute.page,
        ),
        AutoRoute(
          path: 'purchase-receipt',
          page: PurchaseReceiptRoute.page,
        ),
        AutoRoute(
          path: 'dashboard-case',
          page: DashboardcasepageRoute.page,
        ),
        AutoRoute(
          path: 'AnalyticspageRoute',
          page: AnalyticspageRoute.page,
        ),
        AutoRoute(
          path: 'StaticScreen',
          page: StaticScreenRoute.page,
        ),

        // If you still want to keep sign-in accessible inside main (rare)
        // AutoRoute(path: 'sign-in', page: SignInPageRoute.page),

        // If you have purchase-order page ready → uncomment
        // AutoRoute(path: 'purchase-order', page: PurchaseOrderRoute.page),
      ],
    ),
  ];
}