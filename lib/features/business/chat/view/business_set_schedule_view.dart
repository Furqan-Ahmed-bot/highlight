import 'package:highlight/features/widgets/select_time.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessSetScheduleView extends StatelessWidget {
  BusinessSetScheduleView({super.key});

  ValueNotifier<String?> selectedJob = ValueNotifier(null);
  ValueNotifier<DateTime?> selectedDate = ValueNotifier(null);
  ValueNotifier<String?> selectedHour = ValueNotifier(null);
  ValueNotifier<String?> selectedMinute = ValueNotifier(null);
  ValueNotifier<String?> selectedAmPm = ValueNotifier(null);
  final TextEditingController dateController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.setSchedule,
      ),
      body: ListView(
        padding: [30.h, 24.w].symetricPad(),
        children: [
          ValueListenableBuilder(
            valueListenable: selectedJob,
            builder: (_, val, c) => AuthDropdown(
              label: AppStrings.job,
              hint: AppStrings.selectJob,
              options: List.generate(3, (i) => 'Job ${i + 1}'),
              selectedOption: val,
              onChanged: (p0) => selectedJob.value = p0,
            ),
          ),
          16.h.verticalSpace,
          AuthTextField(
            hint: AppStrings.selectDate,
            label: AppStrings.date,
            controller: dateController,
            suffixIcon: AppAssets.svg.calendarBlue,
            readOnly: true,
            initialValue: HelperFuctions.getFormattedDate(
                selectedDate.value ?? DateTime.now()),
            onTap: () async {
              await HelperFuctions.selectDate(context).then((value) {
                if (value != null) {
                  selectedDate.value = value;
                  dateController.text = HelperFuctions.getFormattedDate(value);
                  G.Log('select Dob  ${selectedDate.value}');
                }
              });
            },
          ),
          16.h.verticalSpace,
          ValueListenableBuilder(
            valueListenable: selectedAmPm,
            builder: (_, _amPm, c) {
              return CustomTimeSelectorView(
                hour: selectedHour.value,
                minute: selectedMinute.value,
                amPm: _amPm,
                onHourChanged: (newHour) => selectedHour.value = newHour,
                onMinChanged: (newMinute) => selectedMinute.value = newMinute,
                onAmChanged: (amPm) => selectedAmPm.value = amPm,
              );
            },
          ),
          16.h.verticalSpace,
          AuthTextField(
            label: AppStrings.zoomMeetingLink,
            hint: AppStrings.enterMeetingLink,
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
          onTap: () {
            Navigator.pop(context);
          },
          bgColor: context.primary,
          text: AppStrings.done,
        ),
      ),
    );
  }
}
