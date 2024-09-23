// ignore_for_file: prefer_const_constructors_in_immutables, unused_local_variable

import 'package:highlight/resources/basic_export.dart';

import '../../../athlete/chat/provider/chat_provider.dart';
import '../../business_job_alert_fragment/provider/job_alert_fragment_provider.dart';

class BusinessJobEmployeesView extends ConsumerStatefulWidget {
  final jobid;
  BusinessJobEmployeesView({super.key , this.jobid});

  @override
  ConsumerState<BusinessJobEmployeesView> createState() => _BusinessJobEmployeesViewState();
}

class _BusinessJobEmployeesViewState extends ConsumerState<BusinessJobEmployeesView> {
  final List<String> subTitles = [
    'Completed job!',
    'Pending job!',
  ];


    @override
  void initState() {
    Future.microtask((){
      Future.microtask(() {
      ref.read(businessJobProviderr.notifier).getSpecificJobsAlert('HIRED' , widget.jobid);
    });
    });
    super.initState();
  }


  @override
  Widget build(BuildContext context) {

   final jobsalertProvider = ref.watch(businessJobProviderr);
    final jobsalertController = ref.read(businessJobProviderr.notifier);

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.selectedAthletes,
      ),
      body:
       jobsalertProvider.loading?
       Utils.spinkit:
       ListView.separated(
        padding: [20.h, 24.w].symetricPad(),
        itemBuilder: (_, i) => jobEmployeeCard(context, subTitles[i] , jobsalertProvider.specificJobAlerts[i]),
        separatorBuilder: (_, i) => G.divider(
          context,
          h: 32.h,
        ),
        itemCount: jobsalertProvider.specificJobAlerts.length,
      ),
    );
  }

   Widget jobEmployeeCard(BuildContext context, String subTitle , athleteData) {
    return InkWell(
      onTap:  
           (){
            athleteData['Job']['hasCompletedByAthlete'] == true?
            Navigator.pushNamed(
                context,
                RouteName.businessEmployeeDetail,
                   arguments: MyArguments(
                      athleteid: athleteData['User']['id'],
                      otherData:  athleteData['Job']['id']
                    ),
              ):
               Navigator.pushNamed(
                    context,
                    RouteName.athleteProfile,
                    arguments: MyArguments(
                      athleteid: athleteData['User']['id'],
                    ),
                  );

             
          } ,

      child: Container(
        decoration: G.cardDecoration1(context),
        padding: 20.0.allPad(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
               SizedBox(
                height: 40,
                width: 40,
                child: ClipOval(
                  child: Image(
                      image: NetworkImage(athleteData['User']['profilePicture']) , fit: BoxFit.fill,),
                ),
              ),
                  12.w.horizontalSpace,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${athleteData['User']['fullName']}",
                          style: context.labelLarge.copyWith(
                            fontWeight: FontWeight.w700,
                            color: context.primary,
                          ),
                        ),
                        5.h.verticalSpace,
                         athleteData['Job']['hasCompletedByAthlete'] == true?
                        Text(
                          'Job Completed',
                          style: context.bodySmall.copyWith(
                            color: Color(0XFF00C21F)
                          ),
                        ):
                       Text(
                          'Job Pending',
                          style: context.bodySmall.copyWith(
                            color: Color(0XFFDF2623)
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            CustomTextButton(
              onTap: (){
                 ref.read(chatsProvider.notifier).createChatRoom( athleteData['User']['id'], context); 
              }
                   ,
              fixedSize: Size(113.w, 32.h),
              bgColor: context.primary,
              widget: Text(
                AppStrings.message,
                style: context.labelSmall.copyWith(
                  color: context.onPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
