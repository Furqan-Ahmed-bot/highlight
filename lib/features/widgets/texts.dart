import 'package:highlight/resources/basic_export.dart';
import 'package:flutter/gestures.dart';

class CustomText {
  static Widget authFooter(BuildContext context,
          [String? label, action, VoidCallback? onAction]) =>
      Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            label ?? "",
            style: context.bodySmall,
          ),
          InkWell(
            onTap: onAction ?? () {},
            child: Text(
              action ?? "",
              style: context.bodySmall?.copyWith(
                fontWeight: FontWeight.w500,
                color: context.secondary,
              ),
            ),
          ),
        ],
      );
  // InkWell(
  //      child: Text.rich(
  //         textAlign: TextAlign.center,
  //         TextSpan(
  //           children: [
  //             TextSpan(
  //               text: "${AppStrings.bySignInAgree}\n",
  //               style:  context.bodySmall!.copyWith(
  //                     color:  context.onPrimaryContainer,
  //                   ),
  //               recognizer: TapGestureRecognizer()
  //                 ..onTap = () => Navigator.pushNamed(
  //                       context,
  //                       RouteName.agreement,
  //                     ),
  //             ),
  //             TextSpan(
  //               text: AppStrings.termsAndC,
  //               style:  context.bodyMedium,
  //               recognizer: TapGestureRecognizer()
  //                 ..onTap = () => Navigator.pushNamed(
  //                       context,
  //                       RouteName.agreement,
  //                     ),
  //             ),
  //             TextSpan(
  //               text: ' | ',
  //               style:  context.bodyMedium,
  //             ),
  //             TextSpan(
  //               text: AppStrings.privacyP,
  //               style:  context.bodyMedium,
  //               recognizer: TapGestureRecognizer()
  //                 ..onTap = () => Navigator.pushNamed(
  //                       context,
  //                       RouteName.agreement,
  //                       arguments: const MyArguments(
  //                         data: 1 )
  //                     ),
  //             ),
  //           ],
  //         ),
  //       ),
  //     );

  static Widget authHeading(String text, BuildContext context) => Text(
        text,
        style: context.labelLarge?.copyWith(
          color: context.onSurface,
        ),
        textAlign: TextAlign.center,
      );
  static Widget authSubheading(String text, BuildContext context) => Text(
        text,
        style: context.titleSmall,
      );

  static Widget formHeading(String text, BuildContext context) => Text(
        text,
        style: context.displayLarge,
      );
}
