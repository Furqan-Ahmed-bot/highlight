import 'package:highlight/resources/basic_export.dart';
import 'package:flutter/services.dart';

class AuthTextField extends StatelessWidget {
  final String hint;
  final String? label;
  final String? icon;
  final String? suffixIcon;
  final double? iconH;
  final String? initialValue;
  final double? iconW;
  final TextInputType? type;
  final FocusNode? focus;
  final FocusNode? nextFocus;
  final bool readOnly;
  final TextEditingController? controller;
  final String? Function(String?)? validation;
  final VoidCallback? onTap;
  final double? radius;
  final int? minLine;
  final int? maxLine;
  final Color? hintColor;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;

  AuthTextField({
    super.key,
    required this.hint,
    this.type,
    this.label,
    this.focus,
    this.nextFocus,
    this.validation,
    this.icon,
    this.hintColor,
    this.iconH,
    this.iconW,
    this.readOnly = false,
    this.controller,
    this.onTap,
    this.initialValue,
    this.suffixIcon,
    this.radius,
    this.minLine,
    this.maxLine,
    this.textStyle,
    this.padding,
  });

  // final FocusNode _focus = FocusNode();

  ValueNotifier<bool> isObsecure = ValueNotifier(false);

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label ?? '',
            style: textStyles.labelMedium,
          ),
          0.006.sh.verticalSpace,
        ],
        Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(7.r),
              boxShadow: [
                BoxShadow(
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                  color: colors.surface.withOpacity(
                    0.10,
                  ),
                )
              ]),
          child: ValueListenableBuilder(
              valueListenable: isObsecure,
              builder: (_, _isObsecure, c) {
                return TextFormField(
                  style: textStyle ?? textStyles.titleMedium,
                  keyboardType: type,
                  controller: controller,
                  readOnly: readOnly,

                  onTap: onTap,
                  autofocus: false,
                  // initialValue: initialValue,
                  minLines: label.toString().contains(AppStrings.password)
                      ? 1
                      : minLine,
                  maxLines: label.toString().contains(AppStrings.password)
                      ? 1
                      : maxLine,
                  obscureText: _isObsecure,
                  // focusNode: _focus,
                  onTapOutside: (event) => FocusScope.of(context).unfocus(),
                  decoration: InputDecoration(
                    fillColor: colors.background,
                    filled: true,
                    hintText: hint,
                    hintStyle:
                        textStyle?.copyWith(color: colors.onBackground) ??
                            textStyles.bodySmall!.copyWith(
                              color: hintColor ?? colors.onBackground,
                            ),
                    prefixIcon: icon == null
                        ? null
                        : Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 0.046.sw,
                            ),
                            // padding: const EdgeInsets.all(8.0),
                            child: icon.toString().contains('svg')
                                ? SvgPicture.asset(
                                    icon ?? '',
                                  )
                                : SizedBox(
                                    height: iconH,
                                    width: iconW,
                                    child: Image.asset(
                                      icon ?? '',
                                      fit: BoxFit.fitWidth,
                                    ),
                                  ),
                          ),
                    suffixIcon: label.toString().contains(AppStrings.password)
                        ? (IconButton(
                            onPressed: () {
                              isObsecure.value = !isObsecure.value;
                            },
                            icon: Icon(
                              _isObsecure
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: colors.secondaryContainer,
                            ),
                          ))
                        : (suffixIcon != null
                            ? Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 0.051.sw,
                                ),
                                // padding: const EdgeInsets.all(8.0),
                                child: SvgPicture.asset(
                                  suffixIcon ?? '',
                                ),
                              )
                            : null),
                    contentPadding: padding ??
                        EdgeInsets.symmetric(
                            horizontal: 0.051.sw, vertical: 0.018.sh),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(radius ?? 7.r),
                      borderSide: BorderSide(
                        color: colors.onInverseSurface.withOpacity(0.10),
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(radius ?? 7.r),
                      borderSide: BorderSide(
                        color: colors.onInverseSurface.withOpacity(0.10),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(radius ?? 7.r),
                      borderSide: BorderSide(
                        color: colors.onInverseSurface.withOpacity(0.10),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(radius ?? 7.r),
                      borderSide: BorderSide(
                        color: colors.onInverseSurface.withOpacity(0.10),
                      ),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(radius ?? 7.r),
                      borderSide: BorderSide(
                        color: colors.onInverseSurface.withOpacity(0.10),
                      ),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(radius ?? 7.r),
                      borderSide: BorderSide(
                        color: colors.onInverseSurface.withOpacity(0.10),
                      ),
                    ),
                  ),
                );
              }),
        ),
      ],
    );
  }
}

