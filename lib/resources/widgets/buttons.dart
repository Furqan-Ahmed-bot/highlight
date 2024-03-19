import 'package:highlight/resources/basic_export.dart';

class CustomTextButton extends StatelessWidget {
  final String? text;
  final String iconStr;
  final Widget? icon;
  final double? iconH;
  final double? iconW;
  final double? radius;
  final VoidCallback? onTap;
  final Color? bgColor;
  final Color? bdColor;
  final double? bdWidth;
  final Size? minimumSize;
  final Size? maximumSize;
  final Size? fixedSize;
  final Widget? widget;
  final LinearGradient? bgGradient;
  final Color? shadowColor;
  const CustomTextButton({
    super.key,
    this.text,
    this.onTap,
    this.iconStr = "",
    this.icon,
    this.iconH,
    this.iconW,
    this.radius,
    this.bgColor,
    this.bdColor,
    this.bdWidth,
    this.minimumSize,
    this.maximumSize,
    this.fixedSize,
    this.widget,
    this.bgGradient,
    this.shadowColor,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius ?? 7.r),
          gradient: bgGradient,
          boxShadow: [
            BoxShadow(
              blurRadius: 20,
              offset: const Offset(0, 18),
              spreadRadius: -12,
              color: shadowColor ??
                  (bgColor == null
                      ? colors.surface.withOpacity(0.1)
                      : bgColor!.withOpacity(0.4)),
            ),
          ]),
      child: ElevatedButton(
        onPressed: onTap,
        style: ButtonStyle(
          elevation: const MaterialStatePropertyAll(0.0),
          fixedSize: MaterialStatePropertyAll(fixedSize ?? Size(382.w, 52.h)),
          // minimumSize:
          //     MaterialStatePropertyAll(minimumSize ?? Size(0.40.sw, 0.064.sh)),
          // maximumSize: MaterialStatePropertyAll(maximumSize),
          backgroundColor: MaterialStatePropertyAll(bgGradient != null
              ? Colors.transparent
              : bgColor ?? colors.primary),
          overlayColor: MaterialStateProperty.resolveWith<Color?>((states) {
            if (states.contains(MaterialState.pressed)) {
              return bgColor == colors.secondary
                  ? colors.onSecondary.withOpacity(0.2)
                  : colors.secondary.withOpacity(0.4);
            }
            return null;
          }),
          // padding: MaterialStatePropertyAll(EdgeInsets.symmetric(
          //   vertical: fixedSize != null && fixedSize!.height < 0.064.sh
          //       ? 0.016.sh
          //       : 0.021.sh,
          // )),
          shape: MaterialStatePropertyAll(
            RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(radius ?? 7.r),
                side: BorderSide(
                    width: bdWidth ?? 1, color: bdColor ?? Colors.transparent)),
          ),
        ),
        child: Row(
          mainAxisAlignment: iconStr == ''
              ? MainAxisAlignment.center
              : MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (iconStr != '') 92.w.horizontalSpace,
            if (iconStr != '')
              SizedBox(
                width: iconW ?? 0.051.sw,
                height: iconH ?? 0.023.sh,
                child: Center(
                  child: SvgPicture.asset(
                    iconStr,
                    width: iconW ?? 0.051.sw,
                    height: iconH ?? 0.023.sh,
                  ),
                ),
              ),
            if (iconStr != '') 15.w.horizontalSpace,
            if (icon != null) icon!,
            if (icon != null) 8.w.horizontalSpace,
            widget ??
                Text(
                  text ?? '',
                  style: iconStr != ''
                      ? textStyle.titleMedium?.copyWith(
                          color: colors.onPrimary,
                          fontWeight: FontWeight.w500,
                        )
                      : textStyle.titleLarge?.copyWith(
                          color: bgColor == colors.onPrimary
                              ? colors.primary
                              : colors.onPrimary),
                ),
          ],
        ),
      ),
    );
  }
}

class CustomDrawerButton extends StatelessWidget {
  final String title;
  final String? iconSvg;
  final String? icon;
  final VoidCallback? onTap;
  final EdgeInsets? padding;
  final Color? bgColor;
  final double? iconPadding;

  const CustomDrawerButton({
    super.key,
    required this.title,
    this.iconSvg,
    this.icon,
    this.onTap,
    this.padding,
    this.bgColor,
    this.iconPadding,
  });

  @override
  Widget build(BuildContext context) {
    final textStyles = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.only(
        right: 115.w,
        bottom: title == AppStrings.logout ? 0.h : 10.h,
      ),
      child: Container(
        decoration: title == AppStrings.logout
            ? BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: colors.primary.withOpacity(0.35),
                    blurRadius: 20,
                    offset: const Offset(0, 18),
                    spreadRadius: -12,
                  ),
                ],
              )
            : null,
        child: ElevatedButton(
          onPressed: onTap ?? () {},
          style: ElevatedButton.styleFrom(
            shadowColor: colors.primary.withOpacity(0.01),
            backgroundColor: bgColor ?? Colors.transparent,
            elevation: 0.0,
            padding: padding ??
                EdgeInsets.only(
                  left: title == AppStrings.logout ? 48.w : 40.w,
                ),
            foregroundColor: title == AppStrings.logout
                ? colors.onPrimary
                : colors.primary.withOpacity(0.2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(10.r),
                topRight: Radius.circular(10.r),
              ),
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(iconPadding ??  0),
                height: 24.h,
                width: 24.w,
                child: iconSvg != null
                    ? SvgPicture.asset(iconSvg!)
                    : icon != null
                        ? Image.asset(icon!)
                        : null,
              ),
              16.w.horizontalSpace,
              Text(
                title,
                style: textStyles.titleLarge?.copyWith(
                  color: title == AppStrings.logout
                      ? colors.onPrimary
                      : colors.primary,
                  fontWeight: title == AppStrings.logout
                      ? FontWeight.bold
                      : FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RadioElevatedButton extends StatelessWidget {
  dynamic selectedOption;
  String? valueName;
  List<dynamic> options;
  void Function(dynamic) onChanged;
  RadioElevatedButton({
    super.key,
    required this.options,
    this.valueName,
    required this.selectedOption,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(
        options.length,
        (i) => CustomTextButton(
          onTap: () => onChanged(options[i]),
          radius: 5.r,
          bdWidth: 2,
          bgColor:
              selectedOption == options[i] ? colors.secondary : colors.primary,
          bdColor: selectedOption != options[i]
              ? colors.outline
              : Colors.transparent,
          fixedSize: Size(187.w, 55.h),
          widget: Text(
            "${options[i]} ${valueName ?? ""}",
            style: textStyles.titleLarge?.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}

class CustomRadionButton extends ConsumerWidget {
  final bool value;
  const CustomRadionButton({super.key, required this.value});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Container(
      height: 20.h,
      width: 20.w,
      padding: EdgeInsets.all(4.h),
      decoration: BoxDecoration(
        border: Border.all(
          color: colors.primary,
        ),
        gradient: RadialGradient(
            center: Alignment.bottomCenter,
            radius: .9.r,
            colors: [
              colors.onPrimary,
              colors.onPrimary,
              colors.onPrimary,
              colors.outline.withOpacity(0.5),
            ]),
        shape: BoxShape.circle,
      ),
      child: !value
          ? null
          : CircleAvatar(
              backgroundColor: colors.primary,
              radius: 7.5,
            ),
    );
  }
}
