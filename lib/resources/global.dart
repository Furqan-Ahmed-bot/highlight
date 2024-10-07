// ignore_for_file: prefer_typing_uninitialized_variables, non_constant_identifier_names

import 'dart:developer';

import 'package:highlight/resources/basic_export.dart';

var notificationCount;
var authToken;

getToken(token) {
  authToken = token;
}

class G {
  static var fcmToken;
  static var widthdrawbalance;
  static Log(v) => log(v.toString());

  static Widget divider(BuildContext context,
      {double? h, Color? color, double? thickness}) {
    return Divider(
      color: color ?? context.onBackground,
      height: h ?? 40.h,
      thickness: thickness ?? 1,
    );
  }

  static Widget logoImageBox() => Center(
        child: CustomImages.logo(
          h: 0.096.sh,
          w: 0.360.sw,
        ),
      );

  static List<BoxShadow> primaryShadow(BuildContext context) => [
        BoxShadow(
          blurRadius: 20,
          offset: const Offset(0, 4),
          color: context.surface.withOpacity(
            0.10,
          ),
        ),
      ];

  static Widget errorWidget(BuildContext context, {String? error}) {
    return Center(
      child: Text(error ?? AppStrings.somethingWentWrong),
    );
  }

  static Widget loadingWidget(BuildContext context, {double? size}) {
    return Center(
      child: SizedBox.square(
        dimension: size ?? 50.h,
        child: CircularProgressIndicator(
          color: context.secondary,
        ),
      ),
    );
  }

  static BoxDecoration cardDecoration1(BuildContext context,
          {isSelected = false}) =>
      BoxDecoration(
        color: isSelected ? Color(0XFFF6530F) : context.onPrimary,
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(
          color: context.primary.withOpacity(0.1),
        ),
        boxShadow: [
          BoxShadow(
              color: context.tertiary.withOpacity(0.06),
              offset: const Offset(0, 3),
              blurRadius: 16)
        ],
      );
  static BoxDecoration tileDecoration1(BuildContext context,
          {Color? bgColor}) =>
      BoxDecoration(
        color: bgColor ?? context.onPrimary,
        borderRadius: BorderRadius.circular(7.r),
        border: Border.all(
          color: context.onInverseSurface.withOpacity(0.1),
        ),
        boxShadow: [
          BoxShadow(
            color: context.surface.withOpacity(0.1),
            offset: const Offset(0, 4),
            blurRadius: 20,
          ),
        ],
      );

  static Map<String, dynamic> demoJob(
          {String? id = '0', String? status = 'not-applied'}) =>
      {
        'id': id,
        'name': 'Business ABC',
        'timeStamp': 'yesterday',
        'image': '',
        'imageCaption':
            'The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. Sections 1.10.32 and 1.10.33 from "de Finibus Bonorum et Malorum" by Cicero are also reproduced in their exact original form,',
        'description':
            'The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. Sections 1.10.32 and 1.10.33 from "de Finibus Bonorum et Malorum" by Cicero are also reproduced in their exact original form,The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. Sections 1.10.32 and 1.10.33 from "de Finibus Bonorum et Malorum" by Cicero are also reproduced in their exact original form.',
        'status': status,
        'tags': [
          'tag 1',
          'tag 2',
          'tag 3',
        ],
        'requirements': [
          'The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. Sections',
          'The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. Sections',
          'The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. Sections',
        ],
        'date': '20 years old',
        'time': '12:00 PM',
        'zoom_meeting_link':
            'The standard chunk of Lorem Ipsum used since the 1500s is below for those interested. Section',
      };

  static Widget viewAllBar(BuildContext context,
      {required String label, VoidCallback? onTap}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: context.labelLarge.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        InkWell(
          onTap: onTap,
          child: Text(
            AppStrings.viewAll,
            style: context.bodySmall.copyWith(
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.underline,
              decorationColor: context.primary,
            ),
          ),
        ),
      ],
    );
  }
}
