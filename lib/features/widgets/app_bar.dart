import 'package:highlight/resources/basic_export.dart';

class CustomAppBar {
  static AppBar primary(
    BuildContext context, {
    String? title,
    String? actionStr,
    Color? titleColor,
    VoidCallback? onLeadingTap,
    VoidCallback? onActionTap,
    Widget? bottom,
    Widget? action,
  }) =>
      AppBar(
        automaticallyImplyLeading: false,
        leadingWidth: 0.169.sw,

        // toolbarHeight: bottom != null ? 100.h : null,
        titleSpacing: 0.w,
        centerTitle: true,
        leading: Container(
          margin: EdgeInsets.only(left: 0.055.sw, top: 7, bottom: 7, right: 3),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5.r),
              boxShadow: [
                BoxShadow(
                    blurRadius: 8,
                    offset: const Offset(0, 0),
                    spreadRadius: 0,
                    color: Colors.black.withOpacity(0.1))
              ]),
          child: IconButton(
            onPressed: onLeadingTap ??
                () {
                  if (Navigator.canPop(context)) {
                    Navigator.pop(context) as MaterialPageRoute<dynamic>?;
                  }
                },
            style: IconButton.styleFrom(
                fixedSize: Size(38.w, 38.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.r),
                ),
                padding: const EdgeInsets.all(7),
                backgroundColor: context.onPrimary),
            icon: Icon(
              Icons.arrow_back,
              color: context.primary,
            ),
          ),
        ),
        title: Text(
          title ?? "",
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.w600, color: titleColor),
        ),
        actions: [
          if (action != null) action,
          if (actionStr != null) ...[
            InkWell(
              onTap: onActionTap,
              child: Text(
                actionStr,
                style: context.titleMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: context.primaryContainer),
              ),
            ),
            0.055.sw.horizontalSpace,
          ]
        ],
        elevation: 0.0,

        bottom: bottom != null
            ? PreferredSize(
                preferredSize: Size(1.sw, 92.h),
                child: bottom,
              )
            : null,
      );
}
