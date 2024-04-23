import 'package:highlight/resources/basic_export.dart';

class JobDetailView extends StatelessWidget {
  final JobModel job;

  JobDetailView({
    super.key,
    required this.job,
  });
  ValueNotifier<bool> isSaved = ValueNotifier(false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.jobDetails,
        titleColor: context.primary,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: 0.055.sw,
          vertical: 0.032.sh,
        ),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomImages.userAvatar(context),
                  12.w.horizontalSpace,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        job.name,
                        style: context.titleMedium.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      3.h.verticalSpace,
                      Text(
                        job.timeStamp.capatiliaze(),
                        style: context.bodySmall.copyWith(
                          color: context.outline,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              InkWell(
                onTap: () {
                  CustomBottomSheet.athletejobOptionsSheet(context);
                },
                child: Icon(
                  Icons.more_vert,
                  color: context.tertiary,
                  size: 25.sp,
                ),
              )
            ],
          ),
          16.h.verticalSpace,
          SizedBox(
            height: 163.h,
            child: Stack(
              children: [
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  top: 0,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(7.r),
                    child: Image.asset(
                      job.image.isNotEmpty
                          ? job.image
                          : AppAssets.images.athlete1
                      // job?.image ?? AppAssets.images.athlete1
                      ,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  top: 0,
                  left: 10,
                  right: 10,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppStrings.sponsorship,
                        style: context.labelSmall.copyWith(
                          color: context.onPrimary,
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          isSaved.value = !isSaved.value;
                        },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          maximumSize: Size(
                            79.w,
                            32.h,
                          ),
                          minimumSize: Size(
                            79.w,
                            32.h,
                          ),
                          backgroundColor: context.onPrimary.withOpacity(0.5),
                          shape: RoundedRectangleBorder(
                            side: BorderSide(
                              color: context.primary,
                            ),
                            borderRadius: BorderRadius.circular(32.r),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ValueListenableBuilder(
                              valueListenable: isSaved,
                              builder: (context, value, child) =>
                                  SvgPicture.asset(
                                value
                                    ? AppAssets.svg.savedBlueFilled
                                    : AppAssets.svg.savedBlue,
                                height: 24.h,
                                width: 24.w,
                              ),
                            ),
                            3.w.horizontalSpace,
                            Text(
                              AppStrings.save,
                              style: context.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          12.h.verticalSpace,
          Text(
            job.imageCaption,
            style: context.bodySmall.copyWith(
              color: context.outline,
            ),
            maxLines: 2,
          ),
          G.divider(context),
          Text(
            'Job Title',
            style: context.labelLarge.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          15.h.verticalSpace,
          Wrap(
            runAlignment: WrapAlignment.start,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                AppStrings.tags,
                style: context.titleLarge.copyWith(
                  fontWeight: FontWeight.w900,
                ),
              ),
              12.w.horizontalSpace,
              ...List.generate(
                job.tags.length,
                (index) => Padding(
                  padding: EdgeInsets.only(right: 18.w),
                  child: Text(
                    job.tags[index],
                    style: context.bodySmall.copyWith(
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ),
            ],
          ),
          15.h.verticalSpace,
          Text(
            AppStrings.jobType,
            style: context.titleLarge.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          15.h.verticalSpace,
          Text(
            AppStrings.description,
            style: context.labelLarge.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          15.h.verticalSpace,
          Text(
            job.description,
            style: context.bodySmall.copyWith(
              color: context.outline,
            ),
          ),
          20.h.verticalSpace,
          Text(
            AppStrings.requirements,
            style: context.labelLarge.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          15.h.verticalSpace,
          ...List.generate(
            job.requirements.length,
            (i) => Column(
              children: [
                Container(
                  padding: EdgeInsets.only(bottom: 10.h),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: context.outline,
                      ),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 8.h),
                        child: CircleAvatar(
                          backgroundColor: context.outline,
                          radius: 5,
                        ),
                      ),
                      11.w.horizontalSpace,
                      SizedBox(
                        width: 361.w,
                        child: Text(
                          job.requirements[i],
                          style: context.bodySmall.copyWith(
                            color: context.outline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                20.h.verticalSpace,
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.salary,
                style: context.labelLarge.copyWith(
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                '\$ 20',
                style: context.labelLarge.copyWith(
                  fontWeight: FontWeight.w900,
                  color: context.outline,
                ),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: job.status == 'not-applied'
          ? Padding(
              padding: EdgeInsets.only(
                left: 0.055.sw,
                right: 0.055.sw,
                bottom: 0.035.sh,
                top: 0.016.sh,
              ),
              child: CustomTextButton(
                onTap: () => Navigator.pushNamed(
                  context,
                  RouteName.jobApply,
                  arguments: MyArguments(data: job),
                ),
                bgColor: context.primary,
                text: AppStrings.applyNow,
              ),
            )
          : job.status == 'open'
              ? Padding(
                  padding: EdgeInsets.only(
                    left: 0.055.sw,
                    right: 0.055.sw,
                    bottom: 0.035.sh,
                    top: 0.016.sh,
                  ),
                  child: CustomTextButton(
                    onTap: () => CustomDialog.successDialog(
                      context,
                      buttonText: AppStrings.goBack,
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.pop(context);
                      },
                    ),
                    bgColor: context.primary,
                    text: AppStrings.markAsCompleted,
                  ),
                )
              : null,
    );
  }
}
