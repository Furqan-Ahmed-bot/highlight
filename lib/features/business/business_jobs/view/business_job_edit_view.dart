// ignore_for_file: prefer_const_constructors_in_immutables, avoid_print

import 'dart:io';
import 'package:highlight/resources/basic_export.dart';
import '../../business_create_job_fragment/provider/business_job_provider.dart';
import '../../business_create_job_fragment/provider/get_allsports_provider.dart';

class BusinessEditPostedJob extends ConsumerStatefulWidget {
  final jobdata;
  final jobisDarft;
  BusinessEditPostedJob({super.key, this.jobdata, this.jobisDarft});

  @override
  ConsumerState<BusinessEditPostedJob> createState() =>
      _BusinessEditPostedJobState();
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

  @override
  void initState() {
    Future.microtask(() {
      print('Jobs Data ${widget.jobdata}');
      ref.read(businessJobProvider.notifier).initCreateState(
          title: widget.jobdata['title'],
          desc: widget.jobdata['description'],
          salary: widget.jobdata['salary'].toString());
      ref.read(getAllSportsProvider.notifier).getAllsports();
      ref
          .read(businessJobProvider.notifier)
          .updateJobTypeTag(widget.jobdata['type'], widget.jobdata['type']);

      ref
          .read(businessJobProvider.notifier)
          .setChecked(widget.jobdata['isUniversityAthleteOnly']);
      ref.read(businessJobProvider.notifier).updateSportTag(
          widget.jobdata['Sport']['name'],
          widget.jobdata['Sport']['id'].toString());

      bannerimage = widget.jobdata['bannerImage'];

      for (var i = 0; i < AppStrings.jobTypes.length; i++) {
        if (AppStrings.jobTypes[i]['value'] == widget.jobdata['type']) {
          ref.read(businessJobProvider.notifier).updateJobTypeTag(
              AppStrings.jobTypes[i]['name'], AppStrings.jobTypes[i]['value']);
        }
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final getAllJobsState = ref.watch(getAllSportsProvider);
    final createJobProvider = ref.watch(businessJobProvider).createJobState;

    final controller = ref.read(businessJobProvider.notifier);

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
                  value: createJobProvider == null
                      ? false
                      : createJobProvider.isUniversityAthlete,
                  onChanged: (value) {
                    controller.setChecked(value ?? false);
                  },
                ),
              ),
              Text(
                'For University Athletes',
                style: TextStyle(fontSize: 16),
              )
            ],
          ),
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
                  title: AppStrings.sport,
                  options: getAllJobsState.allSport,
                  isMultiple: true,
                  value: createJobProvider?.sportTag, onTap: (p0) {
                controller.updateSportTag(p0['name'], p0['id'].toString());
              }),
            )
          ],

          30.h.verticalSpace,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: CustomBottomSheet.selectableTagBox(context,
                title: AppStrings.jobType,
                options: AppStrings.jobTypes,
                isMultiple: true,
                value: createJobProvider?.jobTypeTag, onTap: (p0) {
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
    );
  }
}
