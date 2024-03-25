import 'package:highlight/features/athlete/auth/provider/auth_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class CreateProfileAcademicInfoView extends ConsumerWidget {
  CreateProfileAcademicInfoView({super.key});

  final TextEditingController dobController = TextEditingController();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authProvider = ref.watch(authProviderNotifier);
    final authController = ref.read(authProviderNotifier.notifier);
    final textStyles = Theme.of(context).textTheme;

    return Scaffold(
      appBar: CustomAppBar.auth(
        context,
        title: AppStrings.createProfile,
        titleColor: Theme.of(context).colorScheme.primaryContainer,
        actionStr: '2/3',
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 0.055.sw, vertical: 34.h),
        children: [
          AuthTextField(
            label: AppStrings.schoolName,
            hint: AppStrings.typeSchoolName,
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
            options: AppStrings.yearOptions,
            label: AppStrings.year,
            hint: 'Freshman',
            selectedOption: authProvider.selectedYear,
            onChanged: (val) => authController.setYear(val),
          ),
          0.017.sh.verticalSpace,
          AuthTextField(
            hint: AppStrings.enterYourPosition,
            label: AppStrings.position,
          ),
          0.017.sh.verticalSpace,

          Text(
            AppStrings.attachment,
            style: textStyles.labelMedium,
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
            style: textStyles.labelLarge,
          ),
          0.015.sh.verticalSpace,
          Row(
            children: [
              Text(
                AppStrings.medals,
                style: textStyles.labelMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              0.106.sw.horizontalSpace,
              Text(
                AppStrings.gameChampionship,
                style: textStyles.labelMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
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
            onTap: () =>
                Navigator.pushNamed(context, RouteName.createProfileAttachment),
            text: AppStrings.continueStr,
          ),
          //  0.014.sh.verticalSpace,
        ],
      ),
    );
  }

  dynamic addAchievment(context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;
    final TextEditingController nameController = TextEditingController();
    final TextEditingController medalController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return Material(
          color: Colors.transparent,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                    color: colors.background,
                    borderRadius: BorderRadius.circular(7.r)),
                padding: EdgeInsets.symmetric(
                    vertical: 0.032.sh, horizontal: 0.055.sw),
                margin: EdgeInsets.symmetric(horizontal: 0.055.sw),
                child: Column(
                  children: [
                    Text(
                      AppStrings.addAchievement,
                      style: textStyles.titleLarge,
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
                              .read(authProviderNotifier.notifier)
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
