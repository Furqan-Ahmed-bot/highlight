import 'package:highlight/features/athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class AthleteCreateProfileAcademicInfoView extends ConsumerWidget {
  AthleteCreateProfileAcademicInfoView({super.key});

  final TextEditingController dobController = TextEditingController();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authProvider = ref.watch(athleteCreateProfileProvider);
    final authController = ref.read(athleteCreateProfileProvider.notifier);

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
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 0.055.sw, vertical: 34.h),
        children: [
          AuthTextField(
            label: AppStrings.schoolName,
            hint: AppStrings.typeSchoolName,
          ),
          0.017.sh.verticalSpace,
          AuthTextField(
            label: AppStrings.universityName,
            hint: AppStrings.typeUniversityName,
          ),
          0.017.sh.verticalSpace,
          AuthDropdown(
            options: AppStrings.sports,
            label: AppStrings.sport,
            hint: AppStrings.selectSport,
            selectedOption: authProvider.selectedSport,
            onChanged: (val) => authController.setSport(val),
          ),
          0.017.sh.verticalSpace,
          AuthDropdown(
            options: AppStrings.skillLevels,
            label: 'Experience',
            hint: 'Intermediate',
            selectedOption: authProvider.selectedSkillLevel,
            onChanged: (val) => authController.setSkillLevel(val),
          ),
          0.017.sh.verticalSpace,
          AuthTextField(
            hint: AppStrings.enterYourPosition,
            label: AppStrings.position,
          ),
          0.017.sh.verticalSpace,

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
          0.017.sh.verticalSpace,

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
          0.017.sh.verticalSpace,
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
            authProvider.achievements.length,
            (i) => Column(
              children: [
                0.017.sh.verticalSpace,
                CustomTiles.achievementTile(
                  context,
                  achievement: authProvider.achievements[i],
                  onDelete: () => authController.removeAchievement(i),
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
            onTap: () => Navigator.pushNamed(
                context, RouteName.athleteCreateProfileAttachment),
            text: AppStrings.continueStr,
          ),
          //  0.014.sh.verticalSpace,
        ],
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
