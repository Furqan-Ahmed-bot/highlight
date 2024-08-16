// ignore_for_file: deprecated_member_use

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
  final EdgeInsetsGeometry? padding;
  final bool? loader;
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
    this.padding,
    this.loader
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme;

    return Container(
      width: fixedSize?.width,
      height: fixedSize?.height,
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
                      ? context.surface.withOpacity(0.1)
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
              : bgColor ?? context.primary),
          overlayColor: MaterialStateProperty.resolveWith<Color?>((states) {
            if (states.contains(MaterialState.pressed)) {
              return bgColor == context.onPrimary
                  ? context.primary.withOpacity(0.2)
                  : context.onPrimary.withOpacity(0.2);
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
          padding: MaterialStatePropertyAll(
            padding,
          ),
        ),
        child: Row(
          mainAxisAlignment: iconStr == ''
              ? MainAxisAlignment.center
              : MainAxisAlignment.start,
          // mainAxisSize: MainAxisSize.,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (iconStr != '') 0.213.sw.horizontalSpace,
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


            loader == true?
             widget ?? 
             
              G.loadingWidget(context):
            widget ??

        
                Text(
                  text ?? '',
                  style: iconStr != ''
                      ? textStyle.titleMedium?.copyWith(
                          color: context.onPrimary,
                          fontWeight: FontWeight.w500,
                        )
                      : textStyle.titleLarge?.copyWith(
                          color: bgColor == context.onPrimary
                              ? context.primary
                              : context.onPrimary),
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
    return Container(
      height: title != AppStrings.logout ? 24.h : null,
      margin: EdgeInsets.only(
        right: 115.w,
        bottom: title == AppStrings.logout ? 0.h : 24.h,
      ),
      decoration: title == AppStrings.logout
          ? BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: context.primary.withOpacity(0.35),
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
          shadowColor: context.primary.withOpacity(0.01),
          backgroundColor: bgColor ?? Colors.transparent,
          elevation: 0.0,
          padding: padding ??
              EdgeInsets.only(
                left: title == AppStrings.logout ? 48.w : 40.w,
                bottom: 0.h,
                top: 0.h,
              ),
          foregroundColor: title == AppStrings.logout
              ? context.onPrimary
              : context.primary.withOpacity(0.2),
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
              padding: EdgeInsets.all(iconPadding ?? 0),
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
              style: context.titleLarge?.copyWith(
                color: title == AppStrings.logout
                    ? context.onPrimary
                    : context.primary,
                fontWeight: title == AppStrings.logout
                    ? FontWeight.bold
                    : FontWeight.w400,
              ),
            ),
          ],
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
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(
        options.length,
        (i) => CustomTextButton(
          onTap: () => onChanged(options[i]),
          radius: 5.r,
          bdWidth: 2,
          bgColor: selectedOption == options[i]
              ? context.secondary
              : context.primary,
          bdColor: selectedOption != options[i]
              ? context.outline
              : Colors.transparent,
          fixedSize: Size(187.w, 55.h),
          widget: Text(
            "${options[i]} ${valueName ?? ""}",
            style: context.titleLarge?.copyWith(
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
    return Container(
      height: 20.h,
      width: 20.w,
      padding: EdgeInsets.all(4.h),
      decoration: BoxDecoration(
        border: Border.all(
          color: context.primary,
        ),
        gradient: RadialGradient(
            center: Alignment.bottomCenter,
            radius: .9.r,
            colors: [
              context.onPrimary,
              context.onPrimary,
              context.onPrimary,
              context.outline.withOpacity(0.5),
            ]),
        shape: BoxShape.circle,
      ),
      child: !value
          ? null
          : CircleAvatar(
              backgroundColor: context.primary,
              radius: 7.5,
            ),
    );
  }
}
