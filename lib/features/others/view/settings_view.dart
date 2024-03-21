import 'package:highlight/resources/basic_export.dart';
import 'package:highlight/resources/widgets/bottom_sheet.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.auth(
        context,
        title: AppStrings.settings,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 0.055.sw),
        children: [
          settingTile(
            context,
            icon: AppAssets.svg.notificationNoBadge,
            title: AppStrings.pushNotifications,
          ),
          20.h.verticalSpace,
          settingTile(
            context,
            icon: AppAssets.svg.lockBlue,
            title: AppStrings.changePassword,
            onTap: () => Navigator.pushNamed(
              context,
              RouteName.updatePassword,
            ),
          ),
          20.h.verticalSpace,
          settingTile(
            context,
            icon: AppAssets.svg.bankBlue,
            title: AppStrings.bankDetails,
            onTap: () => Navigator.pushNamed(
              context,
              RouteName.athleteBankDetail,
            ),
          ),
          20.h.verticalSpace,
          settingTile(
            context,
            icon: AppAssets.svg.taxDocBlue,
            title: AppStrings.taxDocuments,
            onTap: () => Navigator.pushNamed(
              context,
              RouteName.taxDocument,
            ),
          ),
          20.h.verticalSpace,
          settingTile(
            context,
            icon: AppAssets.svg.taxDocBlue,
            title: AppStrings.taxVerification,
            onTap: () => CustomBottomSheet.taxVerification(context),
          ),
          20.h.verticalSpace,
          settingTile(
            context,
            icon: AppAssets.svg.privacyDocBlue,
            title: AppStrings.privacyP,
            onTap: () => Navigator.pushNamed(
              context,
              RouteName.privacyPolicy,
            ),
          ),
          20.h.verticalSpace,
          settingTile(
            context,
            icon: AppAssets.svg.termsDocBlue,
            title: AppStrings.termsAndC,
            onTap: () => Navigator.pushNamed(
              context,
              RouteName.termsAndConditions,
            ),
          ),
          20.h.verticalSpace,
          settingTile(
            context,
            icon: AppAssets.svg.reportBlue,
            title: AppStrings.aboutApp,
            onTap: () => Navigator.pushNamed(
              context,
              RouteName.aboutApp,
            ),
          ),
          20.h.verticalSpace,
          settingTile(
            context,
            icon: AppAssets.svg.binRed,
            title: AppStrings.deleteAccount,
            onTap: () => CustomDialog.delete(
              context,
              onDelete: () => Navigator.pushNamedAndRemoveUntil(
                  context, RouteName.selectUser, (route) => false),
            ),
          ),
        ],
      ),
    );
  }

  settingTile(
    BuildContext context, {
    required String icon,
    required String title,
    VoidCallback? onTap,
  }) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    ValueNotifier<bool> isNotificationOn = ValueNotifier(true);

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: colors.onPrimary,
          borderRadius: BorderRadius.circular(7.r),
          border: Border.all(
            color: colors.onInverseSurface.withOpacity(0.1),
          ),
          boxShadow: [
            BoxShadow(
                color: colors.surface.withOpacity(0.1),
                offset: const Offset(0, 4),
                blurRadius: 20)
          ],
        ),
        child: Row(
          children: [
            SizedBox(height: 24.h, width: 24.h, child: SvgPicture.asset(icon)),
            16.w.horizontalSpace,
            title == AppStrings.pushNotifications
                ? Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          title,
                          style: textStyles.titleMedium,
                        ),
                        ValueListenableBuilder(
                          valueListenable: isNotificationOn,
                          builder: (_, value, c) => CustomSwitch.green(
                            context,
                            value: value,
                            onTap: () => isNotificationOn.value =
                                !isNotificationOn.value,
                          ),
                        ),
                      ],
                    ),
                  )
                : Text(
                    title,
                    style: textStyles.titleMedium,
                  ),
          ],
        ),
      ),
    );
  }
}
