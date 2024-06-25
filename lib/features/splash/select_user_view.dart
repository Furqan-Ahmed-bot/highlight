import 'package:highlight/features/splash/provider/splash_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class SelectUserView extends StatelessWidget {
  const SelectUserView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 0.055.sw),
        children: [
          0.128.sh.verticalSpace,
          G.logoImageBox(),
          0.166.sh.verticalSpace,
          Text(
            AppStrings.selectUserTitle.toUpperCase(),
            style: context.headlineSmall,
            textAlign: TextAlign.center,
          ),
          0.047.sh.verticalSpace,
          CustomTextButton(
            text: AppStrings.signInAsAthlete,
            bgColor: context.secondary,
            onTap: () {
              AppConfig.userType = UserType.athlete;
              // ref.read(splashProvider.notifier).setUserType(UserType.athlete);
              Navigator.pushNamed(context, RouteName.preLogin);
            },
          ),
          0.032.sh.verticalSpace,
          CustomTextButton(
            text: AppStrings.signInAsBusiness,
            bgColor: context.secondary,
            onTap: () {
              AppConfig.userType = UserType.business;
              // ref.read(splashProvider.notifier).setUserType(UserType.business);
              Navigator.pushNamed(context, RouteName.preLogin);
            },
          ),
        ],
      ),
    );
  }
}
