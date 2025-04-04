import 'package:highlight/features/business/business_profile/provider/business_profile_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessCreateProfilePersonalInfoView extends ConsumerWidget {
  BusinessCreateProfilePersonalInfoView({super.key});
  final TextEditingController dobController = TextEditingController();
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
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
      body: Form(
        key: formKey,
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 0.055.sw, vertical: 34.h),
          children: [
            Center(
                child: ProfilePicture(
              file: provider.profilePicture,
              onTap: () async {
                showModalBottomSheet(
                    backgroundColor: Colors.white,
                    context: context,
                    builder: (BuildContext context) {
                      return Container(
                        height: 180,
                        width: 1.sw,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Column(children: [
                            20.verticalSpace,
                            Container(
                              height: 2,
                              width: 0.2.sw,
                              color: Colors.grey,
                            ),
                            30.verticalSpace,
                            GestureDetector(
                              onTap: () async {
                                await HelperFuctions.pickSingleImage(fromCamera: true).then((value) {
                                  if (value != null) {
                                    controller.setProfilePicture(value);
                                  }
                                });
                                Navigator.pop(context);
                              },
                              child: Row(
                                children: [
                                  10.horizontalSpace,
                                  Icon(
                                    Icons.camera,
                                    color: Colors.black,
                                    size: 29,
                                  ),
                                  10.horizontalSpace,
                                  Text(
                                    "Capture Image",
                                    style: TextStyle(color: Colors.black, fontSize: 16),
                                  ),
                                ],
                              ),
                            ),
                            20.verticalSpace,
                            Container(
                              height: 1,
                              width: 0.9.sw,
                              color: Color(0xff707070),
                            ),
                            20.verticalSpace,
                            GestureDetector(
                              onTap: () async {
                                await HelperFuctions.pickSingleImage(fromCamera: false).then((value) {
                                  if (value != null) {
                                    controller.setProfilePicture(value);
                                  }
                                });
                                Navigator.pop(context);
                              },
                              child: Row(
                                children: [
                                  10.horizontalSpace,
                                  Icon(
                                    Icons.image,
                                    color: Colors.black,
                                    size: 29,
                                  ),
                                  10.horizontalSpace,
                                  Text(
                                    "Pick Image From Gallery",
                                    style: TextStyle(color: Colors.black, fontSize: 16),
                                  ),
                                ],
                              ),
                            ),
                            20.verticalSpace,
                          ]),
                        ),
                      );
                    });

                // await HelperFuctions.pickImage().then((value) {
                //   if (value != null) {
                //     controller.setProfilePicture(value);
                //   }
                // });
              },
            )),
            50.h.verticalSpace,
            AuthTextField(
              hint: AppStrings.enterFullName,
              label: AppStrings.fullName,
              icon: AppAssets.svg.profileGrey,
              controller: fullNameController,
              validation: (v) {
                if (v == null || v.isEmpty) {
                  return AppStrings.pleaseEnterFullName;
                }
                return null;
              },
            ),
            0.016.sh.verticalSpace,
            AuthTextField(
              hint: AppStrings.enterDOB,
              label: AppStrings.dobLabel,
              controller: dobController,
              icon: AppAssets.svg.calendarGrey,
              readOnly: true,
              initialValue: HelperFuctions.getFormattedDate(provider.dob ?? DateTime.now()),
              validation: (v) {
                if (v == null || v.isEmpty) {
                  return AppStrings.pleaseSelectDob;
                }
                return null;
              },
              onTap: () async {
                await HelperFuctions.selectDate(context).then((value) {
                  if (value != null) {
                    G.Log(value);
                    controller.setDob(value);
                    dobController.text = HelperFuctions.getFormattedDate(value);
                    G.Log('select Dob  ${provider.dob}');
                  }
                });
              },
            ),
            0.016.sh.verticalSpace,
            AuthTextField(
              hint: AppStrings.enterAddress,
              label: AppStrings.address,
              controller: addressController,
              validation: (v) {
                if (v == null || v.isEmpty) {
                  return AppStrings.pleaseEnterYourAddress;
                }
                return null;
              },
            ),
            0.016.sh.verticalSpace,
            AuthTextField(
              hint: AppStrings.enterPhone,
              label: AppStrings.phoneNum,
              icon: AppAssets.svg.phoneGrey,
              type: TextInputType.number,
              maxLength: 10,
              controller: phoneNumberController,
              validation: (v) {
                if (v == null || v.isEmpty) {
                  return AppStrings.pleaseEnterYourPhoneNumber;
                }
                if (v.length < 10) {
                  return AppStrings.enterValidPhoneNumber;
                }
                return null;
              },
            ),
            0.016.h.verticalSpace,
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
              if (provider.profilePicture == null) {
                Utils.warningBar(context: context, message: 'Please Select Profile Picture');
              } else {
                final data = {
                  "fullName": fullNameController.text.trim(),
                  "dateOfBirth": provider.dob!.toUtc().toIso8601String(),
                  "address": addressController.text.trim(),
                  "phoneNumber": "+1 ${phoneNumberController.text.trim()}",
                };

                controller.createProfile(context, data);
              }
            }
            // Navigator.pushNamed(
            //   context,
            //   RouteName.businessCreateProfileBusinessInfo,
            // );
          },
          bgColor: context.primary,
          text: AppStrings.continueStr,
        ),
      ),
    );
  }
}
