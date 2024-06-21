import 'package:highlight/features/athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';
import 'package:highlight/resources/basic_export.dart';

final canPopProvider = StateProvider.autoDispose<bool>((ref) => false);

class AthleteEditProfileView extends ConsumerWidget {
  AthleteEditProfileView({super.key});

  final TextEditingController dobController = TextEditingController();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authProvider = ref.watch(athleteCreateProfileProvider);
    final authController = ref.read(athleteCreateProfileProvider.notifier);
    final canPop = ref.watch(canPopProvider);

    return PopScope(
      canPop: canPop,
      onPopInvoked: (didPop) {
        if (!didPop) {
          CustomDialog.backWithoutSaveDialog(context);
        }
      },
      child: Scaffold(
        appBar: CustomAppBar.primary(
          context,
          title: AppStrings.editProfile,
          actionStr: AppStrings.save,
          onLeadingTap: () {
            if (!canPop) {
              CustomDialog.backWithoutSaveDialog(context);
            }
          },
          onActionTap: () => Navigator.pop(context),
        ),
        body: ListView(
          padding: EdgeInsets.symmetric(horizontal: 0.055.sw, vertical: 34.h),
          children: [
            Center(
              child: ProfilePicture(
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
            0.016.sh.verticalSpace,
            AuthTextField(
              label: 'Instagram Username',
              hint: 'Enter your instagram username',
              icon: AppAssets.svg.profileGrey,
            ),
            0.016.sh.verticalSpace,
            AuthTextField(
              label: AppStrings.schoolName,
              hint: AppStrings.typeSchoolName,
            ),
            0.016.sh.verticalSpace,
            AuthDropdown(
              options: AppStrings.sports,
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
              hint: AppStrings.enterYourPosition,
              label: AppStrings.position,
            ),
            0.016.sh.verticalSpace,
            Text(
              AppStrings.attachment,
              style: context.labelMedium,
            ),
            0.006.sh.verticalSpace,
            CustomCard.uploadFileWithDottedBorder(
              context,
              title: AppStrings.uploadCoverLetter,
              file: authProvider.coverLetter,
              onTap: () {
                HelperFuctions.pickFile().then((file) {
                  if (file != null) {
                    authController.addCoverLetter(file);
                  }
                });
              },
              onDelete: () => authController.removeCoverLetter(),
            ),
            0.016.sh.verticalSpace,
            CustomCard.uploadFileWithDottedBorder(
              context,
              title: AppStrings.uploadResume,
              file: authProvider.resume,
              onTap: () {
                HelperFuctions.pickFile().then((file) {
                  if (file != null) {
                    authController.addResume(file);
                  }
                });
              },
              onDelete: () => authController.removeResume(),
            ),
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

                  return Text(
                    '${media.length}/6',
                    style: context.bodySmall?.copyWith(
                      color: context.primaryContainer,
                    ),
                  );
                }),
              ],
            ),
            20.h.verticalSpace,
            SizedBox(
              height: 0.3.sh,
              width: 1.sw,
              child: Consumer(builder: (_, ref, c) {
                final media = ref.watch(athleteCreateProfileProvider).media;
                final authController =
                    ref.read(athleteCreateProfileProvider.notifier);
                return GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            mainAxisExtent: 117),
                    itemCount: media.length >= 6 ? 6 : media.length + 1,
                    itemBuilder: (_, i) {
                      if (i == media.length) {
                        return CustomImages.addImageBox(context, () async {
                          //  ref.read(feedbackProvider.notifier).update((state) => HelperFuctions.pickImages());

                          HelperFuctions.pickImages().then((value) {
                            if (value.isNotEmpty) {
                              authController.addImages(files: value);
                            }
                          }).catchError((e) => G.Log(e));
                        });
                      } else {
                        return CustomImages.imageBox(
                          context,
                          onDelete: () => authController.removeImage(index: i),
                          image: media[i],
                        );
                      }
                    });
              }),
            ),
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
