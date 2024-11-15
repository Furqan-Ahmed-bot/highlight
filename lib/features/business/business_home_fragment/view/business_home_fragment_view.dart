// ignore_for_file: prefer_const_constructors_in_immutables, unused_local_variable, prefer_const_constructors

import 'package:highlight/features/business/business_create_job_fragment/provider/get_allsports_provider.dart';
import 'package:highlight/resources/basic_export.dart';

import '../../../athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';
import '../../../auth/provider/auth_provider.dart';
import '../../business_profile/provider/business_profile_provider.dart';
import '../provder/business_home_provider.dart';

class BusinessHomeFragmentView extends ConsumerStatefulWidget {
  BusinessHomeFragmentView({super.key});
  static List<String> athleticsCategories = [
    'University Athletes',
    'New',
    'Popular',
    'All',
    'Regional Athletes',
  ];

  @override
  ConsumerState<BusinessHomeFragmentView> createState() =>
      _BusinessHomeFragmentViewState();
}

class _BusinessHomeFragmentViewState
    extends ConsumerState<BusinessHomeFragmentView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (ref.read(businessProfileProvider).user == null) {
        ref.read(businessProfileProvider.notifier).getBussinessProfile();
        ref.read(authStateProvider.notifier).updateFcm();
      }

      ref.read(businessHomeProvider.notifier).getAllAthletes();
    });
  }

  @override
  Widget build(BuildContext context) {
    final getAllAthletes = ref.watch(businessHomeProvider);
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          10.verticalSpace,
          filterTile(context, onTap: () {
            ref.read(businessHomeProvider.notifier).initSearchFilter();
            ref.read(getAllSportsProvider.notifier).getAllsports();
            ref
                .read(athleteCreateProfileProvider.notifier)
                .getAllUniversities();

            CustomBottomSheet.filterSheetforBusiness(
              context,
              onApply: () => Navigator.popAndPushNamed(
                context,
                RouteName.searchAthlete,
              ),
            );
          }),
          10.verticalSpace,

          // CustomTiles.searchTile(
          //   context,
          //   onFilterTap: () {
          //     ref.read(businessHomeProvider.notifier).initSearchFilter();
          //     ref.read(getAllSportsProvider.notifier).getAllsports();
          //     CustomBottomSheet.filterSheetforBusiness(
          //       context,
          //       onApply: () => Navigator.popAndPushNamed(
          //         context,
          //         RouteName.searchAthlete,
          //       ),
          //     );
          //   },
          // ),

          if (getAllAthletes.loading) ...[
            Center(child: Utils.spinkit)
          ] else ...[
                 getAllAthletes.universityAthelete.isEmpty
                ? Container()
                : Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        child: G.viewAllBar(
                          context,
                          label: 'University Athletes',
                          onTap: () => Navigator.pushNamed(
                            context,
                            RouteName.athleteCategory,
                            arguments: MyArguments(
                              data: 'University',
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 250.h,
                        child: ListView.separated(
                          padding: [20.h, 24.w].symetricPad(),
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (_, i) => CustomCard.athleteSuggestion(
                              context, getAllAthletes.universityAthelete[i]),
                          separatorBuilder: (_, i) => 12.w.horizontalSpace,
                          itemCount: getAllAthletes.universityAthelete.length,
                        ),
                      ),
                    ],
                  ),
            getAllAthletes.allAthelete.isEmpty
                ? Container()
                : Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        child: G.viewAllBar(
                          context,
                          label: 'All',
                          onTap: () => Navigator.pushNamed(
                            context,
                            RouteName.athleteCategory,
                            arguments: MyArguments(
                              data: 'All',
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 250.h,
                        child: ListView.separated(
                          padding: [20.h, 24.w].symetricPad(),
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (_, i) => CustomCard.athleteSuggestion(
                              context, getAllAthletes.allAthelete[i]),
                          separatorBuilder: (_, i) => 12.w.horizontalSpace,
                          itemCount: getAllAthletes.allAthelete.length,
                        ),
                      ),
                    ],
                  ),
            getAllAthletes.newAthelete.isEmpty
                ? Container()
                : Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        child: G.viewAllBar(
                          context,
                          label: 'New',
                          onTap: () => Navigator.pushNamed(
                            context,
                            RouteName.athleteCategory,
                            arguments: MyArguments(
                              data: 'New',
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 250.h,
                        child: ListView.separated(
                          padding: [20.h, 24.w].symetricPad(),
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (_, i) => CustomCard.athleteSuggestion(
                              context, getAllAthletes.newAthelete[i]),
                          separatorBuilder: (_, i) => 12.w.horizontalSpace,
                          itemCount: getAllAthletes.newAthelete.length,
                        ),
                      ),
                    ],
                  ),
            getAllAthletes.popularAthelete.isEmpty
                ? Container()
                : Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        child: G.viewAllBar(
                          context,
                          label: 'Popular',
                          onTap: () => Navigator.pushNamed(
                            context,
                            RouteName.athleteCategory,
                            arguments: MyArguments(
                              data: 'Popular',
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 250.h,
                        child: ListView.separated(
                          padding: [20.h, 24.w].symetricPad(),
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (_, i) => CustomCard.athleteSuggestion(
                              context, getAllAthletes.popularAthelete[i]),
                          separatorBuilder: (_, i) => 12.w.horizontalSpace,
                          itemCount: getAllAthletes.popularAthelete.length,
                        ),
                      ),
                    ],
                  ),
            getAllAthletes.regionalAthelete.isEmpty
                ? Container()
                : Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        child: G.viewAllBar(
                          context,
                          label: 'Regional',
                          onTap: () => Navigator.pushNamed(
                            context,
                            RouteName.athleteCategory,
                            arguments: MyArguments(
                              data: 'Regional',
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 250.h,
                        child: ListView.separated(
                          padding: [20.h, 24.w].symetricPad(),
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (_, i) => CustomCard.athleteSuggestion(
                              context, getAllAthletes.regionalAthelete[i]),
                          separatorBuilder: (_, i) => 12.w.horizontalSpace,
                          itemCount: getAllAthletes.regionalAthelete.length,
                        ),
                      ),
                    ],
                  ),
       
          ]
        ],
      ),
    );
  }

  // Widget showAthletesByCategories(BuildContext context, String category) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       G
  //           .viewAllBar(
  //             context,
  //             label: category,
  //             onTap: () => Navigator.pushNamed(
  //               context,
  //               RouteName.athleteCategory,
  //               arguments: MyArguments(
  //                 data: category,
  //               ),
  //             ),
  //           )
  //           .horizontalPad(24.w),
  //       SizedBox(
  //         height: 250.h,
  //         child: ListView.separated(
  //           padding: [20.h, 24.w].symetricPad(),
  //           scrollDirection: Axis.horizontal,
  //           itemBuilder: (_, i) => CustomCard.athleteSuggestion(context),
  //           separatorBuilder: (_, i) => 12.w.horizontalSpace,
  //           itemCount: 5,
  //         ),
  //       ),
  //     ],
  //   );
  // }

  Widget filterTile(BuildContext context, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 0.055.sw),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: context.onPrimary,
          borderRadius: BorderRadius.circular(7.r),
          border: Border.all(
            color: context.primary.withOpacity(0.1),
          ),
          boxShadow: [
            BoxShadow(
                color: context.shadow.withOpacity(
                  0.16,
                ),
                blurRadius: 18,
                offset: const Offset(0, 12))
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              AppStrings.filter,
              style: context.bodySmall?.copyWith(
                color: context.onBackground,
              ),
            ),
            SvgPicture.asset(AppAssets.svg.arrowDropDown)
          ],
        ),
      ),
    );
  }
}
