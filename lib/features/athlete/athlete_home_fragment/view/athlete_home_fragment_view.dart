// ignore_for_file: unused_local_variable

import 'package:highlight/features/athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';
import 'package:highlight/features/athlete/athlete_home_fragment/provider/athlete_home_provider.dart';
import 'package:highlight/resources/basic_export.dart';
import 'package:lottie/lottie.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import '../../../auth/provider/auth_provider.dart';

class AthleteHomeFragmentView extends ConsumerStatefulWidget {
  const AthleteHomeFragmentView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AthleteHomeFragmentViewState();
}

class _AthleteHomeFragmentViewState extends ConsumerState<AthleteHomeFragmentView> {
  late IO.Socket socket;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (ref.read(athleteCreateProfileProvider).atheletedata == null) {
        ref.read(athleteCreateProfileProvider.notifier).getUserProfile();
        ref.read(authStateProvider.notifier).updateFcm();
      }

      ref.read(athleteHomeProviderNotifier.notifier).getAllJobs();
    });

    homeJobsProvider = FutureProvider<List<JobModel>>(
      (ref) => ref.read(athleteHomeServiceProvider).getJobs(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final homeJobs = ref.watch(homeJobsProvider!);
    final getAllJobs = ref.watch(athleteHomeProviderNotifier);
    return
        // homeJobs.when(
        //   data: (jobs) => buildJobsUi(context, jobs),
        //   error: (error, stackTrace) => G.errorWidget(context),
        //   loading: () => G.loadingWidget(context),
        // );

        getAllJobs.loading
            ? Utils.spinkit
            : getAllJobs.allJobs.isEmpty
                ? Center(
                    child: Text(
                    'No Jobs Available',
                    style: TextStyle(fontSize: 18),
                  ))
                : buildJobsUi(context, getAllJobs.allJobs);
  }

  Widget buildJobsUi(
    BuildContext context,
    jobs,
  ) {
    return Column(
      children: [
        38.h.verticalSpace,
        filterTile(
          context,
          onTap: () {
            ref.read(athleteHomeProviderNotifier.notifier).initSearchFilter();
            CustomBottomSheet.filterSheetforAthlete(context);
          },
        ),
        15.h.verticalSpace,
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 0.055.sw),
            itemBuilder: (_, i) => CustomCard.postJob(context, jobData: jobs[i]),
            separatorBuilder: (_, i) => G.divider(context),
            itemCount: jobs.length,
          ),
        ),
      ],
    );
  }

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
