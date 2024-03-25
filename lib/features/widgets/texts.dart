import 'package:highlight/resources/basic_export.dart';
import 'package:flutter/gestures.dart';

class CustomText {
  static Widget authFooter(BuildContext context, [String? label, action,VoidCallback? onAction]) =>
      Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            label ?? "",
            style: Theme.of(context).textTheme.bodySmall,
          ),
          InkWell(
            onTap: onAction ?? (){},
            child: Text(
              action ?? "",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.secondary,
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
  //               style: Theme.of(context).textTheme.bodySmall!.copyWith(
  //                     color: Theme.of(context).colorScheme.onPrimaryContainer,
  //                   ),
  //               recognizer: TapGestureRecognizer()
  //                 ..onTap = () => Navigator.pushNamed(
  //                       context,
  //                       RouteName.agreement,
  //                     ),
  //             ),
  //             TextSpan(
  //               text: AppStrings.termsAndC,
  //               style: Theme.of(context).textTheme.bodyMedium,
  //               recognizer: TapGestureRecognizer()
  //                 ..onTap = () => Navigator.pushNamed(
  //                       context,
  //                       RouteName.agreement,
  //                     ),
  //             ),
  //             TextSpan(
  //               text: ' | ',
  //               style: Theme.of(context).textTheme.bodyMedium,
  //             ),
  //             TextSpan(
  //               text: AppStrings.privacyP,
  //               style: Theme.of(context).textTheme.bodyMedium,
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
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
            textAlign: TextAlign.center,
          );
  static Widget authSubheading(String text, BuildContext context) => Text(
        text,
        style: Theme.of(context).textTheme.titleSmall,
      );

  static Widget formHeading(String text, BuildContext context) => Text(
        text,
        style: Theme.of(context).textTheme.displayLarge,
      );
}
