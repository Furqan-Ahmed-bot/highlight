import 'package:highlight/resources/basic_export.dart';

class CustomTabBar {
  static Widget detault(BuildContext context, List<String> tabs,
      {TabController? tabController, Function(int)? onTap}) {
    return Container(
      height: 52.h,
      margin: EdgeInsets.only(
        // top: 30.h,
        left: 24.w,
        right: 24.w,
        bottom: 10.h,
      ),
      padding: EdgeInsets.all(5.h),
      decoration: BoxDecoration(
        color: context.onSecondary,
        borderRadius: BorderRadius.circular(
          7.r,
        ),
        border: Border.all(
          color: const Color(0X333A3A3C),
        ),
        boxShadow: [
          BoxShadow(
            blurRadius: 20,
            offset: const Offset(0, 4),
            color: context.surface.withOpacity(
              0.10,
            ),
          )
        ],
      ),
      child: TabBar(
        controller: tabController,
        onTap: onTap,
        tabs: List.generate(
          tabs.length,
          (i) => Tab(
            text: tabs[i].capatiliaze(),
          ),
        ),
      ),
    );
  }

  static Widget tabBar(
    BuildContext context, {
    required List<String> options,
    required int currentIndex,
    required Function(int) onChanged,
  }) {
    return Container(
      height: 52.h,
      padding: EdgeInsets.all(5.h),
      decoration: BoxDecoration(
        color: context.onSecondary,
        borderRadius: BorderRadius.circular(
          7.r,
        ),
        border: Border.all(
          color: const Color(0X333A3A3C),
        ),
        boxShadow: [
          BoxShadow(
            blurRadius: 20,
            offset: const Offset(0, 4),
            color: context.surface.withOpacity(
              0.10,
            ),
          )
        ],
      ),
      child: Row(
        children: List.generate(
          options.length,
          (i) => tab(context,
              label: options[i],
              onTap: () => onChanged(i),
              isSelected: currentIndex == i),
        ),
      ),
    );
  }

  static Widget tab(
    BuildContext context, {
    required String label,
    VoidCallback? onTap,
    required bool isSelected,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          decoration: BoxDecoration(
            color: isSelected ? context.secondary : null,
            borderRadius: BorderRadius.circular(
              4.r,
            ),
            border: Border.all(
              color: isSelected ? const Color(0X333A3A3C) : Colors.transparent,
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: context.titleLarge?.copyWith(
                fontWeight: FontWeight.w900,
                color: isSelected ? context.onPrimary : context.onBackground,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
