import 'package:highlight/resources/basic_export.dart';
import 'package:highlight/resources/widgets/bottom_sheet.dart';

class AthleteHomeFragmentView extends ConsumerStatefulWidget {
  const AthleteHomeFragmentView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AthleteHomeFragmentViewState();
}

class _AthleteHomeFragmentViewState
    extends ConsumerState<AthleteHomeFragmentView> {
  @override
  void initState() {
    super.initState();

    homeJobsProvider = FutureProvider<List<JobModel>>(
      (ref) => ref.read(athleteHomeServiceProvider).getJobs(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final homeJobs = ref.watch(homeJobsProvider!);

    return homeJobs.when(
      data: (jobs) => buildJobsUi(context, jobs),
      error: (error, stackTrace) => G.errorWidget(context),
      loading: () => G.loadingWidget(context),
    );
  }

  Widget buildJobsUi(context, jobs) {
    return Column(
      children: [
        38.h.verticalSpace,
        filterTile(
          context,
          onTap: () => CustomBottomSheet.filterSheet(context),
        ),
        15.h.verticalSpace,
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 0.055.sw),
            itemBuilder: (_, i) => CustomCard.postJob(context, job: jobs[i]),
            separatorBuilder: (_, i) => G.divider(context),
            itemCount: jobs.length,
          ),
        ),
      ],
    );
  }

  Widget filterTile(context, {VoidCallback? onTap}) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 0.055.sw),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: colors.onPrimary,
          borderRadius: BorderRadius.circular(7.r),
          border: Border.all(
            color: colors.primary.withOpacity(0.1),
          ),
          boxShadow: [
            BoxShadow(
                color: colors.shadow.withOpacity(
                  0.16,
                ),
                blurRadius: 114,
                offset: const Offset(0, 12))
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              AppStrings.filter,
              style: textStyles.bodySmall?.copyWith(
                color: colors.onBackground,
              ),
            ),
            SvgPicture.asset(AppAssets.svg.arrowDropDown)
          ],
        ),
      ),
    );
  }
}
