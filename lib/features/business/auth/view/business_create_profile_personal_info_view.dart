import 'package:highlight/features/business/auth/provider/business_auth_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessCreateProfilePersonalInfoView extends ConsumerWidget {
  BusinessCreateProfilePersonalInfoView({super.key});
  final TextEditingController dobController = TextEditingController();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authProvider = ref.watch(businessAuthProvider);
    final authController = ref.read(businessAuthProvider.notifier);

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.createProfile,
        titleColor: context.primaryContainer,
        actionStr: '1/2',
        onLeadingTap: () async {
          if (!Navigator.canPop(context)) {
            Navigator.pushReplacementNamed(
              context,
              RouteName.selectUser,
            );
          } else {
            Navigator.pop(context);
          }
          await UserAuth().clear();
        },
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 0.055.sw, vertical: 34.h),
        children: [
          Center(
              child: ProfilePicture(
            file: authProvider.profilePicture,
            onTap: () async {
              await HelperFuctions.pickImage().then((value) {
                if (value != null) {
                  authController.setProfilePicture(value);
                }
              });
            },
          )),
          50.h.verticalSpace,
          AuthTextField(
            hint: AppStrings.enterFullName,
            label: AppStrings.fullName,
            icon: AppAssets.svg.profileGrey,
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            hint: AppStrings.enterDOB,
            label: AppStrings.dobLabel,
            controller: dobController,
            icon: AppAssets.svg.calendarGrey,
            readOnly: true,
            initialValue: HelperFuctions.getFormattedDate(
                authProvider.dob ?? DateTime.now()),
            onTap: () async {
              await HelperFuctions.selectDate(context).then((value) {
                if (value != null) {
                  G.Log(value);
                  authController.setDob(value);
                  dobController.text = HelperFuctions.getFormattedDate(value);
                  G.Log('select Dob  ${authProvider.dob}');
                }
              });
            },
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            hint: AppStrings.enterAddress,
            label: AppStrings.address,
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            hint: AppStrings.enterPhone,
            label: AppStrings.phoneNum,
            icon: AppAssets.svg.phoneGrey,
          ),
          0.016.h.verticalSpace,
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          left: 0.055.sw,
          right: 0.055.sw,
          bottom: 0.035.sh,
          top: 0.016.sh,
        ),
        child: CustomTextButton(
          onTap: () => Navigator.pushNamed(
            context,
            RouteName.businessCreateProfileBusinessInfo,
          ),
          bgColor: context.primary,
          text: AppStrings.continueStr,
        ),
      ),
    );
  }
}
