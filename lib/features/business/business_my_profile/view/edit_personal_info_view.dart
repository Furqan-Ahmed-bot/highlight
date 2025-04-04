import 'package:highlight/features/business/business_profile/provider/business_profile_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class EditPersonalInfoView extends ConsumerStatefulWidget {
  const EditPersonalInfoView({super.key});

  @override
  ConsumerState<EditPersonalInfoView> createState() => _EditPersonalInfoViewState();
}

class _EditPersonalInfoViewState extends ConsumerState<EditPersonalInfoView> {
  final dobController = TextEditingController();
  final nameController = TextEditingController();
  final addressController = TextEditingController();
  final emailController = TextEditingController();
  final phoneNumberController = TextEditingController();
  dynamic dob;
  dynamic networkImage;
  @override
  void initState() {
    final user = ref.read(businessProfileProvider).user;
    bool isEdit = false;
    nameController.text = user!.fullName;
    addressController.text = user.address;
    emailController.text = user.email;
    phoneNumberController.text = user.phoneNumber;
    dobController.text = user.dateOfBirth;
    networkImage = user.profilePicture.toString();
    print('Date of Birth ${user.dateOfBirth.runtimeType}');
    super.initState();
  }

  @override
  void dispose() {
    dobController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = ref.watch(businessProfileProvider);
    final authController = ref.read(businessProfileProvider.notifier);

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.editPersonalProfile,
        titleColor: context.primaryContainer,
        actionStr: AppStrings.save,
        onActionTap: () {
          var data = {
            'fullName': nameController.text,
            'dateOfBirth': dobController.text,
            'address': addressController.text,
            'phoneNumber': phoneNumberController.text
          };

          if (authProvider.profilePicture != null) {
            authController.uploadProfilePicture(context);
          }

          authController.updateBusinessProfile(context, data, false);
        },
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 0.055.sw, vertical: 34.h),
        children: [
          Center(
            child: ProfilePicture(
              networkImage: networkImage,
              file: authProvider.profilePicture,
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
                                    authController.setProfilePicture(value);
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
                                    authController.setProfilePicture(value);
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

                //     authController.setProfilePicture(value);
                //   }
                // });
              },
            ),
          ),
          50.h.verticalSpace,
          AuthTextField(
            controller: nameController,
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
            initialValue: HelperFuctions.getFormattedDate(authProvider.dob ?? DateTime.now()),
            onTap: () async {
              await HelperFuctions.selectDate(context).then((value) {
                if (value != null) {
                  G.Log(value.runtimeType);
                  authController.setDob(value);
                  dobController.text = HelperFuctions.getFormattedDate(value);
                  G.Log('select Dob  ${authProvider.dob}');
                }
              });
            },
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            controller: addressController,
            hint: AppStrings.enterAddress,
            label: AppStrings.address,
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            controller: emailController,
            hint: AppStrings.enterEmail,
            label: AppStrings.emaiID,
            icon: AppAssets.svg.email,
          ),
          0.016.sh.verticalSpace,
          AuthTextField(
            controller: phoneNumberController,
            hint: AppStrings.enterPhone,
            label: AppStrings.phoneNum,
            icon: AppAssets.svg.phoneGrey,
          ),
          0.016.h.verticalSpace,
        ],
      ),
    );
  }
}
