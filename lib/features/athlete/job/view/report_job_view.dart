// ignore_for_file: unused_local_variable

import 'package:highlight/features/athlete/job/provider/job_state_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class ReportJobView extends ConsumerWidget {
  final jobId;
   ReportJobView({super.key , this.jobId});
  final descriptionController =  TextEditingController();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final jobProvider = ref.watch(jobStateProvider);
    final jobController = ref.read(jobStateProvider.notifier);
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.reportReason,
        titleColor: context.primary,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: 0.055.sw,
          vertical: 0.032.sh,
        ),
        children: [
          Text(
            'Description',
            style: context.titleMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          // 31.h.verticalSpace,
          // CustomTiles.radioTextTile(
          //   context,
          //   text: AppStrings.reportReasons[0],
          //   isSelected: jobProvider.reportReason == AppStrings.reportReasons[0],
          //   onTap: () =>
          //       jobController.setReportReason(AppStrings.reportReasons[0]),
          // ),
          // G.divider(context, h: 32.h),
          // CustomTiles.radioTextTile(
          //   context,
          //   text: AppStrings.reportReasons[1],
          //   isSelected: jobProvider.reportReason == AppStrings.reportReasons[1],
          //   onTap: () =>
          //       jobController.setReportReason(AppStrings.reportReasons[1]),
          // ),
          // G.divider(context, h: 32.h),
          // CustomTiles.radioTextTile(
          //   context,
          //   text: AppStrings.reportReasons[2],
          //   isSelected: jobProvider.reportReason == AppStrings.reportReasons[2],
          //   onTap: () =>
          //       jobController.setReportReason(AppStrings.reportReasons[2]),
          // ),
          // G.divider(context, h: 32.h),
          // CustomTiles.radioTextTile(
          //   context,
          //   text: AppStrings.reportReasons[3],
          //   isSelected: jobProvider.reportReason == AppStrings.reportReasons[3],
          //   onTap: () =>
          //       jobController.setReportReason(AppStrings.reportReasons[3]),
          // ),
          30.h.verticalSpace,
          AuthTextField(
            controller: descriptionController,
            hint: '',
            minLine: 8,
            maxLine: 8,
          )
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          left: 0.055.sw,
          right: 0.055.sw,
          bottom: 0.035.sh,
          top: 0.016.sh,
        ),
        child: CustomTextButton(
          loader: jobProvider.isloading ? true : false,
          onTap: () {

       if(descriptionController.text.isEmpty){
           Utils.warningBar(context: context, message: 'Description Should Not be Empty');
       }
       else{
        var data = {
              'jobId'  : jobId,
              'reason' : descriptionController.text
             };
              jobController.ReportJob(context, data);         
       }
          },
          text: AppStrings.report,
        ),
      ),
    );
  }
}
