import 'package:highlight/features/business/home/provider/business_main_home_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessHomeAppBar extends ConsumerStatefulWidget {
  final GlobalKey<ScaffoldState> mainHomeKey;
  const BusinessHomeAppBar({super.key, required this.mainHomeKey});

  @override
  ConsumerState<BusinessHomeAppBar> createState() => _BusinessHomeAppBarState();
}

class _BusinessHomeAppBarState extends ConsumerState<BusinessHomeAppBar> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = ref.watch(businessMainHomeProvider);

    return AppBar(
      // toolbarHeight: 78.h,
      automaticallyImplyLeading: false,
      leadingWidth: 0.169.sw,
      titleSpacing: 0.w,
      leading: Container(
        margin: EdgeInsets.only(left: 0.055.sw, top: 5, bottom: 5, right: 3),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5.r),
          boxShadow: [
            BoxShadow(
                blurRadius: 8,
                offset: const Offset(0, 0),
                spreadRadius: 0,
                color: Colors.black.withOpacity(0.1))
          ],
        ),
        child: IconButton(
            onPressed: () {
              widget.mainHomeKey.currentState?.openDrawer();
            },
            style: IconButton.styleFrom(
                fixedSize: Size(38.w, 38.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.r),
                ),
                padding: const EdgeInsets.all(7),
                backgroundColor: context.onPrimary),
            icon: SvgPicture.asset(AppAssets.svg.drawer)),
      ),
      centerTitle: currentIndex != 0,
      title: currentIndex == 0
          ? Row(
              children: [
                10.w.horizontalSpace,
                SvgPicture.asset(AppAssets.svg.appTitle),
              ],
            )
          : Text(
              businesshomeFragments[currentIndex].title,
              style: context.titleMedium.copyWith(
                color: context.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
      actions: [
        SizedBox.fromSize(
          size: Size(28.w, 28.h),
          child: IconButton(
            onPressed: () => Navigator.pushNamed(
              context,
              RouteName.notifications,
            ),
            style: IconButton.styleFrom(
              fixedSize: Size(28.w, 28.h),
              padding: EdgeInsets.zero,
            ),
            icon: SvgPicture.asset(
              AppAssets.svg.notification,
            ),
          ),
        ),
        0.055.sw.horizontalSpace,
      ],
    );
  }
}
