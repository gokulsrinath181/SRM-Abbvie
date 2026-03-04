part of '../page.dart';

class _NavigationMenu extends StatefulWidget {
  const _NavigationMenu();



  @override
  State<_NavigationMenu> createState() => _NavigationMenuState();
}

// ... imports and boilerplate ...

class _NavigationMenuState extends State<_NavigationMenu> {
  bool _isListenerAdded = false;


  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isListenerAdded) {
      // This listener ensures the sidebar "re-paints" whenever the URL changes
      AutoRouterDelegate.of(context).addListener(() {
        if (mounted) setState(() {});
      });
      _isListenerAdded = true;
    }
  }

  void _onTabTap(PageRouteInfo<dynamic> route) {
    context.pushRoute(route);
  }



  @override
  Widget build(BuildContext context) {
    // 1. GET THE CURRENT URL STATE HERE

    final currentUrl = AutoRouterDelegate.of(context).urlState.path;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        // --- LOGO SECTION ---
        Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 10),
            child: Image.asset(
              'assets/icons/Abbvie-removebg.webp',
              height: 120,
              width: 127,
            ),
          ),
        ),
        const SizedBox(height: 40),



        // 2. USE THE SELECTION LOGIC FOR EACH ITEM
        _MenuItem(
          iconPath: ProjectAssets.icons.stack.path,
          // If URL contains 'CPA-dashboard', this stays "Stable" (selected)
          isSelected: currentUrl == '/' || currentUrl.isEmpty || currentUrl.contains('CPA-dashboard'),
          onTap: () => _onTabTap(const CPADashboardPageRoute()),
          text: 'SQA UNIFIED Dashboard',
        ),

        _MenuItem(
          iconPath: ProjectAssets.icons.stack.path,
          isSelected: currentUrl.contains('dashboard-case'),
          onTap: () => _onTabTap(const DashboardcasepageRoute()),
          text: 'Unified QA & Delivery',
        ),



        _MenuItem(
          iconPath: ProjectAssets.icons.stack.path,
          isSelected: currentUrl.contains('StaticScreen'),
          onTap: () => _onTabTap(const StaticScreenRoute()),
          text: 'RDET Coverage',
        ),
        // _MenuItem(
        //   iconPath: ProjectAssets.icons.stack.path,
        //   isSelected: currentUrl.contains('Analyticspage'),
        //   onTap: () => _onTabTap(const AnalyticspageRoute()),
        //   text: 'Unified QA & Delivery',
        // ),

        const Spacer(),

        // --- SRMTECH LOGO ---
        Padding(
          padding: const EdgeInsets.only(left: 10, bottom: 10),
          child: Image.asset(
            'assets/icons/SRMlogo-webp.webp',
            width: 160,
            fit: BoxFit.contain,
          ),
        ),
      ],
    );
  }
}


class _MenuItem extends StatelessWidget { // Changed to StatelessWidget as hover state is gone
  const _MenuItem({
    required this.iconPath,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  final String iconPath;
  final String text;
  final void Function() onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: AnimatedContainer( // Removed AnimatedContainer as color is now static
        duration: const Duration(milliseconds: 200),
        width: 205,
        height: 42,
        margin: const EdgeInsets.only(bottom: 15),
        decoration: const BoxDecoration(
          color: Colors.transparent, // Always transparent
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(8),
            bottomRight: Radius.circular(8),
          ),
        ),
        child: Stack(
          children: [
            // --- THE WHITE SELECTION BAR (Anchor) ---
            AnimatedOpacity(
              duration: const Duration(milliseconds: 200),
              opacity: isSelected ? 1.0 : 0.0,
              child: Align(
                alignment: const Alignment(-2.0, -0.3),

                child: Container(
                  width: 7,
                  height: 34,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(4),
                      bottomRight: Radius.circular(4),
                    ),
                  ),
                ),
              ),
            ),

            // --- CONTENT ---
            Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: Row(
                children: <Widget>[
                  SvgPicture.asset(
                    iconPath,
                    width: 18,
                    height: 18,
                    colorFilter: ColorFilter.mode(
                      isSelected ? Colors.white : Colors.white.withOpacity(0.5),
                      BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    text,
                    style: TextStyles.myriadProSemiBold12DirtyWhite.copyWith(
                      color: isSelected ? Colors.white : Colors.white.withOpacity(0.7),
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
