// ignore_for_file: no_leading_underscores_for_local_identifiers, must_be_immutable, unused_local_variable

import 'package:highlight/features/widgets/select_time.dart';
import 'package:highlight/resources/basic_export.dart';

import '../../../athlete/chat/provider/chat_provider.dart';

// class BusinessSetScheduleView extends ConsumerWidget {
//   final chatid;
//   BusinessSetScheduleView({super.key , this.chatid});

//   ValueNotifier<String?> selectedJob = ValueNotifier(null);
//   ValueNotifier<DateTime?> selectedDate = ValueNotifier(null);
//   ValueNotifier<String?> selectedHour = ValueNotifier(null);
//   ValueNotifier<String?> selectedMinute = ValueNotifier(null);
//   ValueNotifier<String?> selectedAmPm = ValueNotifier(null);
//   String utcDateTimeString = '';
//   DateTime combineDateAndTimeToUTC(
//       DateTime date, dynamic hour, dynamic minute, dynamic amPm) {
//     // Convert 12-hour format to 24-hour format
//     if (amPm == "PM" && hour != 12) {
//       hour += 12;
//     } else if (amPm == "AM" && hour == 12) {
//       hour = 0;
//     }

//     // Combine the date and time
//     DateTime combinedDateTime = DateTime(
//       date.year, 
//       date.month,
//       date.day,
//       hour,
//       minute,
//     );

//     // Convert to UTC
//     return combinedDateTime.toUtc();
//   }

//   // void onSubmit() {
//   //   if (selectedDate.value != null) {
//   //     DateTime utcDateTime = combineDateAndTimeToUTC(
//   //       selectedDate.value!,
//   //       int.parse(selectedHour.value.toString()),
//   //       int.parse(selectedMinute.value.toString()),
//   //       selectedAmPm.value.toString(),
//   //     );

//   //     // Convert to ISO 8601 string
//   //     utcDateTimeString = utcDateTime.toIso8601String();

//   //     // Log or send the utcDateTimeString to the backend
//   //     G.Log('UTC DateTime String: $utcDateTimeString');

//   //     // Here you would send utcDateTimeString to your backend API
//   //     // e.g., yourApiService.sendSchedule(utcDateTimeString);
//   //   } else {
//   //     G.Log('Date is not selected');
//   //   }
//   // }

//   final jobNameController = TextEditingController();
//   final zoomLinkController = TextEditingController();

//   final TextEditingController dateController = TextEditingController();

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     print(chatid);
    
//     return Scaffold(
//       appBar: CustomAppBar.primary(
//         context,
//         title: AppStrings.setSchedule,
//       ),
//       body: ListView(
//         padding: [30.h, 24.w].symetricPad(),
//         children: [
//           AuthTextField(
//             label: 'Job Name',
//             hint: 'Enter job name',
//             controller: jobNameController,
//           ),
//           16.h.verticalSpace,
//           AuthTextField(
//             hint: AppStrings.selectDate,
//             label: AppStrings.date,
//             controller: dateController,
//             suffixIcon: AppAssets.svg.calendarBlue,
//             readOnly: true,
//             initialValue: HelperFuctions.getFormattedDate(
//                 selectedDate.value ?? DateTime.now()),
//             onTap: () async {
//               await HelperFuctions.selectDate(context ,initialDate: DateTime.now() ).then((value) {
//                 if (value != null) {
//                   selectedDate.value = value;
//                   dateController.text = HelperFuctions.getFormattedDate(value);
//                   G.Log('select Dob  ${selectedDate.value}');
//                 }
//               });
//             },
//           ),
//           16.h.verticalSpace,
//           ValueListenableBuilder(
//             valueListenable: selectedAmPm,
//             builder: (_, _amPm, c) {
//               return CustomTimeSelectorView(
//                 hour: selectedHour.value,
//                 minute: selectedMinute.value,
//                 amPm: _amPm,
//                 onHourChanged: (newHour) => selectedHour.value = newHour,
//                 onMinChanged: (newMinute) => selectedMinute.value = newMinute,
//                 onAmChanged: (amPm) => selectedAmPm.value = amPm,
//               );
//             },
//           ),
//           16.h.verticalSpace,
//           AuthTextField(
//             label: AppStrings.zoomMeetingLink,
//             hint: AppStrings.enterMeetingLink,
//             controller: zoomLinkController,
//           )
//         ],
//       ),
//       bottomNavigationBar: Padding(
//         padding: EdgeInsets.only(
//           left: 0.055.sw,
//           right: 0.055.sw,
//           bottom: 0.035.sh,
//           top: 0.016.sh,
//         ),
//         child: CustomTextButton(
//           onTap: () {
//             // onSubmit();
//             if (jobNameController.text.isEmpty) {
//             } else if (utcDateTimeString.isEmpty) {
//             } else if (zoomLinkController.text.isEmpty) {
//               Utils.warningBar(context: context, message: 'Enter zoom link');
//             } else if (!zoomLinkController.text.contains('zoom')) {
//               Utils.warningBar(
//                   context: context,
//                   message: 'Please paste valid zoom meeting link');
//             } else {
//               var data = {
//                 'agenda': jobNameController.text,
//                 'chatId': chatid,
//                 'meetingDateTime': utcDateTimeString,
//                 'zoomMeetingLink': zoomLinkController.text
//               };

