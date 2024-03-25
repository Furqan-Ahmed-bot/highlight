import 'package:highlight/features/athlete/auth/provider/athlete_auth_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class AthleteCreateProfilePersonalInfoView extends ConsumerWidget {
  AthleteCreateProfilePersonalInfoView({super.key});

  final TextEditingController dobController = TextEditingController();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authProvider = ref.watch(athleteAuthProvider);
    final authController = ref.read(athleteAuthProvider.notifier);

    return Scaffold(
      appBar: CustomAppBar.auth(context,
          title: AppStrings.createProfile,
          titleColor: Theme.of(context).colorScheme.primaryContainer,
          actionStr: '1/3'),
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
            hint: AppStrings.selectGender,
            label: AppStrings.gender,
            icon: AppAssets.images.genderGrey,
            iconH: 20.h,
            iconW: 20.w,
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            hint: AppStrings.enterAddress,
            label: AppStrings.address,
            icon: AppAssets.svg.locationGrey,
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            hint: AppStrings.enterPhone,
            label: AppStrings.phoneNum,
            icon: AppAssets.svg.phoneGrey,
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            hint: AppStrings.enterZoomID,
            label: AppStrings.zoomId,
            icon: AppAssets.svg.profileGrey,
          ),
          0.014.sh.verticalSpace,
          CustomTextButton(
            onTap: () => Navigator.pushNamed(
                context, RouteName.athleteCreateProfileAcademicInfo),
            text: AppStrings.continueStr,
          ),
          //  0.014.sh.verticalSpace,
        ],
      ),
    );
  }


}
