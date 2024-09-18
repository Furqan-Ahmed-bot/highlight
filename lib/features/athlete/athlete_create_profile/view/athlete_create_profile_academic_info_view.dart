import 'package:highlight/features/athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class AthleteCreateProfileAcademicInfoView extends ConsumerWidget {
  AthleteCreateProfileAcademicInfoView({super.key});

  final TextEditingController dobController = TextEditingController();
  final TextEditingController schoolNameController = TextEditingController();
  final TextEditingController uniNameController = TextEditingController();
  final TextEditingController instgramUserNameController =
      TextEditingController();
  final TextEditingController positionController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final athleteProfileProvider = ref.watch(athleteCreateProfileProvider);
    final athleteProfileController =
        ref.read(athleteCreateProfileProvider.notifier);

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.createProfile,
        titleColor: context.primaryContainer,
        actionStr: '2/3',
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
              label: AppStrings.instgramUserName,
              hint: AppStrings.enterYourInstgramUserName,
              icon: AppAssets.svg.profileGrey,
              controller: instgramUserNameController,
              validation: (v) {
                if (v == null || v.isEmpty) {
                  return AppStrings.pleaseEnter(AppStrings.instgramUserName);
                }
                return null;
              },
            ),
            0.017.sh.verticalSpace,
            AuthTextField(
              label: AppStrings.schoolName,
              hint: AppStrings.typeSchoolName,
              controller: schoolNameController,
              // validation: (v) {
              //   if (v == null || v.isEmpty) {
              //     return AppStrings.pleaseEnter(AppStrings.schoolName);
              //   }
              //   return null;
              // },
            ),
            0.017.sh.verticalSpace,
            AuthTextField(
              label: AppStrings.universityName,
              hint: AppStrings.typeUniversityName,
              controller: uniNameController,
              // validation: (v) {
              //   if (v == null || v.isEmpty) {
              //     return AppStrings.pleaseEnter(AppStrings.universityName);
              //   }
              //   return null;
              // },
            ),
            0.017.sh.verticalSpace,

            AuthDropdown(
              options: AppStrings.sports,
              label: AppStrings.sport,
              hint: AppStrings.selectSport,
              selectedOption: athleteProfileProvider.selectedSport,
              onChanged: (val) => athleteProfileController.setSport(val),
              validation: (v) {
                if (v == null || v.isEmpty) {
                  return AppStrings.pleaseSelectSport;
                }
                return null;
              },
            ),
            0.017.sh.verticalSpace,
            AuthDropdown(
              options: AppStrings.skillLevels,
              label: 'Experience',
              hint: 'Please select experience',
              selectedOption: athleteProfileProvider.selectedSkillLevel,
              onChanged: (val) => athleteProfileController.setSkillLevel(val),
              validation: (v) {
                if (v == null || v.isEmpty) {
                  return AppStrings.pleaseSelectExperience;
                }
                return null;
              },
            ),
            0.017.sh.verticalSpace,
            AuthTextField(
              hint: AppStrings.enterYourPosition,
              label: AppStrings.position,
              controller: positionController,
              validation: (v) {
                if (v == null || v.isEmpty) {
                  return AppStrings.pleaseEnter(AppStrings.position);
                }
                return null;
              },
            ),
            0.017.sh.verticalSpace,

            Text(
              AppStrings.attachment,
              style: context.labelMedium,
            ),
            0.006.sh.verticalSpace,
            // CustomCard.uploadFileWithDottedBorder(
            //   context,
            //   title: AppStrings.uploadCoverLetter,
            //   file: athleteProfileProvider.coverLetter,
            //   onTap: () {
            //     HelperFuctions.pickFile().then((file) {
            //       if (file != null) {
            //         athleteProfileController.addCoverLetter(file);
            //       }
            //     });
            //   },
            //   onDelete: () => athleteProfileController.removeCoverLetter(),
            // ),
            // 0.017.sh.verticalSpace,
            // CustomCard.uploadFileWithDottedBorder(
            //   context,
            //   title: AppStrings.uploadResume,
            //   file: athleteProfileProvider.resume,
            //   onTap: () {
            //     HelperFuctions.pickFile().then((file) {
            //       if (file != null) {
            //         athleteProfileController.addResume(file);
            //       }
            //     });
            //   },
            //   onDelete: () => athleteProfileController.removeResume(),
            // ),
            // 0.017.sh.verticalSpace,
            Text(
              AppStrings.athleticAchievements,
              style: context.labelLarge,
            ),
            0.015.sh.verticalSpace,
            Row(
              children: [
                Text(
                  AppStrings.medals,
                  style:
                      context.labelMedium.copyWith(fontWeight: FontWeight.w700),
                ),
                0.106.sw.horizontalSpace,
                Text(
                  AppStrings.gameChampionship,
                  style:
                      context.labelMedium.copyWith(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            0.017.sh.verticalSpace,
            ...List.generate(
              athleteProfileProvider.achievements.length,
              (i) => Column(
                children: [
                  0.017.sh.verticalSpace,
                  CustomTiles.achievementTile(
                    context,
                    achievement: athleteProfileProvider.achievements[i],
                    onDelete: () =>
                        athleteProfileController.removeAchievement(i),
                  ),
                ],
              ),
            ),
            0.017.sh.verticalSpace,
            CustomTiles.addAchievementTile(
              context,
              onTap: () {
                addAchievment(context);
              },
            ),

            0.017.sh.verticalSpace,

            CustomTextButton(
              onTap: () {
                // if (athleteProfileProvider.resume == null) {
                //   Utils.warningSnack(
                //     context: context,
                //     message: AppStrings.pleaseSelectNoOfMiles,
                //   );
                //   return;
                // }
                if (formKey.currentState?.validate() ?? false) {
                  final data = {
                    "instagramUsername": instgramUserNameController.text.trim(),
                    "sportId": 1,
                    "position": positionController.text.trim(),
                    "experience": athleteProfileProvider.selectedSkillLevel!,
                  };
                  if (schoolNameController.text.trim().isNotEmpty) {
                    data["schoolName"] = schoolNameController.text.trim();
                  }
                  if (uniNameController.text.trim().isNotEmpty) {
                    data["universityName"] = uniNameController.text.trim();
                  }
                  G.Log(data);
                  athleteProfileController.uploadAcademicsInfo(context, data);
                }

                // Navigator.pushNamed(
                //     context, RouteName.athleteCreateProfileAttachment);
              },
              text: AppStrings.continueStr,
            ),
            //  0.014.sh.verticalSpace,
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
