import 'package:cavair_descktop/core/enums/order_type.dart';
import 'package:cavair_descktop/core/extensions/context.dart';
import 'package:cavair_descktop/core/extensions/string.dart';
import 'package:cavair_descktop/core/fake/order.dart';
import 'package:cavair_descktop/features/home/domain/entities/order/order.dart';
import 'package:cavair_descktop/features/home/domain/entities/side_bar_tab.dart';
import 'package:cavair_descktop/features/home/widgets/manual_order_side.dart';
import 'package:cavair_descktop/features/home/widgets/real_time_orders_side_bar.dart';
import 'package:cavair_descktop/features/home/widgets/selected_order_side.dart';
import 'package:cavair_descktop/features/tabs/manual_order_tab/manual_order_tab.dart';
import 'package:cavair_descktop/widgets/clickable_animation.dart';
import 'package:cavair_descktop/widgets/default_shadow.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class HomeBody extends HookWidget {
  const HomeBody({
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.body,
    super.key,
  });

  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final Widget body;

  // static List<SideBarTab> tabs = [
  //   const SideBarTab(title: 'Home', icon: Icons.home_filled, route: '/home'),
  //   const SideBarTab(
  //     title: 'Orders',
  //     icon: Icons.shopping_bag,
  //     route: '/orders',
  //   ),
  //   const SideBarTab(title: 'Menu', icon: Icons.menu, route: '/menu'),
  //   const SideBarTab(
  //     title: 'articles',
  //     icon: Icons.food_bank,
  //     route: '/articles',
  //   ),
  // ];

  // static List<Widget> pages = [
  //   const HomeTabPage(),
  //   const OrdersTabPage(),
  //   const MenuTabPage(),
  //   const ArticlesTabPage(),
  // ];

  @override
  Widget build(BuildContext context) {
    final selectedOrder = useState<Order?>(null);
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 700),
    );

    void onOrderSelected(Order order) {
      selectedOrder.value = order;
      Future.delayed(const Duration(milliseconds: 300), () {
        if (context.mounted) {
          animationController.forward();
        }
      });
    }

    void onSelectedOrderBackButtonClicked() {
      animationController.reverse();
      Future.delayed(const Duration(milliseconds: 700), () {
        if (context.mounted) {
          selectedOrder.value = null;
        }
      });
    }

    void onManualOrderClick() {
      context.read<ManualOrderTabCubit>().onManualOrderInitialization(
            Order(
              id: 0000,
              orderArticles: {
                fakeOrderArticle,
              },
              discount: 0,
              total: 0,
              note: '',
              orderType: OrderType.delivery,
            ),
          );
    }

    void onCancelClick() {
      context.read<ManualOrderTabCubit>().onManualOrderCancelation();
    }

    final showRealTimeOrders = selectedIndex != 3;
    return BlocBuilder<ManualOrderTabCubit, ManualOrderTabState>(
      builder: (context, manualOrderState) {
        return Padding(
          padding: const EdgeInsets.all(15),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              NavigationRail(
                selectedIndex: selectedIndex,
                onDestinationSelected: onDestinationSelected,
                labelType: NavigationRailLabelType.all,
                destinations: [
                  NavigationRailDestination(
                    label: Text('Home'.hardcoded),
                    icon: const Icon(Icons.home_filled),
                  ),
                  NavigationRailDestination(
                    label: Text('Orders'.hardcoded),
                    icon: const Icon(Icons.shopping_bag),
                  ),
                  NavigationRailDestination(
                    label: Text('Menus'.hardcoded),
                    icon: const Icon(Icons.menu),
                  ),
                  NavigationRailDestination(
                    label: Text('Articles'.hardcoded),
                    icon: const Icon(Icons.food_bank),
                  ),
                ],
              ),
              const VerticalDivider(thickness: 1, width: 1),

              // if (Responsive.isDesktop(context))
              //   const Sidebar()
              // else
              //   const TabSidebar(),

              // SideBarMenu(
              //   tabs: tabs,
              //   selectedTab: state.currentSelectedTab,
              //   onTabClick: onTabClick,
              //   onLogoutClick: () {},
              // ),
              const Gutter(),
              // Flexible(
              //   flex: 5,
              //   child: manualOrderState.selectedOrder != null
              //       ? const ManualOrderTabPage()
              //       : pages[selectedTabIndex],
              // ),
              Flexible(flex: 3, child: body),
              if (showRealTimeOrders)
                Flexible(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final width = constraints.maxWidth;
                      return Stack(
                        children: [
                          RealTimeOrdersSideBar(
                            onOrderSelected: onOrderSelected,
                            onManualOrderClick: onManualOrderClick,
                          ),
                          if (selectedOrder.value != null)
                            SelectedOrderSide(
                              width: width,
                              order: selectedOrder.value!,
                              onBackButtonClicked:
                                  onSelectedOrderBackButtonClicked,
                            )
                                .animate(
                                  controller: animationController,
                                  autoPlay: false,
                                )
                                .slideX(
                                  begin: width,
                                  end: 0,
                                ),
                          if (manualOrderState.selectedOrder != null)
                            ManualOrderSide(
                              order: manualOrderState.selectedOrder!,
                              width: width,
                              onCancelClick: onCancelClick,
                            ),
                        ],
                      );
                    },
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class SideBarMenu extends HookWidget {
  const SideBarMenu({
    required this.tabs,
    required this.selectedTab,
    required this.onTabClick,
    required this.onLogoutClick,
    super.key,
  });

  final List<SideBarTab> tabs;
  final SideBarTab selectedTab;
  final ValueChanged<SideBarTab> onTabClick;
  final VoidCallback onLogoutClick;

  @override
  Widget build(BuildContext context) {
    final height = context.height;
    final width = context.width;
    final isExtanded = useState(true);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: height,
      width: (isExtanded.value ? width * .15 : width * 0.09) + 15,
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: defaultShadow(),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Column(
              children: <Widget>[
                for (final tab in tabs)
                  TabIcon(
                    isExtanded: isExtanded.value,
                    tab: tab,
                    isSelected: tab.route == selectedTab.route,
                    onTap: () => onTabClick(tab),
                  ),
                const Spacer(),
                TabIcon(
                  isExtanded: isExtanded.value,
                  tab: const SideBarTab(
                    title: 'Logout',
                    icon: Icons.logout,
                    route: '/logout',
                  ),
                  onTap: onLogoutClick,
                ),
              ],
            ),
          ),
          Positioned(
            top: 15,
            right: 0,
            child: ClickableAnimation(
              onTap: () {
                isExtanded.value = !isExtanded.value;
              },
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: context.colorScheme.primary,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    bottomLeft: Radius.circular(12),
                  ),
                  boxShadow: defaultShadow(),
                ),
                child: Center(
                  child: Icon(
                    isExtanded.value
                        ? Icons.arrow_back_ios
                        : Icons.arrow_forward_ios,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TabIcon extends StatelessWidget {
  const TabIcon({
    required this.tab,
    this.isSelected = false,
    this.onTap,
    super.key,
    this.isExtanded = false,
  });

  final SideBarTab tab;
  final bool isSelected;

  final VoidCallback? onTap;
  final bool isExtanded;

  @override
  Widget build(BuildContext context) {
    final height = context.height;
    final width = context.width;
    return ClickableAnimation(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        margin: EdgeInsets.symmetric(
          vertical: height * .02,
          horizontal: width * .02,
        ),
        decoration: ShapeDecoration(
          color: isSelected ? context.colorScheme.secondary : null,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          shadows: isSelected ? defaultShadow() : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              tab.icon,
            ),
            if (isExtanded) const Gutter(),
            if (isExtanded)
              Text(
                tab.title,
                style: context.textTheme.bodyMedium,
              ),
          ],
        ),
      ),
    );
  }
}
