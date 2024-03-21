import 'package:highlight/resources/basic_export.dart';
import 'package:highlight/resources/widgets/bottom_sheet.dart';

class JobDetailView extends StatelessWidget {
  final JobModel job;

  const JobDetailView({
    super.key,
    required this.job,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;
    return Scaffold(
      appBar: CustomAppBar.auth(
        context,
        title: AppStrings.jobDetails,
        titleColor: colors.primary,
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
                        style: textStyles.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      3.h.verticalSpace,
                      Text(
                        job.timeStamp.capatiliaze(),
                        style: textStyles.bodySmall?.copyWith(
                          color: colors.outline,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              InkWell(
                onTap: () {
                  CustomBottomSheet.jobOptionsSheet(context);
                },
                child: Icon(
                  Icons.more_vert,
                  color: colors.tertiary,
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
                        style: textStyles.labelSmall?.copyWith(
                          color: colors.onPrimary,
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {},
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
                          backgroundColor: colors.onPrimary.withOpacity(0.5),
                          shape: RoundedRectangleBorder(
                            side: BorderSide(
                              color: colors.primary,
                            ),
                            borderRadius: BorderRadius.circular(32.r),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              AppAssets.svg.savedBlue,
                              height: 24.h,
                              width: 24.w,
                            ),
                            3.w.horizontalSpace,
                            Text(
                              AppStrings.save,
                              style: textStyles.bodySmall,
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
            style: textStyles.bodySmall?.copyWith(
              color: colors.outline,
            ),
            maxLines: 2,
          ),
          G.divider(context),
          Wrap(
            runAlignment: WrapAlignment.start,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                AppStrings.tags,
                style: textStyles.titleLarge?.copyWith(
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
                    style: textStyles.bodySmall?.copyWith(
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ),
            ],
          ),
          20.h.verticalSpace,
          Text(
            AppStrings.description,
            style: textStyles.labelLarge?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          15.h.verticalSpace,
          Text(
            job.description,
            style: textStyles.bodySmall?.copyWith(
              color: colors.outline,
            ),
          ),
          20.h.verticalSpace,
          Text(
            AppStrings.requirements,
            style: textStyles.labelLarge?.copyWith(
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
                        color: colors.outline,
                      ),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 8.h),
                        child: CircleAvatar(
                          backgroundColor: colors.outline,
                          radius: 5,
                        ),
                      ),
                      11.w.horizontalSpace,
                      SizedBox(
                        width: 361.w,
                        child: Text(
                          job.requirements[i],
                          style: textStyles.bodySmall?.copyWith(
                            color: colors.outline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                20.h.verticalSpace,
              ],
            ),
          )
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
                bgColor: colors.primary,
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
                    bgColor: colors.primary,
                    text: AppStrings.markAsCompleted,
                  ),
                )
              : null,
    );
  }
}
