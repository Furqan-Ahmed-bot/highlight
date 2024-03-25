import 'package:highlight/features/athlete/auth/provider/auth_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class SelectUserView extends ConsumerWidget {
  const SelectUserView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 0.055.sw),
        children: [
          0.128.sh.verticalSpace,
          G.logoImageBox(),
          0.166.sh.verticalSpace,
          Text(
            AppStrings.selectUserTitle.toUpperCase(),
            style: textStyles.headlineSmall,
            textAlign: TextAlign.center,
          ),
          0.047.sh.verticalSpace,
          CustomTextButton(
            text: AppStrings.signInAsAthlete,
            bgColor: colors.secondary,
            onTap: () {
              ref
                  .read(authProviderNotifier.notifier)
                  .setUserType(UserType.athlete);
              Navigator.pushNamed(context, RouteName.preLogin);
            },
          ),
          0.032.sh.verticalSpace,
          CustomTextButton(
            text: AppStrings.signInAsBusiness,
            bgColor: colors.secondary,
            onTap: () {
              ref
                  .read(authProviderNotifier.notifier)
                  .setUserType(UserType.business);
              // Navigator.pushNamed(context, RouteName.preLogin);
            },
          ),
        ],
      ),
    );
  }
}
