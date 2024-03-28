import 'package:highlight/resources/basic_export.dart';

class CustomTimeSelectorView extends ConsumerWidget {
  final String? hour;
  final String? title;
  final String? minute;
  final String? amPm;
  final void Function(String?)? onHourChanged;
  final void Function(String?)? onMinChanged;
  final void Function(String?)? onAmChanged;
  CustomTimeSelectorView({
    super.key,
    required this.hour,
    this.title,
    required this.minute,
    required this.amPm,
    required this.onHourChanged,
    required this.onMinChanged,
    required this.onAmChanged,
  });

  final List<String> hours = [
    "00",
    "01",
    "02",
    "03",
    "04",
    "05",
    "06",
    "07",
    "08",
    "09",
    "10",
    "11",
    "12",
  ];

  final List<String> minutes =
      List.generate(60, (i) => i.toString().length == 1 ? "0$i" : i.toString());

  final List<String> amPmList = ['AM', 'PM'];
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title ?? AppStrings.selectTime,
          style: context.labelMedium,
        ),
        0.006.sh.verticalSpace,
        SizedBox(
          // height: 60.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: 120.w,
                child: AuthDropdown(
                  options: hours,
                  hint: '00',
                  selectedOption: hour,
                  onChanged: onHourChanged,
                ),
              ),
              SizedBox(
                width: 120.w,
                child: AuthDropdown(
                  options: minutes,
                  hint: '00',
                  selectedOption: minute,
                  onChanged: onMinChanged,
                ),
              ),
              ...List.generate(
                amPmList.length,
                (index) => InkWell(
                  onTap: () => onAmChanged!(amPmList[index]),
                  child: Container(
                    height: 55.h,
                    width: 58.w,
                    decoration: G.tileDecoration1(
                      context,
                      bgColor: amPm == amPmList[index]
                          ? context.secondary
                          : context.onSecondary,
                    ),
                    child: Center(
                      child: Text(
                        amPmList[index],
                        style: context.bodySmall.copyWith(
                          color: amPm == amPmList[index]
                              ? context.onSecondary
                              : context.outlineVariant,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}