class AuthPhoneField extends StatelessWidget {
  final String? hint;
  final String? icon;
  final double? iconH;
  final double? iconW;
  final TextInputType? type;
  final FocusNode? focus;
  final bool isVerified;
  final bool readOnly;
  final FocusNode? nextFocus;
  final TextEditingController? controller;
  final String? Function(String?)? validation;
  const AuthPhoneField({
    super.key,
    this.hint,
    this.type,
    this.focus,
    this.nextFocus,
    this.validation,
    this.icon,
    this.iconH,
    this.iconW,
    this.controller,
    this.isVerified = false,
    this.readOnly = false,
  });

  // final FocusNode focus = FocusNode()

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return readOnly
        ? IgnorePointer(
            child: phoneField(context),
          )
        : phoneField(context);
  }

  Widget phoneField(context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;
    return IntlPhoneField(
      // controller: controller.phoneController,focusNode: focusNode,
      style: textStyles.titleMedium,
      controller: controller,

      showCountryFlag: false,
      dropdownIconPosition: IconPosition.trailing,
      showDropdownIcon: false,
      cursorColor: Colors.white,
      dropdownTextStyle: TextStyle(color: Colors.white),
      languageCode: "en",
      onChanged: (phone) {
        G.Log(phone.completeNumber);
      },
      onCountryChanged: (country) {
        G.Log('Country changed to: ${country.name}');
      },
      keyboardType: TextInputType.phone,

      flagsButtonPadding:
          EdgeInsets.symmetric(horizontal: 0.041.sw, vertical: 0.018.sh),
      dropdownIcon: const Icon(Icons.keyboard_arrow_down_rounded),
      readOnly: readOnly,
      decoration: InputDecoration(
        fillColor: colors.background,
        counterText: '',
        filled: true,
        hintText: hint,
        hintStyle: textStyles.titleMedium!.copyWith(
            fontWeight: FontWeight.w300,
            color: colors.onSecondary.withOpacity(0.8)),
        contentPadding: EdgeInsets.symmetric(vertical: 0.018.sh),

        suffixIcon: isVerified
            ? SizedBox(
                // color: Colors.red,
                width: 0.22.sw,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CircleAvatar(
                      maxRadius: 6,
                      minRadius: 5,
                      backgroundColor: colors.onSurfaceVariant,
                      child: Icon(
                        Icons.check,
                        color: colors.onSecondary,
                        size: 10.sp,
                      ),
                    ),
                    3.w.horizontalSpace,
                    Text(
                      AppStrings.verified,
                      style: textStyles.bodySmall
                          ?.copyWith(color: colors.onPrimary),
                    ),
                    0.051.sw.horizontalSpace,
                  ],
                ),
              )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.r),
          borderSide: BorderSide(
            color: colors.onInverseSurface.withOpacity(0.10),
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.r),
          borderSide: BorderSide(
            color: colors.onInverseSurface.withOpacity(0.10),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.r),
          borderSide: BorderSide(
            color: colors.onInverseSurface.withOpacity(0.10),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.r),
          borderSide: BorderSide(
            color: colors.onInverseSurface.withOpacity(0.10),
          ),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.r),
          borderSide: BorderSide(
            color: colors.onInverseSurface.withOpacity(0.10),
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.r),
          borderSide: BorderSide(
            color: colors.onInverseSurface.withOpacity(0.10),
          ),
        ),

        // hintMaxLines: 0,
      ),
    );
  }
}

class AuthDropdown extends StatelessWidget {
  final String? selectedOption;
  final String? hint;
  final String? label;
  final List<String> options;
  final void Function(String?)? onChanged;

