// ignore_for_file: unused_local_variable

import 'package:highlight/features/athlete/athlete_schedules/provider/athlete_schedules_provider.dart';
import 'package:highlight/model/date_range_model.dart';
import 'package:highlight/resources/basic_export.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../chat/provider/chat_provider.dart';

class AthleteSchedulesFragmentView extends ConsumerStatefulWidget {
  const AthleteSchedulesFragmentView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AthleteSchedulesFragmentViewState();
}

class _AthleteSchedulesFragmentViewState
    extends ConsumerState<AthleteSchedulesFragmentView> {
  @override
  void initState() {
    Future.microtask(() {
      ref.read(chatsProvider.notifier).getAllShedules();
    });
    super.initState();
  }

  final List<String> tabs = [
    'Upcoming Dates',
    'Past Dates',
  ];

  @override
  Widget build(BuildContext context) {
    final chatState = ref.watch(chatsProvider);
    final chatController = ref.read(chatsProvider.notifier);

    return DefaultTabController(
      length: tabs.length,
      initialIndex: 0,
      child: Column(
        children: [
          34.h.verticalSpace,
          CustomTabBar.detault(
            context,
            tabs,
          ),
          Expanded(
            child: TabBarView(
              children: [
                chatState.loading
                    ? Utils.spinkit
                    : buildScheduleJobsUi(
                        context, chatState.upcomingSchedules, 0),
                buildScheduleJobsUi(context, chatState.pastSchedules, 1),
              ],
            ),
          ),
        ],
      ),
    );
    // chatState.loading?
    // Utils.spinkit:
    // buildScheduleJobsUi(context, chatState.upcomingSchedules);
    // scheduleJobs.when(
    //   data: (jobs) => buildScheduleJobsUi(context, jobs),
    //   error: (error, stackTrace) => G.errorWidget(context),
    //   loading: () => G.loadingWidget(context),
    // );
  }

  Widget buildScheduleJobsUi(BuildContext context, sheduleData, index) {
    return Column(
      children: [
        28.h.verticalSpace,
        Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 0.055.sw),
          child: SearchFilterField(
            onChanged: (value) {
              ref
                  .read(chatsProvider.notifier)
                  .searchFilteredAthlete(value, index);
            },
            hint: AppStrings.searchHint,
            suffix: SizedBox(
              height: 24.h,
              width: 24.w,
              child: InkWell(
                onTap: () => rangeDatePickerDialog(context, index),
                child: SvgPicture.asset(
                  AppAssets.svg.calendarBlue,
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 0.055.sw),
            itemBuilder: (_, i) =>
                CustomCard.scheduleJob(context, sheduleData[i]),
            separatorBuilder: (_, i) => 12.h.verticalSpace,
            itemCount: sheduleData.length,
          ),
        ),
      ],
    );
  }

  dynamic rangeDatePickerDialog(BuildContext context, index) {
    dynamic startDate;
    dynamic endDate;
    ValueNotifier<RangeDateTime?> rangeDate = ValueNotifier(
      RangeDateTime(
        start: DateTime(2024, 3, 10),
        end: DateTime(2024, 3, 13),
      ),
    );

    return showDialog(
      context: context,
      builder: (context) => Material(
        color: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              color: context.tertiary,
              child: Center(
                child: Container(
                  width: 382.w,
                  // height: 555.h,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.r),
                      color: context.onPrimary,
                      boxShadow: [
                        BoxShadow(
                          color: context.onPrimary.withOpacity(0.2),
                          blurRadius: 25,
                        )
                      ]),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          SizedBox(
                            height: 53.h,
                            width: 63.w,
                          ),
                          Text(
                            'Select Dates',
                            style: context.labelLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Align(
                            alignment: Alignment.topRight,
                            child: InkWell(
                              onTap: () => Navigator.pop(context),
                              child: Container(
                                height: 53.h,
                                width: 63.w,
                                decoration: BoxDecoration(
                                    color: context.onPrimary,
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(15.r),
                                      bottomLeft: Radius.circular(25.r),
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color:
                                            context.tertiary.withOpacity(0.1),
                                        offset: const Offset(-2, 2),
                                        blurRadius: 15,
                                      )
                                    ]),
                                child: Icon(
                                  Icons.close,
                                  size: 30.sp,
                                  color: const Color(0XFF002461),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      20.h.verticalSpace,
                      ValueListenableBuilder(
                          valueListenable: rangeDate,
                          builder: (_, v, c) {
                            return TableCalendar(
                              onRangeSelected: (start, end, focusedDay) {
                                rangeDate.value = rangeDate.value?.copyWith(
                                  start: start,
                                  end: end,
                                );

                                String startdate = DateFormat('yyyy-MM-dd')
                                    .format(DateTime.parse(start.toString()));

                                if (end != null) {
                                  String enddate = DateFormat('yyyy-MM-dd')
                                      .format(DateTime.parse(end.toString()));
                                  endDate = enddate;
                                }

                                startDate = startdate;
                              },
                              rowHeight: 40,
                              headerStyle: HeaderStyle(
                                formatButtonVisible: false,
                                headerPadding: EdgeInsets.zero,
                                decoration: BoxDecoration(
                                  color: context.primary,
                                ),
                                titleCentered: true,
                                titleTextStyle: context.titleMedium!.copyWith(
                                  color: context.onPrimary,
                                ),
                                leftChevronIcon: Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  color: context.onPrimary,
                                  size: 20,
                                ),
                                rightChevronIcon: Icon(
                                  Icons.arrow_forward_ios_sharp,
                                  color: context.onPrimary,
                                  size: 20,
                                ),
                              ),
                              daysOfWeekHeight: 40,
                              daysOfWeekStyle: DaysOfWeekStyle(
                                  weekdayStyle: context.titleMedium!.copyWith(
                                    color: context.outlineVariant,
                                    fontWeight: FontWeight.w900,
                                  ),
                                  weekendStyle: context.titleMedium!.copyWith(
                                    color: context.outlineVariant,
                                    fontWeight: FontWeight.w900,
                                  )),
                              calendarStyle: CalendarStyle(
                                tablePadding: EdgeInsets.symmetric(
                                    vertical: 20.h, horizontal: 15.w),
                                isTodayHighlighted: false,
                                defaultTextStyle: context.titleMedium!.copyWith(
                                  color: context.outlineVariant,
                                  fontWeight: FontWeight.w400,
                                ),
                                weekendTextStyle: context.titleMedium!.copyWith(
                                  color: context.outlineVariant,
                                  fontWeight: FontWeight.w400,
                                ),
                                rangeStartTextStyle:
                                    context.titleMedium!.copyWith(
                                  color: context.onPrimary,
                                  fontWeight: FontWeight.w400,
                                ),
                                rangeEndTextStyle:
                                    context.titleMedium!.copyWith(
                                  color: context.onPrimary,
                                  fontWeight: FontWeight.w400,
                                ),
                                rangeStartDecoration: BoxDecoration(
                                  color: context.secondary,
                                  shape: BoxShape.circle,
                                ),
                                rangeEndDecoration: BoxDecoration(
                                  color: context.secondary,
                                  shape: BoxShape.circle,
                                ),
                                cellPadding: EdgeInsets.symmetric(
                                    vertical: 7.h, horizontal: 8.w),
                                cellMargin: EdgeInsets.all(2.h),
                                withinRangeTextStyle:
                                    context.titleMedium!.copyWith(
                                  color: context.outlineVariant,
                                  fontWeight: FontWeight.w400,
                                ),
                                rangeHighlightColor: const Color(0XFFC2C0FF),
                                outsideTextStyle: context.titleMedium!.copyWith(
                                  color: context.outline,
                                  fontWeight: FontWeight.w400,
                                ),
                                outsideDaysVisible: true,
                              ),
                              focusedDay: DateTime.now(),
                              rangeSelectionMode: RangeSelectionMode.enforced,
                              rangeEndDay: rangeDate.value?.end,
                              rangeStartDay: rangeDate.value?.start,
                              firstDay: DateTime.utc(2010, 10, 16),
                              lastDay: DateTime.utc(2030, 3, 14),
                            );
                          }),
                      Padding(
                        padding: EdgeInsets.only(
                          right: 20.w,
                          left: 20.w,
                          bottom: 30.h,
                        ),
                        child: CustomTextButton(
                          onTap: () {
                            if (endDate == null) {
                              Utils.warningBar(
                                  context: context,
                                  message: 'Please Select End Data');
                            } else {
                              ref.read(chatsProvider.notifier).searchShedule(
                                  startDate, endDate, context, index);
                            }
                          },
                          text: AppStrings.apply,
                          bgColor: context.primary,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
