// ignore_for_file: must_be_immutable, unused_local_variable, prefer_const_constructors

import 'package:highlight/features/athlete/chat/provider/chat_provider.dart';
import 'package:highlight/features/widgets/input_formatters.dart';
import 'package:highlight/resources/basic_export.dart';
import 'package:flutter/services.dart';

import '../athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';

class AuthTextField extends StatelessWidget {
  final String hint;
  final String? label;
  final String? icon;
  final String? suffixIcon;
  final double? iconH;
  final String? initialValue;
  final double? iconW;
  final int? maxLength;
  final TextInputType? type;
  final FocusNode? focus;
  final FocusNode? nextFocus;
  final bool readOnly;
  final bool showCounter;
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
    this.maxLength,
    this.readOnly = false,
    this.showCounter = false,
    this.controller,
    this.onTap,
    this.initialValue,
    this.suffixIcon,
    this.radius,
    this.minLine,
    this.maxLine = 1,
    this.textStyle,
    this.padding,
  });

  // final FocusNode _focus = FocusNode();

  ValueNotifier<bool> isObsecure = ValueNotifier(false);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label ?? '',
            style: context.labelMedium,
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
                  color: context.surface.withOpacity(
                    0.10,
                  ),
                )
              ]),
          child: ValueListenableBuilder(
              valueListenable: isObsecure,
              builder: (_, _isObsecure, c) {
                return TextFormField(
                  style: textStyle ?? context.titleMedium,
                  keyboardType: type,
                  controller: controller,
                  readOnly: readOnly,
                  validator: validation,
                  maxLength: maxLength,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  // inputFormatters: (label ?? '').contains(AppStrings.phoneNum)
                  //     ? [
                  //         FilteringTextInputFormatter.digitsOnly,
                  //         USPhoneNumberInputFormatter(),
                  //       ]
                  //     : (label ?? '').contains(AppStrings.zoomId)
                  //         ? [
                  //             FilteringTextInputFormatter.digitsOnly,
                  //             ZoomIDTextInputFormatter(),
                  //           ]
                  //         : null,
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
                  buildCounter: showCounter
                      ? null
                      : (context,
                              {int? currentLength,
                              bool? isFocused,
                              maxLength}) =>
                          null,
                  // focusNode: _focus,
                  onTapOutside: (event) => FocusScope.of(context).unfocus(),
                  decoration: InputDecoration(
                    fillColor: context.background,
                    filled: true,
                    hintText: hint,
                    hintStyle:
                        textStyle?.copyWith(color: context.onBackground) ??
                            context.bodySmall!.copyWith(
                              color: hintColor ?? context.onBackground,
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
                              color: context.secondaryContainer,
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
                            horizontal: 0.051.sw, vertical: 0.016.sh),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(radius ?? 7.r),
                      borderSide: BorderSide(
                        color: context.onInverseSurface.withOpacity(0.10),
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(radius ?? 7.r),
                      borderSide: BorderSide(
                        color: context.onInverseSurface.withOpacity(0.10),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(radius ?? 7.r),
                      borderSide: BorderSide(
                        color: context.onInverseSurface.withOpacity(0.10),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(radius ?? 7.r),
                      borderSide: BorderSide(
                        color: context.onInverseSurface.withOpacity(0.10),
                      ),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(radius ?? 7.r),
                      borderSide: BorderSide(
                        color: context.onInverseSurface.withOpacity(0.10),
                      ),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(radius ?? 7.r),
                      borderSide: BorderSide(
                        color: context.onInverseSurface.withOpacity(0.10),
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
    return readOnly
        ? IgnorePointer(
            child: phoneField(context),
          )
        : phoneField(context);
  }

  Widget phoneField(BuildContext context) {
    return IntlPhoneField(
      // controller: controller.phoneController,focusNode: focusNode,
      style: context.titleMedium,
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
          EdgeInsets.symmetric(horizontal: 0.041.sw, vertical: 0.016.sh),
      dropdownIcon: const Icon(Icons.keyboard_arrow_down_rounded),
      readOnly: readOnly,
      decoration: InputDecoration(
        fillColor: context.background,
        counterText: '',
        filled: true,
        hintText: hint,
        hintStyle: context.titleMedium!.copyWith(
            fontWeight: FontWeight.w300,
            color: context.onSecondary.withOpacity(0.8)),
        contentPadding: EdgeInsets.symmetric(vertical: 0.015.sh),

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
                      backgroundColor: context.onSurfaceVariant,
                      child: Icon(
                        Icons.check,
                        color: context.onSecondary,
                        size: 10.sp,
                      ),
                    ),
                    3.w.horizontalSpace,
                    Text(
                      AppStrings.verified,
                      style:
                          context.bodySmall?.copyWith(color: context.onPrimary),
                    ),
                    0.051.sw.horizontalSpace,
                  ],
                ),
              )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.r),
          borderSide: BorderSide(
            color: context.onInverseSurface.withOpacity(0.10),
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.r),
          borderSide: BorderSide(
            color: context.onInverseSurface.withOpacity(0.10),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.r),
          borderSide: BorderSide(
            color: context.onInverseSurface.withOpacity(0.10),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.r),
          borderSide: BorderSide(
            color: context.onInverseSurface.withOpacity(0.10),
          ),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.r),
          borderSide: BorderSide(
            color: context.onInverseSurface.withOpacity(0.10),
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.r),
          borderSide: BorderSide(
            color: context.onInverseSurface.withOpacity(0.10),
          ),
        ),

        // hintMaxLines: 0,
      ),
    );
  }
}

