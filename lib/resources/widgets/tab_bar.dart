import 'package:highlight/resources/basic_export.dart';

class CustomTabBar {
  static Widget detault(context, List<String> tabs) {
    final colors = Theme.of(context).colorScheme;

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
        color: colors.onSecondary,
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
            color: colors.surface.withOpacity(
              0.10,
            ),
          )
        ],
      ),
      child: TabBar(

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
    context, {
    required List<String> options,
    required int currentIndex,
    required Function(int) onChanged,
  }) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      height: 52.h,
      padding: EdgeInsets.all(5.h),
      decoration: BoxDecoration(
        color: colors.onSecondary,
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
            color: colors.surface.withOpacity(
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
    context, {
    required String label,
    VoidCallback? onTap,
    required bool isSelected,
  }) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          decoration: BoxDecoration(
            color: isSelected ? colors.secondary : null,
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
              style: textStyles.titleLarge?.copyWith(
                fontWeight: FontWeight.w900,
                color: isSelected ? colors.onPrimary : colors.onBackground,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
