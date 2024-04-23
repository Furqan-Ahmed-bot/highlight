import 'package:highlight/features/business/auth/provider/business_auth_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessCreateProfileBusinessInfoView extends ConsumerWidget {
  BusinessCreateProfileBusinessInfoView({super.key});
  final TextEditingController dobController = TextEditingController();
  ValueNotifier<String?> selectedIndustry = ValueNotifier(null);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authProvider = ref.watch(businessAuthProvider);
    final authController = ref.read(businessAuthProvider.notifier);

    return Scaffold(
      appBar: CustomAppBar.primary(context,
          title: AppStrings.createProfile,
          titleColor: context.primaryContainer,
          actionStr: '2/2'),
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
            hint: AppStrings.enteryourorganizationname,
            label: AppStrings.organizationName,
          ),
          0.016.sh.verticalSpace,
          ValueListenableBuilder(
            valueListenable: selectedIndustry,
            builder: (_, value, c) {
              return AuthDropdown(
                label: AppStrings.industryType,
                hint: AppStrings.selectIndustryType,
                options: AppStrings.industryTypes,
                selectedOption: value,
                onChanged: (newVal) => selectedIndustry.value = newVal,
              );
            },
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            hint: AppStrings.enterFounded,
            label: AppStrings.founded,
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            hint: AppStrings.companyOverview,
            label: AppStrings.companyOverview,
            minLine: 5,
            maxLine: 5,
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            hint: AppStrings.enteryourbusinessPhoneNumber,
            label: AppStrings.businessPhoneNumber,
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            hint: AppStrings.enteryourbusinessemailaddress,
            label: AppStrings.businessEmailAddress,
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            hint: AppStrings.enteryourbusinesswebsite,
            label: AppStrings.businessWebsite,
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            hint: AppStrings.enterZoomID,
            label: AppStrings.zoomId,
            icon: AppAssets.svg.profileGrey,
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            hint: AppStrings.enterAddress,
            label: AppStrings.address,
          ),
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
          onTap: () => Navigator.pushNamedAndRemoveUntil(
              context, RouteName.businessMainHome, (route) => false),
          bgColor: context.primary,
          text: AppStrings.continueStr,
        ),
      ),
    );
  }
}
