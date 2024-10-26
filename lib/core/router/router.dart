import 'package:cavair_descktop/core/router/app_routes.dart';

import 'package:cavair_descktop/features/home/view/home_page.dart';
import 'package:cavair_descktop/features/tabs/articles_tab/articles_tab.dart';
import 'package:cavair_descktop/features/tabs/home_tab/view/home_tab_page.dart';
import 'package:cavair_descktop/features/tabs/menu_tab/view/menu_tab_page.dart';
import 'package:cavair_descktop/features/tabs/orders_tab/orders_tab.dart';
import 'package:cavair_descktop/test_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorHomeTabKey =
    GlobalKey<NavigatorState>(debugLabel: 'shellHome');
final _shellNavigatorOrdersTabKey =
    GlobalKey<NavigatorState>(debugLabel: 'shellOrders');
final _shellNavigatorMenuTabKey =
    GlobalKey<NavigatorState>(debugLabel: 'shellMenu');
final _shellNavigatorArticlesTabKey =
    GlobalKey<NavigatorState>(debugLabel: 'shellArticles');

GoRouter geRouter({String? initialRoute}) => GoRouter(
      initialLocation: initialRoute ?? '/',
      routes: [
        GoRoute(
          path: AppRoutes.testPage,
          builder: (context, state) => const TestPage(),
        ),
        // GoRoute(
        //   path: AppRoutes.auth,
        //   builder: (context, state) => const AuthPage(),
        // ),
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            return HomePage(navigationShell: navigationShell);
          },
          branches: [
            StatefulShellBranch(
              navigatorKey: _shellNavigatorHomeTabKey,
              routes: [
                GoRoute(
                  path: AppRoutes.homeTab,
                  pageBuilder: (context, state) => const NoTransitionPage(
                    child: HomeTabPage(),
                  ),
                  routes: [],
                ),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: _shellNavigatorOrdersTabKey,
              routes: [
                GoRoute(
                  path: AppRoutes.ordersTab,
                  pageBuilder: (context, state) => const NoTransitionPage(
                    child: OrdersTabPage(),
                  ),
                  routes: [],
                ),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: _shellNavigatorMenuTabKey,
              routes: [
                GoRoute(
                  path: AppRoutes.menusTab,
                  pageBuilder: (context, state) => const NoTransitionPage(
                    child: MenuTabPage(),
                  ),
                  routes: [],
                ),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: _shellNavigatorArticlesTabKey,
              routes: [
                GoRoute(
                  path: AppRoutes.articlesTab,
                  pageBuilder: (context, state) => const NoTransitionPage(
                    child: ArticlesTabPage(),
                  ),
                  routes: [],
                ),
              ],
            ),
          ],
        ),
      ],
    );
