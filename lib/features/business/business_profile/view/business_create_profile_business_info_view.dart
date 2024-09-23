import 'package:highlight/features/business/business_profile/provider/business_profile_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessCreateProfileBusinessInfoView extends ConsumerWidget {
  BusinessCreateProfileBusinessInfoView({super.key});
  final TextEditingController organizationNameController =
      TextEditingController();
       final TextEditingController industryTypeController =
      TextEditingController();
  final TextEditingController foundedController = TextEditingController();
  final TextEditingController companyOverviewController =
      TextEditingController();
  final TextEditingController businessPhoneController = TextEditingController();
  final TextEditingController businessEmailController = TextEditingController();
  final TextEditingController businessWebsiteController =
      TextEditingController();
  final TextEditingController zoomIdController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(businessProfileProvider);
    final controller = ref.read(businessProfileProvider.notifier);

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.createProfile,
        titleColor: context.primaryContainer,
        actionStr: '2/2',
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
      body: Form(
        key: formKey,
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 0.055.sw, vertical: 34.h),
          children: [
            AuthTextField(
              hint: AppStrings.enteryourorganizationname,
              label: AppStrings.organizationName,
              controller: organizationNameController,
              validation: (v) {
                if (v == null || v.isEmpty) {
                  return AppStrings.pleaseEnter(
                      AppStrings.organizationName.toLowerCase());
                }
                return null;
              },
            ),
            0.016.sh.verticalSpace,
            // AuthDropdown(
            //   label: AppStrings.industryType,
            //   hint: AppStrings.selectIndustryType,
            //   options: AppStrings.industryTypes,
            //   selectedOption: provider.selectedIndustry,
            //   onChanged: (newVal) => controller.setIndustry(newVal ?? ''),
            //   validation: (v) {
            //     if (v == null || v.isEmpty) {
            //       return AppStrings.pleaseSelectIndustry;
            //     }
            //     return null;
            //   },
            // ),
             AuthTextField(
              hint: AppStrings.industryType,
              label: AppStrings.selectIndustryType,
              controller: industryTypeController,
              // validation: (v) {
              //   if (v == null || v.isEmpty) {
              //     return AppStrings.pleaseEnter(
              //         AppStrings.organizationName.toLowerCase());
              //   }
              //   return null;
              // },
            ),
            0.016.sh.verticalSpace,
            AuthTextField(
              hint: AppStrings.enterFounded,
              label: AppStrings.founded,
              controller: foundedController,
              validation: (v) {
                if (v == null || v.isEmpty) {
                  return AppStrings.pleaseEnter(
                      AppStrings.founded.toLowerCase());
                }
                return null;
              },
            ),
            0.016.sh.verticalSpace,
            AuthTextField(
              hint: AppStrings.companyOverview,
              label: AppStrings.companyOverview,
              minLine: 5,
              maxLine: 5,
              controller: companyOverviewController,
              validation: (v) {
                if (v == null || v.isEmpty) {
                  return AppStrings.pleaseEnter(
                      AppStrings.companyOverview.toLowerCase());
                }
                return null;
              },
            ),
            0.016.sh.verticalSpace,
            AuthTextField(
              hint: AppStrings.enteryourbusinessPhoneNumber,
              label: AppStrings.businessPhoneNumber,
              controller: businessPhoneController,
              type: TextInputType.phone,
              maxLength: 10,
              validation: (v) {
                if (v == null || v.isEmpty) {
                  return AppStrings.pleaseEnter(
                      AppStrings.businessPhoneNumber.toLowerCase());
                }
                if (v.length < 10) {
                  return AppStrings.enterValidPhoneNumber;
                }
                return null;
              },
            ),
            0.016.sh.verticalSpace,
            AuthTextField(
              hint: AppStrings.enteryourbusinessemailaddress,
              label: AppStrings.businessEmailAddress,
              controller: businessEmailController,
              validation: (v) {
                if (v == null || v.isEmpty) {
                  return AppStrings.pleaseEnter(
                      AppStrings.businessEmailAddress.toLowerCase());
                }
                if (!v.isValidEmail()) {
                  return AppStrings.enterValidEmailError;
                }
                return null;
              },
            ),
            0.016.sh.verticalSpace,
            AuthTextField(
              hint: AppStrings.enteryourbusinesswebsite,
              label: AppStrings.businessWebsite,
              controller: businessWebsiteController,
              validation: (v) {
                if (v == null || v.isEmpty) {
                  return AppStrings.pleaseEnter(
                      AppStrings.businessWebsite.toLowerCase());
                }
                return null;
              },
            ),
            0.016.sh.verticalSpace,
            AuthTextField(
              hint: AppStrings.enterZoomID,
              label: AppStrings.zoomId,
              icon: AppAssets.svg.profileGrey,
              controller: zoomIdController,
              type: TextInputType.number,
              maxLength: 11,
              // validation: (v) {
              //   if (v == null || v.isEmpty) {
              //     return AppStrings.pleaseEnterYourZoomId;
              //   } else if (v.trim().length < 10) {
              //     return AppStrings.pleaseEnterValidZoomId;
              //   }
              //   return null;
              // },
            ),
            0.016.sh.verticalSpace,
            AuthTextField(
              hint: AppStrings.enterAddress,
              label: AppStrings.address,
              controller: addressController,
              validation: (v) {
                if (v == null || v.isEmpty) {
                  return AppStrings.pleaseEnter(
                      AppStrings.address.toLowerCase());
                }

                return null;
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          left: 0.055.sw,
          right: 0.055.sw,
          bottom: 0.035.sh,
          top: 0.016.sh,
        ),
        child: CustomTextButton(
          onTap: () {
            if (formKey.currentState?.validate() ?? false) {
              final data = {
                'organizationName': organizationNameController.text.trim(),
                'industryType': industryTypeController.text.trim(),
                'founded': foundedController.text.trim(),
                'overview': companyOverviewController.text.trim(),
                'phoneNumber': businessPhoneController.text.trim(),
                'email': businessEmailController.text.trim(),
                'website': businessWebsiteController.text.trim(),
                // 'address': addressController.text.trim(),
                // 'zoomId': businessWebsiteController.text.trim(),
              };

              G.Log(data);
              controller.uploadBusinessInfo(context, data);
            }
            // Navigator.pushNamedAndRemoveUntil(
            //     context, RouteName.businessMainHome, (route) => false);
          },
          bgColor: context.primary,
          text: AppStrings.continueStr,
        ),
      ),
    );
  }
}
