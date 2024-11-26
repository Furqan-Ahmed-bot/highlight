// ignore_for_file: prefer_const_constructors_in_immutables, avoid_print, prefer_const_constructors, prefer_is_empty, unnecessary_brace_in_string_interps

import 'dart:io';
import 'package:highlight/resources/basic_export.dart';
import '../../../athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';
import '../../business_create_job_fragment/provider/business_job_provider.dart';
import '../../business_create_job_fragment/provider/get_allsports_provider.dart';
import '../../business_wallet/provider/add_funds_provider.dart';

class BusinessEditPostedJob extends ConsumerStatefulWidget {
  final jobdata;
  final jobisDarft;
  BusinessEditPostedJob({super.key, this.jobdata, this.jobisDarft});

  @override
  ConsumerState<BusinessEditPostedJob> createState() => _BusinessEditPostedJobState();
}

class _BusinessEditPostedJobState extends ConsumerState<BusinessEditPostedJob> {
  final ValueNotifier<String?> jobSport = ValueNotifier(null);

  final ValueNotifier<String?> jobType = ValueNotifier(null);
  final ValueNotifier<String?> jobCompensation = ValueNotifier(null);
  final ValueNotifier<File?> jobImage = ValueNotifier(null);
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final requirmentController = TextEditingController();
  final salaryController = TextEditingController();
  var type = '';
  dynamic bannerimage;
  List universitiesName = [];

