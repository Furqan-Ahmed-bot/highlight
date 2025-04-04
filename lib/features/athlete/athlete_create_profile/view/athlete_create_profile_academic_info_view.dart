// ignore_for_file: prefer_const_constructors

import 'package:highlight/features/athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';
import 'package:highlight/resources/basic_export.dart';

import '../../../business/business_profile/provider/business_profile_provider.dart';

class AthleteCreateProfileAcademicInfoView extends ConsumerStatefulWidget {
  AthleteCreateProfileAcademicInfoView({super.key});

  @override
  _AthleteCreateProfileAcademicInfoViewState createState() => _AthleteCreateProfileAcademicInfoViewState();
}

class _AthleteCreateProfileAcademicInfoViewState extends ConsumerState<AthleteCreateProfileAcademicInfoView> {
  final TextEditingController dobController = TextEditingController();
  final TextEditingController schoolNameController = TextEditingController();
  final TextEditingController uniNameController = TextEditingController();
  final TextEditingController searchUniNameController = TextEditingController();

  final TextEditingController instgramUserNameController = TextEditingController();
  final TextEditingController positionController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    Future.microtask(() {
      ref.read(athleteCreateProfileProvider.notifier).getAllUniversities();
      Future.delayed(Duration(milliseconds: 500), () {
        ref.read(athleteCreateProfileProvider.notifier).getAllSportCategories();
      });
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final athleteProfileProvider = ref.watch(athleteCreateProfileProvider);
    final athleteProfileController = ref.read(athleteCreateProfileProvider.notifier);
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
            // AuthTextField(
            //   maxLine: 1,
            //   label: AppStrings.instgramUserName,
            //   hint: AppStrings.enterYourInstgramUserName,
            //   icon: AppAssets.svg.profileGrey,
            //   controller: instgramUserNameController,
            // ),
            // 0.017.sh.verticalSpace,
            // AuthTextField(
            //   maxLine: 1,
            //   label: AppStrings.schoolName,
            //   hint: AppStrings.typeSchoolName,
            //   controller: schoolNameController,
            // ),

            0.017.sh.verticalSpace,
            InkWell(
              onTap: () {
                print('dsdsdsds');
                showDialog(
                  context: context,
                  builder: (_) {
                    return Consumer(
                      // Use Consumer to watch the provider
                      builder: (c, ref, _) {
                        final athleteProfileProvider = ref.watch(athleteCreateProfileProvider);

                        return AlertDialog(
                          backgroundColor: Colors.white,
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
                                athleteProfileController.selectUniversity(value);
                              }
                            },
                          ),
                          content: SizedBox(
                            height: 300,
                            width: 300,
                            child: ListView.builder(
                              itemCount: athleteProfileProvider.filteredUniversityData.length,
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                return ListTile(
                                  title: Text(
                                    athleteProfileProvider.filteredUniversityData[index]['name'],
                                    style: const TextStyle(color: Color(0XFF172671)),
                                  ),
                                  onTap: () {
                                    athleteProfileController.selectUniversityName(athleteProfileProvider.filteredUniversityData[index]);
                                    Navigator.pop(context, athleteProfileProvider.filteredUniversityData[index]);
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
                options: athleteProfileProvider.allUniversitiesNames,
                label: 'University',
                hint: 'Select university',
                selectedOption: athleteProfileProvider.selectedUniversity,
                // onChanged: (val) => athleteProfileController.setSport(val),
                validation: (v) {
                  if (v == null || v.isEmpty) {
                    return 'Please Select University';
                  }
                  return null;
                },
              ),
            ),

            0.017.sh.verticalSpace,
            AuthDropdown(
              options: athleteProfileProvider.allSportNames,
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
              maxLine: 1,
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
            Text(
              AppStrings.athleticAchievements,
              style: context.labelLarge,
            ),
            0.015.sh.verticalSpace,
            Row(
              children: [
                Text(
                  AppStrings.medals,
                  style: context.labelMedium.copyWith(fontWeight: FontWeight.w700),
                ),
                0.106.sw.horizontalSpace,
                Text(
                  AppStrings.gameChampionship,
                  style: context.labelMedium.copyWith(fontWeight: FontWeight.w700),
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
                    onDelete: () => athleteProfileController.removeAchievement(i),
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
                if (formKey.currentState?.validate() ?? false) {
                  final data = {
                    "instagramUsername": instgramUserNameController.text.trim().isEmpty ? null : instgramUserNameController.text.trim(),
                    "sportId": athleteProfileProvider.selectedSportId,
                    "position": positionController.text.trim(),
                    "experience": athleteProfileProvider.selectedSkillLevel!,
                  };
                  if (athleteProfileProvider.selectedUniversityId != null) {
                    data['universityId'] = athleteProfileProvider.selectedUniversityId;
                  }
                  if (schoolNameController.text.trim().isNotEmpty) {
                    data["schoolName"] = schoolNameController.text.trim();
                  }
                  if (uniNameController.text.trim().isNotEmpty) {
                    data["universityName"] = uniNameController.text.trim();
                  }
                  G.Log(data);
                  athleteProfileController.uploadAcademicsInfo(context, data);
                }
              },
              text: AppStrings.continueStr,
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
                decoration: BoxDecoration(color: context.background, borderRadius: BorderRadius.circular(7.r)),
                padding: EdgeInsets.symmetric(vertical: 0.032.sh, horizontal: 0.055.sw),
                margin: EdgeInsets.symmetric(horizontal: 0.055.sw),
                child: Stack(
                  children: [
                    Column(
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
                        CustomTextButton(
                          onTap: () {
                            if (nameController.text.isEmpty) {
                              Utils.warningBar(context: context, message: 'Add Game/Championship');
                            } else if (medalController.text.isEmpty) {
                              Utils.warningBar(context: context, message: 'Add Medal Count');
                            } else {
                              ref
                                  .read(athleteCreateProfileProvider.notifier)
                                  .addAchievement(name: nameController.text.trim(), medals: medalController.text.trim());
                              Navigator.pop(context);
                            }
                          },
                          text: AppStrings.add,
                        ),
                      ],
                    ),
                    Positioned(
                      right: 0,
                      top: 0,
                      child: SizedBox.square(
                        dimension: 22.h,
                        child: IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          style: IconButton.styleFrom(
                            padding: EdgeInsets.zero,
                            backgroundColor: Colors.red,
                            fixedSize: Size(
                              22.w,
                              22.h,
                            ),
                          ),
                          iconSize: 15,
                          icon: Icon(
                            Icons.close,
                            color: context.onPrimary,
                          ),
                        ),
                      ),
                    )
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
