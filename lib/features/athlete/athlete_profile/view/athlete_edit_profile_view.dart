// ignore_for_file: unused_local_variable, prefer_const_constructors_in_immutables, library_private_types_in_public_api, non_constant_identifier_names, prefer_const_constructors

import 'dart:io';

import 'package:highlight/features/athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';
import 'package:highlight/resources/basic_export.dart';

final canPopProvider = StateProvider.autoDispose<bool>((ref) => false);

class AthleteEditProfileView extends ConsumerStatefulWidget {
  AthleteEditProfileView({super.key});

  @override
  _AthleteEditProfileViewState createState() => _AthleteEditProfileViewState();
}

class _AthleteEditProfileViewState
    extends ConsumerState<AthleteEditProfileView> {
  final dobController = TextEditingController();
  final nameController = TextEditingController();
  final addressController = TextEditingController();
  final phoneNoController = TextEditingController();
  final zoomIdController = TextEditingController();
  final instagramUserController = TextEditingController();
  final schoolNameController = TextEditingController();
  final genderController = TextEditingController();
  final positionController = TextEditingController();
  final bioController = TextEditingController();
  final TextEditingController searchUniNameController = TextEditingController();

  List ImageList = [];

  @override
  void initState() {
    Future.microtask(() {
      final user = ref.watch(athleteCreateProfileProvider).atheletedata;
      final authController = ref.read(athleteCreateProfileProvider.notifier);
      ref.read(athleteCreateProfileProvider.notifier).getAllUniversities();

      nameController.text = user!.fullName!;
      addressController.text = user.address!;
      phoneNoController.text = user.phoneNumber!;
      zoomIdController.text = user.zoomId ?? '';
      instagramUserController.text = user.athleteInfo?.instagramUsername ?? '';
      schoolNameController.text = user.athleteInfo!.schoolName ?? '';
      genderController.text = user.gender!;
      dobController.text = user.dateOfBirth.toString();
      dobController.text = HelperFuctions.getFormattedDate(
          DateTime.parse(user.dateOfBirth.toString()));
      authController.setDob(DateTime.parse(user.dateOfBirth.toString()));
      positionController.text = user.athleteInfo!.position!;
      bioController.text = user.athleteInfo!.bio!;
      // authController.setSport(val);
      authController.setSkillLevel(user.athleteInfo!.experience);
      authController.setAchievments();
      authController.EditUniversityName(user.athleteInfo!.university);

      if (user.userGallery!.isNotEmpty) {
        for (var i = 0; i < user.userGallery!.length; i++) {
          ImageList.add(user.userGallery![i].path);
        }
      }
      authController.addUserProfileImages(ImageList);
      authController.getAllSportCategories().then((value) {
        authController.setSport(user.athleteInfo!.sportSubCategory!.name);
      });
    });

    super.initState();
  }

  @override
  void dispose() {
    dobController.dispose();
    nameController.dispose();
    addressController.dispose();
    phoneNoController.dispose();
    zoomIdController.dispose();
    instagramUserController.dispose();
    schoolNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = ref.watch(athleteCreateProfileProvider);
    final authController = ref.read(athleteCreateProfileProvider.notifier);
    final canPop = ref.watch(canPopProvider);
    final user = ref.watch(athleteCreateProfileProvider).atheletedata;

    return PopScope(
      canPop: canPop,
      onPopInvoked: (didPop) {
        if (!didPop) {
          CustomDialog.backWithoutSaveDialog(context);
        }
      },
      child: Scaffold(
        appBar: CustomAppBar.primary(context,
            title: AppStrings.editProfile,
            actionStr: AppStrings.save, onLeadingTap: () {
          if (!canPop) {
            Navigator.pop(context);
            // CustomDialog.backWithoutSaveDialog(context);
          }
        }, onActionTap: () {
          var data = {
            'fullName': nameController.text,
            'dateOfBirth': authProvider.dob!.toUtc().toIso8601String(),
            'gender': genderController.text,
            'address': addressController.text,
            'phoneNumber': phoneNoController.text,
            'zoomId': zoomIdController.text
          };

          Map<String, Object?> data2 = {
            // 'sportId': 1,
            'experience': authProvider.selectedSkillLevel,
            'position': positionController.text
          };
          if (instagramUserController.text.isNotEmpty) {
            data2['instagramUsername'] = instagramUserController.text;
          }
          if (schoolNameController.text.isNotEmpty) {
            data2['universityName'] = schoolNameController.text;
          }

          if (bioController.text.isNotEmpty) {
            data2['bio'] = bioController.text;
          }

          if (authProvider.selectedUniversityId != null) {
            data2['universityId'] = authProvider.selectedUniversityId;
          }

          authController.updateAthleteProfile(context, data).then((value) {
            authController.updateAthleteInfo(context, data2);
          });

          if (authProvider.profilePicture != null) {
            authController.uploadProfilePicture(context);
          }

          // authController.uploadProfilePicture(context , isEditProfile: true);
          // Navigator.pop(context);
        }),
        body: ListView(
          padding: EdgeInsets.symmetric(horizontal: 0.055.sw, vertical: 34.h),
          children: [
            Center(
              child: ProfilePicture(
                networkImage: user!.profilePicture,
                file: authProvider.profilePicture,
                onTap: () async {
                  await HelperFuctions.pickImage().then(
                    (value) {
                      if (value != null) {
                        authController.setProfilePicture(value);
                      }
                    },
                  );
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
              initialValue: HelperFuctions.getFormattedDate(
                  authProvider.dob ?? DateTime.now()),
              onTap: () async {
                await HelperFuctions.selectDate(context).then(
                  (value) {
                    if (value != null) {
                      G.Log(value);
                      authController.setDob(value);
                      dobController.text =
                          HelperFuctions.getFormattedDate(value);
                      G.Log('select Dob  ${authProvider.dob}');
                    }
                  },
                );
              },
            ),
            0.016.sh.verticalSpace,
            AuthTextField(
              controller: genderController,
              hint: AppStrings.selectGender,
              label: AppStrings.gender,
              icon: AppAssets.images.genderGrey,
              iconH: 20.h,
              iconW: 20.w,
            ),
            0.016.sh.verticalSpace,
            AuthTextField(
              controller: addressController,
              hint: AppStrings.enterAddress,
              label: AppStrings.address,
            ),
            0.016.sh.verticalSpace,
            AuthTextField(
              controller: phoneNoController,
              hint: AppStrings.enterPhone,
              label: AppStrings.phoneNum,
              icon: AppAssets.svg.phoneGrey,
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
              controller: instagramUserController,
              label: 'Instagram Username',
              hint: 'Enter your instagram username',
              icon: AppAssets.svg.profileGrey,
            ),
            0.016.sh.verticalSpace,
            // AuthTextField(
            //   controller: schoolNameController,
            //   label: AppStrings.schoolName,
            //   hint: AppStrings.typeSchoolName,
            // ),
            InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return Consumer(
                      // Use Consumer to watch the provider
                      builder: (context, ref, _) {
                        final athleteProfileProvider =
                            ref.watch(athleteCreateProfileProvider);

                        return AlertDialog(
                          title: TextField(
                            style: const TextStyle(color: Colors.black),
                            controller: searchUniNameController,
                            decoration: const InputDecoration(
                              labelText: 'Search',
                              labelStyle: TextStyle(color: Colors.black),
                              prefixIcon: Icon(
                                Icons.search,
                                color: Colors.black,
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
                              itemCount: athleteProfileProvider
                                  .filteredUniversityData.length,
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                return ListTile(
                                  title: Text(
                                    athleteProfileProvider
                                        .filteredUniversityData[index]['name'],
                                    style: const TextStyle(color: Colors.black),
                                  ),
                                  onTap: () {
                                    authController.selectUniversityName(
                                        athleteProfileProvider
                                            .filteredUniversityData[index]);
                                    Navigator.pop(
                                        context,
                                        athleteProfileProvider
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
                options: authProvider.allUniversitiesNames,
                label: 'University',
                hint: 'Select university',
                selectedOption: authProvider.selectedUniversity,
                // onChanged: (val) => athleteProfileController.setSport(val),
                // validation: (v) {
                //   if (v == null || v.isEmpty) {
                //     return 'Please Select University';
                //   }
                //   return null;
                // },
              ),
            ),

            0.016.sh.verticalSpace,
            AuthDropdown(
              options: authProvider.allSportNames,
              label: AppStrings.sport,
              hint: AppStrings.selectSport,
              selectedOption: authProvider.selectedSport,
              onChanged: (val) => authController.setSport(val),
            ),
            0.016.sh.verticalSpace,
            AuthDropdown(
              options: AppStrings.skillLevels,
              label: 'Experience',
              hint: 'Intermediate',
              selectedOption: authProvider.selectedSkillLevel,
              onChanged: (val) => authController.setSkillLevel(val),
            ),
            0.016.sh.verticalSpace,
            AuthTextField(
              controller: positionController,
              hint: AppStrings.enterYourPosition,
              label: AppStrings.position,
            ),
            0.016.sh.verticalSpace,
            // Text(
            //   AppStrings.attachment,
            //   style: context.labelMedium,
            // ),
            // 0.006.sh.verticalSpace,
            // // CustomCard.uploadFileWithDottedBorder(
            // //   context,
            // //   title: AppStrings.uploadCoverLetter,
            // //   file: authProvider.coverLetter,
            // //   onTap: () {
            // //     HelperFuctions.pickFile().then((file) {
            // //       if (file != null) {
            // //         authController.addCoverLetter(file);
            // //       }
            // //     });
            // //   },
            // //   onDelete: () => authController.removeCoverLetter(),
            // // ),
            // // 0.016.sh.verticalSpace,
            // // CustomCard.uploadFileWithDottedBorder(
            // //   context,
            // //   title: AppStrings.uploadResume,
            // //   file: authProvider.resume,
            // //   onTap: () {
            // //     HelperFuctions.pickFile().then((file) {
            // //       if (file != null) {
            // //         authController.addResume(file);
            // //       }
            // //     });
            // //   },
            // //   onDelete: () => authController.removeResume(),
            // // ),
            0.016.sh.verticalSpace,
            Text(
              AppStrings.athleticAchievements,
              style: context.labelLarge,
            ),
            0.015.sh.verticalSpace,
            Row(
              children: [
                Text(
                  AppStrings.medals,
                  style: context.labelMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                0.106.sw.horizontalSpace,
                Text(
                  AppStrings.gameChampionship,
                  style: context.labelMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            0.016.sh.verticalSpace,
            ...List.generate(
              authProvider.achievements.length,
              (i) => Column(
                children: [
                  0.016.sh.verticalSpace,
                  CustomTiles.achievementTile(
                    context,
                    achievement: authProvider.achievements[i],
                    onDelete: () => authController.removeAchievement(i),
                  ),
                ],
              ),
            ),
            0.016.sh.verticalSpace,
            CustomTiles.addAchievementTile(
              context,
              onTap: () {
                addAchievment(context);
              },
            ),
            0.032.sh.verticalSpace,
            Text(
              AppStrings.biography,
              style: context.labelLarge,
            ),
            0.017.sh.verticalSpace,
            AuthTextField(
              controller: bioController,
              hint: AppStrings.bioHint,
              radius: 7.r,
              minLine: 10,
              maxLine: 10,
            ),
            32.h.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppStrings.addPhotosVideos,
                  style: context.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Consumer(builder: (_, ref, c) {
                  final media = ref.watch(athleteCreateProfileProvider).media;
                  final authProvider = ref.watch(athleteCreateProfileProvider);
                  return Text(
                    '${authProvider.imageList.length}/6',
                    style: context.bodySmall?.copyWith(
                      color: context.primaryContainer,
                    ),
                  );
                }),
              ],
            ),
            20.h.verticalSpace,
            Consumer(builder: (_, ref, c) {
              final media = ref.watch(athleteCreateProfileProvider).media;
              final authController =
                  ref.read(athleteCreateProfileProvider.notifier);
              final authProvider = ref.watch(athleteCreateProfileProvider);
              return GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                itemCount: authProvider.imageList.length + 1,
                shrinkWrap: true,
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  crossAxisCount: 3,
                ),
                itemBuilder: (context, index) => index ==
                        authProvider.imageList.length
                    ? GestureDetector(
                        onTap: () {
                          HelperFuctions.pickImages().then((value) {
                            if (value.isNotEmpty) {
                              authController.addImages(files: value);
                            }
                          }).catchError((e) => G.Log(e));
                        },
                        child: DottedBorder(
                            radius: Radius.circular(15.r),
                            borderType: BorderType.RRect,
                            strokeCap: StrokeCap.round,
                            dashPattern: const [5, 5],
                            strokeWidth: 1.5,
                            color: Colors.blue,
                            child: Container(
                                decoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10))),
                                child: Center(
                                  child: Icon(
                                    Icons.add_circle,
                                    color: context.outline,
                                    size: 30,
                                  ),
                                ))),
                      )
                    : Stack(
                        children: [
                          Stack(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                    image: authProvider.imageList[index]
                                            .contains('http')
                                        ? DecorationImage(
                                            image: NetworkImage(
                                              authProvider.imageList[index],
                                            ),
                                            //  FileImage(
                                            //   File(imageFileList[index]),
                                            // ),
                                            fit: BoxFit.cover)
                                        : DecorationImage(
                                            image: FileImage(File(
                                                authProvider.imageList[index])),
                                            fit: BoxFit.cover,
                                          ),
                                    borderRadius: BorderRadius.all(
                                        Radius.circular(15.r))),
                              ),
                              Positioned(
                                right: 1,
                                top: 1,
                                child: GestureDetector(
                                  onTap: () {
                                    authController.removeImage(index: index);
                                  },
                                  child: Icon(
                                    Icons.cancel,
                                    color: Colors.red,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
              );
            })
          ],
        ),
      ),
    );
  }

  dynamic addAchievment(BuildContext context) {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController medalController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Material(
          color: Colors.transparent,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                    color: context.background,
                    borderRadius: BorderRadius.circular(7.r)),
                padding: EdgeInsets.symmetric(
                    vertical: 0.032.sh, horizontal: 0.055.sw),
                margin: EdgeInsets.symmetric(horizontal: 0.055.sw),
                child: Column(
                  children: [
                    Text(
                      AppStrings.addAchievement,
                      style: context.titleLarge,
                    ),
                    0.021.sh.verticalSpace,
                    AuthTextField(
                      label: AppStrings.gameChampionship,
                      hint: 'Enter name',
                      controller: nameController,
                    ),
                    0.016.sh.verticalSpace,
                    AuthTextField(
                      label: AppStrings.medals,
                      hint: 'Enter medals count',
                      type: TextInputType.number,
                      controller: medalController,
                    ),
                    0.021.sh.verticalSpace,
                    Consumer(builder: (_, ref, c) {
                      return CustomTextButton(
                        onTap: () {
                          ref
                              .read(athleteCreateProfileProvider.notifier)
                              .addAchievement(
                                  name: nameController.text.trim(),
                                  medals: medalController.text.trim());
                          Navigator.pop(context);
                        },
                        text: AppStrings.add,
                      );
                    }),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
