import 'package:highlight/features/business/business_create_profile/provider/business_create_profile_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class EditBusinessInfoView extends ConsumerWidget {
  EditBusinessInfoView({super.key});
  final TextEditingController dobController = TextEditingController();
  ValueNotifier<String?> selectedIndustry = ValueNotifier(null);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authProvider = ref.watch(businessCreateProfileProvider);
    final authController = ref.read(businessCreateProfileProvider.notifier);

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.editBusinessProfile,
        titleColor: context.primaryContainer,
        actionStr: AppStrings.save,
        onActionTap: () => Navigator.pop(context),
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
    );
  }
}
