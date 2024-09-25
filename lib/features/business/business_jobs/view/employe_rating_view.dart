// ignore_for_file: prefer_const_constructors_in_immutables, unused_local_variable

import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:highlight/resources/basic_export.dart';

import '../../../athlete/chat/provider/chat_provider.dart';
import '../../business_job_alert_fragment/provider/job_alert_fragment_provider.dart';
import '../../business_profile/provider/business_profile_provider.dart';

class EmployeRatingView extends ConsumerStatefulWidget {
  final profile;
  final name;
  final address;
  final athleteid;
  final jobid;
  EmployeRatingView({super.key, this.profile, this.name, this.address , this.athleteid , this.jobid});

  @override
  ConsumerState<EmployeRatingView> createState() => _EmployeRatingViewState();
}

class _EmployeRatingViewState extends ConsumerState<EmployeRatingView> {

 
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final jobsalertProvider = ref.watch(businessJobProviderr);
    final jobsalertController = ref.read(businessJobProviderr.notifier);
    var athleteratings;

    return Scaffold(
        appBar: CustomAppBar.primary(
          context,
          title: 'Ratings',
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              20.verticalSpace,
              mainDetailCard(context),
              30.verticalSpace,
              Container(
                  width: 382.w,
                  decoration: G.cardDecoration1(context),
                  padding:
                      EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Give a Rate',
                        style: context.labelLarge.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      20.verticalSpace,
                      RatingBar.builder(
                        // ignoreGestures: true,
                        glow: false,
                        minRating: 0,
                        itemSize: 25,
                        direction: Axis.horizontal,
                        allowHalfRating: true,
                        itemCount: 5,
                        itemPadding: EdgeInsets.symmetric(horizontal: 1.w),
                        itemBuilder: (context, _) => Image.asset(
                            "assets/images/Icon ionic-ios-star.png"),
                        onRatingUpdate: (rating) {
                          athleteratings = rating;
                          // ignore: avoid_print
                          print(rating);
                        },
                      ),
                    ],
                  )),
              30.verticalSpace,
              CustomTextButton(
                onTap: () {
                  if(athleteratings == null){
                    Utils.warningBar(context: context, message: 'Please Give Rating');
                     
                  }
                  else{
                    var data = {
                      'jobId' : widget.jobid,
                      'rating' : athleteratings
                    };
                     jobsalertController.giveRating(data, widget.athleteid , context);
                  }
                },
                bgColor: context.primary,
                text: 'Submit',
              ),
            ],
          ),
        ));
  }

  Widget mainDetailCard(BuildContext context) {
    return Consumer(builder: (context, WidgetRef ref, child) {
      final user = ref.watch(businessProfileProvider).user;
      return Container(
        width: 382.w,
        decoration: G.cardDecoration1(context),
        padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 60,
                  width: 60,
                  child: ClipOval(
                    child: Image(
                      image: NetworkImage(widget.profile),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                15.w.horizontalSpace,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${widget.name}',
                      style: context.labelLarge.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    3.h.verticalSpace,
                    Text(
                      'Athletics',
                      style: context.bodySmall?.copyWith(
                        color: context.secondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    3.h.verticalSpace,
                    Text(
                      '${widget.address}',
                      style: context.bodySmall.copyWith(
                        color: context.outline,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      );
    });
  }
}