  @override
  void initState() {
    Future.microtask(() {
      ref.read(addFundProvider.notifier).getfunds();
      print('Jobs Data ${widget.jobdata}');
      ref
          .read(businessJobProvider.notifier)
          .initCreateState(title: widget.jobdata['title'], desc: widget.jobdata['description'], salary: widget.jobdata['salary'].toString());
      ref.read(getAllSportsProvider.notifier).getAllsports();
      // ref
      //     .read(businessJobProvider.notifier)
      //     .updateJobTypeTag(widget.jobdata['type'], widget.jobdata['type']);

      ref.read(businessJobProvider.notifier).setChecked(widget.jobdata['forAllUniversities']);
      ref.read(businessJobProvider.notifier).forSingleUniversity(widget.jobdata['forSpecificUniversities']);
      ref.read(athleteCreateProfileProvider.notifier).editUniversities(widget.jobdata['JobTargetedUniversities']);

      // }
      print('Ids ${UniversityIds}');
      ref.read(businessJobProvider.notifier).updateSportTag(widget.jobdata['Sport']['name'], widget.jobdata['Sport']['id'].toString());

      bannerimage = widget.jobdata['bannerImage'];

      for (var i = 0; i < AppStrings.jobTypes.length; i++) {
        if (AppStrings.jobTypes[i]['value'] == widget.jobdata['type']) {
          ref.read(businessJobProvider.notifier).updateJobTypeTag(AppStrings.jobTypes[i]['name'], AppStrings.jobTypes[i]['value']);
        }
      }

      ref.read(athleteCreateProfileProvider.notifier).getAllUniversities();
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final getAllJobsState = ref.watch(getAllSportsProvider);
    final createJobProvider = ref.watch(businessJobProvider).createJobState;
    final athleteProfileProvider = ref.watch(athleteCreateProfileProvider);
    final controller = ref.read(businessJobProvider.notifier);
    final athleteProfileController = ref.read(athleteCreateProfileProvider.notifier);

    return Scaffold(
        appBar: CustomAppBar.primary(
          context,
          title: AppStrings.editJob,
          actionStr: AppStrings.save,
          onActionTap: () {
            controller.editJob(context, widget.jobdata['id'], widget.jobisDarft);
          },
        ),
        body: ListView(
          padding: 24.0.horizontalPad(),
          children: [
            30.h.verticalSpace,
            AuthTextField(
              controller: createJobProvider?.titleController,
              label: AppStrings.jobTitle,
              hint: AppStrings.enterJobTitle,
            ),
            16.h.verticalSpace,
            AuthTextField(
              controller: createJobProvider?.descriptionController,
              label: AppStrings.description,
              hint: AppStrings.writeDescription,
              minLine: 5,
              maxLine: 5,
            ),
            // 16.h.verticalSpace,
            // AuthTextField(
            //   controller: createJobProvider?.qualificationController,
            //   label: AppStrings.requirements,
            //   hint: '',
            // ),
            16.h.verticalSpace,
            AuthTextField(
              controller: createJobProvider?.salaryController,
              label: AppStrings.salary,
              hint: '\$100',
              readOnly: widget.jobisDarft ? false : true,
            ),
            16.h.verticalSpace,
            Row(
              children: [
                Transform.scale(
                  scale: 1.3,
                  child: Checkbox(
                    side: BorderSide(color: Color(0XFFF6530F)),
                    value: createJobProvider == null ? false : createJobProvider.isUniversityAthlete,
                    onChanged: (value) {
                      controller.setChecked(value ?? false);
                    },
                  ),
                ),
                Text(
                  'For All Universitites',
                  style: TextStyle(fontSize: 16),
                )
              ],
            ),

            10.verticalSpace,
            Row(
              children: [
                Transform.scale(
                  scale: 1.3,
                  child: Checkbox(
                    side: BorderSide(color: Color(0XFFF6530F)),
                    value: createJobProvider == null ? false : createJobProvider.forSingleUniversity,
                    onChanged: (value) {
                      controller.forSingleUniversity(value ?? false);
                    },
                  ),
                ),
                Text(
                  'For Single Universitites',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
            if (createJobProvider!.forSingleUniversity == true) ...[
              InkWell(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return Consumer(
                        // Use Consumer to watch the provider
                        builder: (context, ref, _) {
                          final athleteProfileProvider = ref.watch(athleteCreateProfileProvider);

                          return AlertDialog(
                            backgroundColor: Colors.white,
                            title: TextFormField(
                              style: const TextStyle(color: Colors.black),
                              decoration: const InputDecoration(
                                labelText: 'Search',
                                prefixIcon: Icon(
                                  Icons.search,
                                  color: Colors.black,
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
                                      style: const TextStyle(color: Colors.black),
                                    ),
                                    onTap: () {
                                      athleteProfileController.selectSingleUniversity(athleteProfileProvider.filteredUniversityData[index]);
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
                  options: athleteProfileProvider.allUniversitiesNames,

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
              if (athleteProfileProvider.selectedUniversities.length > 0) ...[
                10.verticalSpace,
                SizedBox(
                  height: 50,
                  child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      physics: ScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: athleteProfileProvider.selectedUniversities.length,
                      padding: EdgeInsets.symmetric(vertical: 0, horizontal: 0),
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.all(3.5),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Color(0XFFF6530F),
                              borderRadius: BorderRadius.all(Radius.circular(10)),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                children: [
                                  Text(
                                    '${athleteProfileProvider.selectedUniversities[index]['name']}',
                                    style: TextStyle(color: Colors.white, fontSize: 13),
                                  ),
                                  10.horizontalSpace,
                                  InkWell(
                                      onTap: () {
                                        athleteProfileController.removeSelectedUniversitites(athleteProfileProvider.selectedUniversities[index]);
                                        // setState(() {
                                        //   widget.TagList.removeAt(index);
                                        // });
                                        // athleteProfileController.removeSelectedUniversity(athleteProfileProvider.selectedUniversities[index] );
                                      },
                                      child: Icon(
                                        Icons.cancel,
                                        color: Colors.white,
                                      ))
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                ),
              ],
            ],

            30.h.verticalSpace,
            Text(
              AppStrings.requiredTags,
              style: context.labelLarge.copyWith(
                fontWeight: FontWeight.w900,
              ),
            ),
            18.h.verticalSpace,
            if (getAllJobsState.loading) ...[
              Center(
                child: Utils.spinkit,
              )
            ] else ...[
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: CustomBottomSheet.selectableTagBox(context,
                    title: AppStrings.sport, options: getAllJobsState.allSport, isMultiple: true, value: createJobProvider?.sportTag, onTap: (p0) {
                  controller.updateSportTag(p0['name'], p0['id'].toString());
                }),
              )
            ],

            30.h.verticalSpace,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: CustomBottomSheet.selectableTagBox(context,
                  title: AppStrings.jobType, options: AppStrings.jobTypes, isMultiple: true, value: createJobProvider?.jobTypeTag, onTap: (p0) {
                controller.updateJobTypeTag(p0['name'], p0['value']);
              }),
            ),
            // 30.h.verticalSpace,
            // ValueListenableBuilder(
            //   valueListenable: jobCompensation,
            //   builder: (_, type, c) {
            //     return Column(
            //       crossAxisAlignment: CrossAxisAlignment.start,
            //       children: CustomBottomSheet.selectableTagBox(
            //         context,
            //         title: AppStrings.compensation,
            //         options: AppStrings.compensations,
            //         isMultiple: true,
            //         value: type,
            //         onTap: (p0) => jobCompensation.value = p0,
            //       ),
            //     );
            //   },
            // ),
            30.h.verticalSpace,
            ValueListenableBuilder(
              valueListenable: jobImage,
              builder: (_, image, c) {
                return CustomCard.uploadFileWithDottedBorder(
                  context,
                  file: image,
                  networkImage: bannerimage,
                  title: AppStrings.uploadImage,
                  onTap: () => HelperFuctions.pickImage().then((value) {
                    jobImage.value = value;
                    controller.updateImage(value);
                  }),
                  onDelete: () => jobImage.value = null,
                );
              },
            ),
            30.h.verticalSpace,
          ],
        ),
        bottomNavigationBar: widget.jobisDarft
            ? Padding(
                padding: EdgeInsets.only(
                  left: 0.055.sw,
                  right: 0.055.sw,
                  bottom: 0.035.sh,
                  top: 0.016.sh,
                ),
                child: CustomTextButton(
                  onTap: () {
                    if (G.widthdrawbalance < int.parse(createJobProvider!.salaryController.text)) {
                      CustomDialog.businessFundsAlert(
                        context,
                        onCancel: () => Navigator.pop(context),
                        onConfirm: () => Navigator.popAndPushNamed(
                          context,
                          RouteName.businessAddFund,
                        ),
                      );
                    } else {
                      controller.publishJob(context, widget.jobdata['id']);
                    }
                  },
                  fixedSize: Size(
                    182.w,
                    52.h,
                  ),
                  text: AppStrings.postJob,
                  bgColor: context.primary,
                ),
              )
            : null);
  }
}