class AuthDropdown extends StatelessWidget {
  final bool optionaltextcolour;
  final String? selectedOption;
  final String? hint;
  final String? label;
  final String? icon;
  final double? iconH;
  final double? iconW;
  final String? Function(String?)? validation;
  final List<String> options;
  final void Function(String?)? onChanged;

  const AuthDropdown({
    super.key,
    this.optionaltextcolour = false,
    this.hint,
    this.label,
    this.icon,
    this.iconH,
    this.iconW,
    this.validation,
    this.selectedOption,
    required this.options,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label ?? '',
            style: context.labelMedium,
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
                  color: context.surface.withOpacity(
                    0.10,
                  ),
                )
              ]),
          child: DropdownButtonFormField(
            value: selectedOption,
            isExpanded: true,
            hint: Text(
              hint ?? '',
              style: context.bodySmall.copyWith(
                color: context.onBackground,
              ),
            ),
            items: options.map((String option) {
              return DropdownMenuItem(
                value: option,
                child: Text(option.capitalizeEachWord(),
                    style: optionaltextcolour == true
                        ? TextStyle(color: Color(0XFF172671))
                        : TextStyle()),
              );
            }).toList(),
            onChanged: onChanged,
            icon: SvgPicture.asset(AppAssets.svg.arrowDropDown),
            validator: validation,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              fillColor: context.onPrimary,
              filled: true,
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
              contentPadding: EdgeInsets.symmetric(
                  horizontal: 0.051.sw, vertical: 0.016.sh),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(7.r),
                borderSide: BorderSide(
                  color: context.onInverseSurface.withOpacity(0.10),
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(7.r),
                borderSide: BorderSide(
                  color: context.onInverseSurface.withOpacity(0.10),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(7.r),
                borderSide: BorderSide(
                  color: context.onInverseSurface.withOpacity(0.10),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(7.r),
                borderSide: BorderSide(
                  color: context.onInverseSurface.withOpacity(0.10),
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(7.r),
                borderSide: BorderSide(
                  color: context.onInverseSurface.withOpacity(0.10),
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(7.r),
                borderSide: BorderSide(
                  color: context.onInverseSurface.withOpacity(0.10),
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label ?? '',
            style: context.labelMedium,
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
                color: context.surface.withOpacity(
                  0.10,
                ),
              )
            ],
          ),
          child: TextFormField(
            validator: validation,
            style: context.titleMedium,
            controller: controller,
            readOnly: readOnly,
            onTap: onTap,
            maxLength: maxLength,
            keyboardType: type,
            buildCounter: (BuildContext context,
                    {required currentLength, required isFocused, maxLength}) =>
                const SizedBox.shrink(),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              fillColor: context.background,
              filled: true,
              hintText: hint,
              hintStyle: context.bodySmall!.copyWith(
                color: context.onBackground,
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
                  color: context.onInverseSurface.withOpacity(0.10),
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? 7.r),
                borderSide: BorderSide(
                  color: context.onInverseSurface.withOpacity(0.10),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? 7.r),
                borderSide: BorderSide(
                  color: context.onInverseSurface.withOpacity(0.10),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? 7.r),
                borderSide: BorderSide(
                  color: context.onInverseSurface.withOpacity(0.10),
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? 7.r),
                borderSide: BorderSide(
                  color: context.onInverseSurface.withOpacity(0.10),
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? 7.r),
                borderSide: BorderSide(
                  color: context.onInverseSurface.withOpacity(0.10),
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
  final FocusNode? focueNode;
  final void Function(String)? onChanged;
  final Widget? suffix;

  SearchFilterField({
    super.key,
    required this.hint,
    this.type,
    this.readOnly = false,
    this.controller,
    this.onTap,
    this.suffix,
    this.focueNode,
    this.onChanged,
  });

  final FocusNode focus = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:
          BoxDecoration(borderRadius: BorderRadius.circular(7.r), boxShadow: [
        BoxShadow(
          blurRadius: 18,
          offset: const Offset(0, 12),
          color: context.shadow.withOpacity(
            0.16,
          ),
        )
      ]),
      child: TextFormField(
        onChanged: onChanged,
        style: context.titleMedium,
        controller: controller,
        readOnly: readOnly,
        onTap: onTap,
        keyboardType: type,
        onTapOutside: (_) =>
            focueNode != null ? focueNode?.unfocus() : focus.unfocus(),
        focusNode: focueNode ?? focus,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: context.bodySmall!.copyWith(
            color: context.onBackground,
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
          fillColor: context.onPrimary,
          filled: true,
          contentPadding:
              EdgeInsets.symmetric(horizontal: 0.051.sw, vertical: 0.011.sh),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: BorderSide(
              color: context.onInverseSurface.withOpacity(0.10),
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: BorderSide(
              color: context.onInverseSurface.withOpacity(0.10),
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: BorderSide(
              color: context.onInverseSurface.withOpacity(0.10),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: BorderSide(
              color: context.onInverseSurface.withOpacity(0.10),
            ),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: BorderSide(
              color: context.onInverseSurface.withOpacity(0.10),
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: BorderSide(
              color: context.onInverseSurface.withOpacity(0.10),
            ),
          ),
        ),
      ),
    );
  }
}

class ChatTextField extends StatelessWidget {
  final chatId;
  final userId;
  ChatTextField({super.key, this.chatId, this.userId});
  final messageController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Consumer(builder: (context, WidgetRef ref, child) {
      final chatProviders = ref.watch(chatsProvider.notifier);
      final chatState = ref.watch(chatsProvider);
      final authController = ref.read(athleteCreateProfileProvider.notifier);
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(7.r),
          boxShadow: [
            BoxShadow(
              color: context.shadow.withOpacity(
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
          maxLines: null,
          style: context.titleMedium,
          controller: messageController,
          decoration: InputDecoration(
            fillColor: const Color(0xffFDFDFD),
            filled: true,
            hintText: AppStrings.typeMessage,
            hintStyle: context.labelSmall!.copyWith(
              color: const Color(0xff667080),
              fontWeight: FontWeight.w300,
              fontStyle: FontStyle.italic,
            ),
            suffixIcon: SizedBox(
              width: 86.w,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      HelperFuctions.pickImages().then((value) {
                        if (value.isNotEmpty) {
                          chatProviders.addImages(files: value);
                        }
                      }).catchError((e) => G.Log(e));
                    },
                    child: SvgPicture.asset(
                      AppAssets.svg.attachment,
                    ),
                  ),
                  chatState.ismessageSend
                      ? Container()
                      : InkWell(
                          onTap: () {
                            if (chatState.media.isNotEmpty) {
                              chatProviders.createChatwithMessages(
                                  chatId, 'dummy', context, userId);
                            } else {
                              chatProviders.createChatwithMessages(chatId,
                                  messageController.text, context, userId);
                            }
                            //chatProviders.createChat(chatId, messageController.text, context);

                            // messageController.clear();
                          },
                          child: Container(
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
                              color: context.secondary,
                              border: Border.all(
                                color: context.secondary.withOpacity(0.5),
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: context.secondary.withOpacity(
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
                color: context.primary.withOpacity(0.3),
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(7.r),
              borderSide: BorderSide(
                color: context.primary.withOpacity(0.3),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(7.r),
              borderSide: BorderSide(
                color: context.primary.withOpacity(0.3),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(7.r),
              borderSide: BorderSide(
                color: context.primary.withOpacity(0.3),
              ),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(7.r),
              borderSide: BorderSide(
                color: context.primary.withOpacity(0.3),
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(7.r),
              borderSide: BorderSide(
                color: context.primary.withOpacity(0.3),
              ),
            ),
          ),
        ),
      );
    });
  }
}