//               ref.read(chatsProvider.notifier).createShedule(data, context);

//               print('data ${data}');
//             }

//             // Navigator.pop(context);
//           },
//           bgColor: context.primary,
//           text: AppStrings.done,
//         ),
//       ),
//     );
//   }
// }


class BusinessSetScheduleView extends ConsumerStatefulWidget {
   final chatid;
  const BusinessSetScheduleView({super.key , this.chatid});

  @override
  ConsumerState<BusinessSetScheduleView> createState() => _BusinessSetScheduleViewState();
}

class _BusinessSetScheduleViewState extends ConsumerState<BusinessSetScheduleView> {

   ValueNotifier<String?> selectedJob = ValueNotifier(null);
  ValueNotifier<DateTime?> selectedDate = ValueNotifier(null);
  ValueNotifier<String?> selectedHour = ValueNotifier(null);
  ValueNotifier<String?> selectedMinute = ValueNotifier(null);
  ValueNotifier<String?> selectedAmPm = ValueNotifier(null);
  String utcDateTimeString = '';
  DateTime combineDateAndTimeToUTC(
      DateTime date, dynamic hour, dynamic minute, dynamic amPm) {
    // Convert 12-hour format to 24-hour format
    if (amPm == "PM" && hour != 12) {
      hour += 12;
    } else if (amPm == "AM" && hour == 12) {
      hour = 0;
    }

    // Combine the date and time
    DateTime combinedDateTime = DateTime(
      date.year, 
      date.month,
      date.day,
      hour,
      minute,
    );

    // Convert to UTC
    return combinedDateTime.toUtc();
  }


  void onSubmit() {
    if (selectedDate.value != null) {
      DateTime utcDateTime = combineDateAndTimeToUTC(
        selectedDate.value!,
        int.parse(selectedHour.value.toString()),
        int.parse(selectedMinute.value.toString()),
        selectedAmPm.value.toString(),
      );

      // Convert to ISO 8601 string
      utcDateTimeString = utcDateTime.toIso8601String();

      // Log or send the utcDateTimeString to the backend
      G.Log('UTC DateTime String: $utcDateTimeString');

      // Here you would send utcDateTimeString to your backend API
      // e.g., yourApiService.sendSchedule(utcDateTimeString);
    } else {
      G.Log('Date is not selected');
    }
  }

  final jobNameController = TextEditingController();
  final zoomLinkController = TextEditingController();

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
          AuthTextField(
            label: 'Job Name',
            hint: 'Enter job name',
            controller: jobNameController,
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
              await HelperFuctions.selectDate(restrictPastDates: true, context ,initialDate: DateTime.now() ).then((value) {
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
            controller: zoomLinkController,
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
             onSubmit();
            if (jobNameController.text.isEmpty) {
            } else if (utcDateTimeString.isEmpty) {
            } else if (zoomLinkController.text.isEmpty) {
              Utils.warningBar(context: context, message: 'Enter zoom link');
            } else if (!zoomLinkController.text.contains('zoom')) {
              Utils.warningBar(
                  context: context,
                  message: 'Please paste valid zoom meeting link');
            } else {
              var data = {
                'agenda': jobNameController.text,
                'chatId': widget.chatid,
                'meetingDateTime': utcDateTimeString,
                'zoomMeetingLink': zoomLinkController.text
              };

              ref.read(chatsProvider.notifier).createShedule(data, context);

              print('data ${data}');
            }

            // Navigator.pop(context);
          },
          bgColor: context.primary,
          text: AppStrings.done,
        ),
      ),
    );
  }
}

