import 'package:highlight/features/athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';
import 'package:highlight/features/auth/provider/auth_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class AthleteCreateProfilePersonalInfoView extends ConsumerWidget {
  AthleteCreateProfilePersonalInfoView({super.key});

  final TextEditingController dobController = TextEditingController();
  final TextEditingController fullnameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController zoomIdController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final athleteProfileProvider = ref.watch(athleteCreateProfileProvider);
    final athleteProfileController = ref.read(athleteCreateProfileProvider.notifier);

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.createProfile,
        titleColor: context.primaryContainer,
        actionStr: '1/3',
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
              file: athleteProfileProvider.profilePicture,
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
                                    athleteProfileController.setProfilePicture(value);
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
                                    athleteProfileController.setProfilePicture(value);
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
              },
            )),
            50.h.verticalSpace,
            AuthTextField(
              maxLine: 1,
              hint: AppStrings.enterFullName,
              label: AppStrings.fullName,
              icon: AppAssets.svg.profileGrey,
              controller: fullnameController,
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
              initialValue: HelperFuctions.getFormattedDate(athleteProfileProvider.dob ?? DateTime.now()),
              onTap: () async {
                await HelperFuctions.selectDate(
                  context,
                ).then((value) {
                  if (value != null) {
                    G.Log(value);
                    athleteProfileController.setDob(value);
                    dobController.text = HelperFuctions.getFormattedDate(value);
                    G.Log('select Dob  ${athleteProfileProvider.dob}');
                  }
                });
              },
              validation: (v) {
                if (v == null || v.isEmpty) {
                  return AppStrings.pleaseSelectDob;
                }
                return null;
              },
            ),
            0.016.sh.verticalSpace,
            // AuthTextField(
            //   hint: AppStrings.selectGender,
            //   label: AppStrings.gender,
            //   icon: AppAssets.images.genderGrey,
            //   iconH: 20.h,
            //   iconW: 20.w,
            // ),
            AuthDropdown(
              options: AppStrings.genders,
              label: AppStrings.gender,
              onChanged: (gender) => athleteProfileController.setGender(gender),
              hint: AppStrings.selectGender,
              icon: AppAssets.images.genderGrey,
              iconH: 20.h,
              iconW: 20.w,
              validation: (v) {
                if (v == null || v.isEmpty) {
                  return AppStrings.pleaseSelectGender;
                }
                return null;
              },
            ),
            0.016.sh.verticalSpace,
            AuthTextField(
              maxLine: 1,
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
              maxLine: 1,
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
            0.016.sh.verticalSpace,
            AuthTextField(
              maxLine: 1,
              hint: AppStrings.enterZoomID,
              label: AppStrings.zoomId,
              // type: TextInputType.number,
              icon: AppAssets.svg.profileGrey,
              maxLength: 11,
              controller: zoomIdController,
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
            // AuthTextField(
            //   label: 'Instagram Username',
            //   hint: 'Enter your instagram username',
            //   icon: AppAssets.svg.profileGrey,
            // ),
            0.014.sh.verticalSpace,
            CustomTextButton(
              onTap: () {
                if (athleteProfileProvider.profilePicture == null) {
                  Utils.warningSnack(
                    context: context,
                    message: AppStrings.pleaseSelectProfilePicture,
                  );
                  return;
                }
                if (formKey.currentState?.validate() ?? false) {
                  final data = {
                    "fullName": fullnameController.text.trim(),
                    "dateOfBirth": athleteProfileProvider.dob!.toUtc().toIso8601String(),
                    "gender": athleteProfileProvider.gender!.toUpperCase(),
                    "address": addressController.text.trim(),
                    "phoneNumber": "+1 ${phoneNumberController.text.trim()}",
                  };
                  if (zoomIdController.text.isNotEmpty) {
                    data['zoomId'] = zoomIdController.text.trim();
                  }

                  athleteProfileController.createProfile(context, data);
                }
                // Navigator.pushNamed(
                //     context, RouteName.athleteCreateProfileAcademicInfo);
              },
              text: AppStrings.continueStr,
            ),
            //  0.014.sh.verticalSpace,
          ],
        ),
      ),
    );
  }
}