  const AuthDropdown({
    super.key,
    this.hint,
    this.label,
    this.selectedOption,
    required this.options,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label ?? '',
            style: textStyles.labelMedium,
          ),
          0.006.sh.verticalSpace,
        ],
        Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(7.r),
              boxShadow: [
                BoxShadow(
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                  color: colors.surface.withOpacity(
                    0.10,
                  ),
                )
              ]),
          child: DropdownButtonFormField(
            value: selectedOption,
            isExpanded: true,
            hint: Text(
              hint ?? '',
              style: textStyles.bodySmall!.copyWith(
                color: colors.onBackground,
              ),
            ),
            items: options.map((String option) {
              return DropdownMenuItem(
                value: option,
                child: Text(option),
              );
            }).toList(),
            onChanged: onChanged,
            icon: SvgPicture.asset(AppAssets.svg.arrowDropDown),
            decoration: InputDecoration(
              fillColor: colors.onPrimary,
              filled: true,
              contentPadding: EdgeInsets.symmetric(
                  horizontal: 0.051.sw, vertical: 0.018.sh),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(7.r),
                borderSide: BorderSide(
                  color: colors.onInverseSurface.withOpacity(0.10),
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(7.r),
                borderSide: BorderSide(
                  color: colors.onInverseSurface.withOpacity(0.10),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(7.r),
                borderSide: BorderSide(
                  color: colors.onInverseSurface.withOpacity(0.10),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(7.r),
                borderSide: BorderSide(
                  color: colors.onInverseSurface.withOpacity(0.10),
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(7.r),
                borderSide: BorderSide(
                  color: colors.onInverseSurface.withOpacity(0.10),
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(7.r),
                borderSide: BorderSide(
                  color: colors.onInverseSurface.withOpacity(0.10),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class CardTextField extends StatelessWidget {
  final String hint;
  final String? label;
  final String? icon;
  final String? suffixIcon;
  final double? iconH;
  final String? initialValue;
  final double? iconW;
  final TextInputType? type;
  final FocusNode? focus;
  final FocusNode? nextFocus;
  final bool readOnly;
  final TextEditingController? controller;
  final String? Function(String?)? validation;
  final VoidCallback? onTap;
  final double? radius;
  final int? maxLength;
  final Widget? suffix;

  const CardTextField({
    super.key,
    required this.hint,
    this.type,
    this.label,
    this.focus,
    this.nextFocus,
    this.validation,
    this.icon,
    this.iconH,
    this.iconW,
    this.readOnly = false,
    this.controller,
    this.onTap,
    this.initialValue,
    this.suffixIcon,
    this.suffix,
    this.radius,
    this.maxLength,
  });

  // final FocusNode focus = FocusNode()

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label ?? '',
            style: textStyles.labelMedium,
          ),
          0.006.sh.verticalSpace,
        ],
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(7.r),
            boxShadow: [
              BoxShadow(
                blurRadius: 20,
                offset: const Offset(0, 4),
                color: colors.surface.withOpacity(
                  0.10,
                ),
              )
            ],
          ),
          child: TextFormField(
            validator: validation,
            style: textStyles.titleMedium,
            controller: controller,
            readOnly: readOnly,
            onTap: onTap,
            maxLength: maxLength,
            keyboardType: type,
            buildCounter: (context,
                    {required currentLength, required isFocused, maxLength}) =>
                const SizedBox.shrink(),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              fillColor: colors.background,
              filled: true,
              hintText: hint,
              hintStyle: textStyles.bodySmall!.copyWith(
                color: colors.onBackground,
              ),
              prefixIcon: icon == null
                  ? null
                  : Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 0.051.sw,
                      ),
                      // padding: const EdgeInsets.all(8.0),
                      child: SvgPicture.asset(
                        icon ?? '',
                      ),
                    ),
              suffixIcon: suffixIcon != null
                  ? Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 0.051.sw,
                      ),
                      // padding: const EdgeInsets.all(8.0),
                      child: SvgPicture.asset(
                        suffixIcon ?? '',
                      ),
                    )
                  : null,
              contentPadding: EdgeInsets.symmetric(
                  horizontal: 0.051.sw, vertical: 0.018.sh),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? 7.r),
                borderSide: BorderSide(
                  color: colors.onInverseSurface.withOpacity(0.10),
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? 7.r),
                borderSide: BorderSide(
                  color: colors.onInverseSurface.withOpacity(0.10),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? 7.r),
                borderSide: BorderSide(
                  color: colors.onInverseSurface.withOpacity(0.10),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? 7.r),
                borderSide: BorderSide(
                  color: colors.onInverseSurface.withOpacity(0.10),
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? 7.r),
                borderSide: BorderSide(
                  color: colors.onInverseSurface.withOpacity(0.10),
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? 7.r),
                borderSide: BorderSide(
                  color: colors.onInverseSurface.withOpacity(0.10),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class SearchFilterField extends StatelessWidget {
  final String hint;
  final TextInputType? type;
  final bool readOnly;
  final TextEditingController? controller;
  final VoidCallback? onTap;
  final Widget? suffix;

  SearchFilterField({
    super.key,
    required this.hint,
    this.type,
    this.readOnly = false,
    this.controller,
    this.onTap,
    this.suffix,
  });

  final FocusNode focus = FocusNode();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Container(
      decoration:
          BoxDecoration(borderRadius: BorderRadius.circular(7.r), boxShadow: [
        BoxShadow(
          blurRadius: 18,
          offset: const Offset(0, 12),
          color: colors.shadow.withOpacity(
            0.16,
          ),
        )
      ]),
      child: TextFormField(
        style: textStyles.titleMedium,
        controller: controller,
        readOnly: readOnly,
        onTap: onTap,
        keyboardType: type,
        onTapOutside: (event) => focus.unfocus(),
        focusNode: focus,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: textStyles.bodySmall!.copyWith(
            color: colors.onBackground,
          ),
          suffixIcon: Padding(
            padding: EdgeInsets.only(
              top: 10.h,
              bottom: 10.h,
              left: 20.w,
              right: 10.w,
            ),
            child: suffix,
          ),
          prefixIcon: Padding(
            padding: EdgeInsets.only(
              top: 10.h,
              bottom: 10.h,
              left: 20.w,
              right: 10.w,
            ),
            child: SvgPicture.asset(
              AppAssets.svg.searchGrey,
            ),
          ),
          fillColor: colors.onPrimary,
          filled: true,
          contentPadding:
              EdgeInsets.symmetric(horizontal: 0.051.sw, vertical: 0.011.sh),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: BorderSide(
              color: colors.onInverseSurface.withOpacity(0.10),
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: BorderSide(
              color: colors.onInverseSurface.withOpacity(0.10),
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: BorderSide(
              color: colors.onInverseSurface.withOpacity(0.10),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: BorderSide(
              color: colors.onInverseSurface.withOpacity(0.10),
            ),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: BorderSide(
              color: colors.onInverseSurface.withOpacity(0.10),
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: BorderSide(
              color: colors.onInverseSurface.withOpacity(0.10),
            ),
          ),
        ),
      ),
    );
  }
}

class ChatTextField extends StatelessWidget {
  const ChatTextField({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(7.r),
        boxShadow: [
          BoxShadow(
            color: colors.shadow.withOpacity(
              0.16,
            ),
            offset: const Offset(
              0,
              12,
            ),
            blurRadius: 18,
          ),
        ],
      ),
      child: TextFormField(
        style: textStyles.titleMedium,
        // controller: controller,

        decoration: InputDecoration(
          fillColor: const Color(0xffFDFDFD),
          filled: true,
          hintText: AppStrings.typeMessage,
          hintStyle: textStyles.labelSmall!.copyWith(
            color: const Color(0xff667080),
            fontWeight: FontWeight.w300,
            fontStyle: FontStyle.italic,
          ),
          suffixIcon: SizedBox(
            width: 86.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SvgPicture.asset(
                  AppAssets.svg.attachment,
                ),
                Container(
                  margin: EdgeInsets.only(
                    top: 5.h,
                    bottom: 5.h,
                    right: 5.w,
                  ),
                  padding: const EdgeInsets.all(8),
                  height: 46.h,
                  width: 46.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.r),
                    color: colors.secondary,
                    border: Border.all(
                      color: colors.secondary.withOpacity(0.5),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: colors.secondary.withOpacity(
                          0.2,
                        ),
                        offset: const Offset(
                          0,
                          6,
                        ),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  child: SvgPicture.asset(
                    AppAssets.svg.sendMessage,
                  ),
                ),
              ],
            ),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 20.w,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: BorderSide(
              color: colors.primary.withOpacity(0.3),
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: BorderSide(
              color: colors.primary.withOpacity(0.3),
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: BorderSide(
              color: colors.primary.withOpacity(0.3),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: BorderSide(
              color: colors.primary.withOpacity(0.3),
            ),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: BorderSide(
              color: colors.primary.withOpacity(0.3),
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: BorderSide(
              color: colors.primary.withOpacity(0.3),
            ),
          ),
        ),
      ),
    );
  }
}
