import 'package:highlight/features/athlete/athlete_schedules/provider/athlete_schedules_provider.dart';
import 'package:highlight/model/date_range_model.dart';
import 'package:highlight/resources/basic_export.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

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
    super.initState();

    schelduleJobsProvider = FutureProvider<List<JobModel>>(
      (ref) => ref.read(athleteScheduleServiceProvider).getScheduleJobs(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheduleJobs = ref.watch(schelduleJobsProvider!);

    return scheduleJobs.when(
      data: (jobs) => buildScheduleJobsUi(context, jobs),
      error: (error, stackTrace) => G.errorWidget(context),
      loading: () => G.loadingWidget(context),
    );
  }

  Widget buildScheduleJobsUi(context, jobs) {
    return Column(
      children: [
        28.h.verticalSpace,
        Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 0.055.sw),
          child: SearchFilterField(
            hint: AppStrings.searchHint,
            suffix: SizedBox(
                height: 24.h,
                width: 24.w,
                child: InkWell(
                    onTap: () => rangeDatePickerDialog(context),
                    child: SvgPicture.asset(AppAssets.svg.calendarBlue))),
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 0.055.sw),
            itemBuilder: (_, i) =>
                CustomCard.scheduleJob(context, job: jobs[i]),
            separatorBuilder: (_, i) => 12.h.verticalSpace,
            itemCount: jobs.length,
          ),
        ),
      ],
    );
  }

  dynamic rangeDatePickerDialog(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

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
              color: colors.tertiary,
              child: Center(
                child: Container(
                  width: 382.w,
                  // height: 555.h,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.r),
                      color: colors.onPrimary,
                      boxShadow: [
                        BoxShadow(
                          color: colors.onPrimary.withOpacity(0.2),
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
                            style: textStyles.labelLarge?.copyWith(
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
                                    color: colors.onPrimary,
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(15.r),
                                      bottomLeft: Radius.circular(25.r),
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: colors.tertiary.withOpacity(0.1),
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
                              },
                              rowHeight: 40,
                              headerStyle: HeaderStyle(
                                formatButtonVisible: false,
                                headerPadding: EdgeInsets.zero,
                                decoration: BoxDecoration(
                                  color: colors.primary,
                                ),
                                titleCentered: true,
                                titleTextStyle:
                                    textStyles.titleMedium!.copyWith(
                                  color: colors.onPrimary,
                                ),
                                leftChevronIcon: Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  color: colors.onPrimary,
                                  size: 20,
                                ),
                                rightChevronIcon: Icon(
                                  Icons.arrow_forward_ios_sharp,
                                  color: colors.onPrimary,
                                  size: 20,
                                ),
                              ),
                              daysOfWeekHeight: 40,
                              daysOfWeekStyle: DaysOfWeekStyle(
                                  weekdayStyle:
                                      textStyles.titleMedium!.copyWith(
                                    color: colors.outlineVariant,
                                    fontWeight: FontWeight.w900,
                                  ),
                                  weekendStyle:
                                      textStyles.titleMedium!.copyWith(
                                    color: colors.outlineVariant,
                                    fontWeight: FontWeight.w900,
                                  )),
                              calendarStyle: CalendarStyle(
                                tablePadding: EdgeInsets.symmetric(
                                    vertical: 20.h, horizontal: 15.w),
                                isTodayHighlighted: false,
                                defaultTextStyle:
                                    textStyles.titleMedium!.copyWith(
                                  color: colors.outlineVariant,
                                  fontWeight: FontWeight.w400,
                                ),
                                weekendTextStyle:
                                    textStyles.titleMedium!.copyWith(
                                  color: colors.outlineVariant,
                                  fontWeight: FontWeight.w400,
                                ),
                                rangeStartTextStyle:
                                    textStyles.titleMedium!.copyWith(
                                  color: colors.onPrimary,
                                  fontWeight: FontWeight.w400,
                                ),
                                rangeEndTextStyle:
                                    textStyles.titleMedium!.copyWith(
                                  color: colors.onPrimary,
                                  fontWeight: FontWeight.w400,
                                ),
                                rangeStartDecoration: BoxDecoration(
                                  color: colors.secondary,
                                  shape: BoxShape.circle,
                                ),
                                rangeEndDecoration: BoxDecoration(
                                  color: colors.secondary,
                                  shape: BoxShape.circle,
                                ),
                                cellPadding: EdgeInsets.symmetric(
                                    vertical: 7.h, horizontal: 8.w),
                                cellMargin: EdgeInsets.all(2.h),
                                withinRangeTextStyle:
                                    textStyles.titleMedium!.copyWith(
                                  color: colors.outlineVariant,
                                  fontWeight: FontWeight.w400,
                                ),
                                rangeHighlightColor: const Color(0XFFC2C0FF),
                                outsideTextStyle:
                                    textStyles.titleMedium!.copyWith(
                                  color: colors.outline,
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
                          onTap: () => Navigator.pop(context),
                          text: AppStrings.apply,
                          bgColor: colors.primary,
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
