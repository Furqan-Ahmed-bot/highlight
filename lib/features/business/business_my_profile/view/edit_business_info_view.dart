// ignore_for_file: must_be_immutable

import 'package:highlight/features/athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';
import 'package:highlight/features/business/business_profile/provider/business_profile_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class EditBusinessInfoView extends ConsumerStatefulWidget {
  const EditBusinessInfoView({super.key});

  @override
  ConsumerState<EditBusinessInfoView> createState() =>
      _EditBusinessInfoViewState();
}

class _EditBusinessInfoViewState extends ConsumerState<EditBusinessInfoView> {
  final TextEditingController dobController = TextEditingController();
  ValueNotifier<String?> selectedIndustry = ValueNotifier(null);

  final organizationController = TextEditingController();
  final foundedController = TextEditingController();
  final overViewController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final emailController = TextEditingController();
  final websiteController = TextEditingController();
  final zoomIdController = TextEditingController();
  final addressController = TextEditingController();
  final industryTypeController = TextEditingController();
  final searchUniNameController = TextEditingController();

  @override
  void initState() {
    final user = ref.read(businessProfileProvider).user;
    final authController = ref.read(businessProfileProvider.notifier);

    organizationController.text = user!.businessInfo!.organizationName;
    foundedController.text = user.businessInfo!.founded;
    overViewController.text = user.businessInfo!.overview;
    phoneNumberController.text = user.businessInfo!.phoneNumber;
    emailController.text = user.businessInfo!.email;
    websiteController.text = user.businessInfo!.website;
    // selectedIndustry = ValueNotifier(user.businessInfo!.industryType);
    //zoomIdController.text = user.businessInfo!.zoomId!;
    //addressController.text = user.businessInfo!.address!;
    industryTypeController.text = user.businessInfo!.industryType;
    Future.microtask(() {
      ref.read(businessProfileProvider.notifier).getAllUniversities();

      authController.EditBussinessUniversityName(user.businessInfo!.university);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = ref.watch(businessProfileProvider);
    final authController = ref.read(businessProfileProvider.notifier);
    final user = ref.read(businessProfileProvider).user;
    final athleteProfileProvider = ref.watch(athleteCreateProfileProvider);

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.editBusinessProfile,
        titleColor: context.primaryContainer,
        actionStr: AppStrings.save,
        onActionTap: () {
          Map<String, Object?> data = {
            'organizationName': organizationController.text,
            'industryType': industryTypeController.text,
            'founded': foundedController.text,
            'overview': overViewController.text,
            'phoneNumber': phoneNumberController.text,
            'email': emailController.text,
            'website': websiteController.text
          };

          if (authProvider.selectedUniversityId != null) {
            data['universityId'] = authProvider.selectedUniversityId;
          }

          authController.updateBusinessProfile(context, data, true);

          if (authProvider.profilePicture != null) {
            authController.uploadProfilePicture(context);
          }
        },
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 0.055.sw, vertical: 34.h),
        children: [
          Center(
            child: ProfilePicture(
              file: authProvider.profilePicture,
              networkImage: user!.profilePicture,
              onTap: () async {
                await HelperFuctions.pickImage().then((value) {
                  if (value != null) {
                    authController.setProfilePicture(value);
                  }
                });
              },
            ),
          ),
          50.h.verticalSpace,

          AuthTextField(
            controller: organizationController,
            hint: AppStrings.enteryourorganizationname,
            label: AppStrings.organizationName,
          ),
          // 0.016.sh.verticalSpace,
          // ValueListenableBuilder(
          //   valueListenable: selectedIndustry,
          //   builder: (_, value, c) {
          //     return AuthDropdown(
          //       label: AppStrings.industryType,
          //       hint: AppStrings.selectIndustryType,
          //       options: AppStrings.industryTypes,
          //       selectedOption: value,
          //       onChanged: (newVal) => selectedIndustry.value = newVal,
          //     );
          //   },
          // ),
          0.016.sh.verticalSpace,
          InkWell(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) {
                  return Consumer(
                    // Use Consumer to watch the provider
                    builder: (context, ref, _) {
                      final BProfileProvider =
                          ref.watch(businessProfileProvider);

                      return AlertDialog(
                        title: TextField(
                          style: const TextStyle(color: Color(0XFF172671)),
                          controller: searchUniNameController,
                          decoration: const InputDecoration(
                            labelText: 'Search',
                            labelStyle: TextStyle(color: Color(0XFF172671)),
                            prefixIcon: Icon(
                              Icons.search,
                              color: Color(0XFF172671),
                            ),
                          ),
                          onChanged: (value) {
                            if (value.isNotEmpty) {
                              authController.selectUniversity(value);
                            }
                          },
                        ),
                        content: SizedBox(
                          height: 300,
                          width: 300,
                          child: ListView.builder(
                            itemCount:
                                BProfileProvider.filteredUniversityData.length,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              return ListTile(
                                title: Text(
                                  BProfileProvider.filteredUniversityData[index]
                                      ['name'],
                                  style:
                                      const TextStyle(color: Color(0XFF172671)),
                                ),
                                onTap: () {
                                  authController.selectUniversityName(
                                      authProvider
                                          .filteredUniversityData[index]);
                                  Navigator.pop(
                                      context,
                                      authProvider
                                          .filteredUniversityData[index]);
                                },
                              );
                            },
                          ),
                        ),
                      );
                    },
                  );
                },
              );
            },
            child: AuthDropdown(
              optionaltextcolour: true,
              options: authProvider.allUniversitiesNames,
              label: 'University',
              hint: authProvider.selectedUniversity.toString(),
              selectedOption: authProvider.selectedUniversity,
            ),
          ),
          0.017.sh.verticalSpace,

          AuthTextField(
            controller: industryTypeController,
            hint: 'Industry Type',
            label: 'Industry Type',
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            controller: foundedController,
            hint: AppStrings.enterFounded,
            label: AppStrings.founded,
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            controller: overViewController,
            hint: AppStrings.companyOverview,
            label: AppStrings.companyOverview,
            minLine: 5,
            maxLine: 5,
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            controller: phoneNumberController,
            hint: AppStrings.enteryourbusinessPhoneNumber,
            label: AppStrings.businessPhoneNumber,
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            controller: emailController,
            hint: AppStrings.enteryourbusinessemailaddress,
            label: AppStrings.businessEmailAddress,
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            controller: websiteController,
            hint: AppStrings.enteryourbusinesswebsite,
            label: AppStrings.businessWebsite,
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            controller: zoomIdController,
            hint: AppStrings.enterZoomID,
            label: AppStrings.zoomId,
            icon: AppAssets.svg.profileGrey,
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            controller: addressController,
            hint: AppStrings.enterAddress,
            label: AppStrings.address,
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    dobController.dispose();
    selectedIndustry.dispose();
    super.dispose();
  }
}
