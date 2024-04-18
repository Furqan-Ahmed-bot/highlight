import 'package:highlight/features/business/business_job_alert_fragment/provider/job_alert_fragment_provider.dart';
import 'package:highlight/features/business/home/provider/business_main_home_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class JobAlertFragmentView extends ConsumerStatefulWidget {
  const JobAlertFragmentView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _JobAlertFragmentViewState();
}

class _JobAlertFragmentViewState extends ConsumerState<JobAlertFragmentView>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  final List<String> tabs = [
    'All Requests',
    'Accepted',
    'Wait List',
  ];

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final initialIndex = ref.watch(jobAlerProvider);
    return DefaultTabController(
      length: tabs.length,
      initialIndex: initialIndex,
      animationDuration: const Duration(milliseconds: 300),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size(1.sw, 97.h),
          child: Padding(
            padding: 35.h.topPad(),
            child: CustomTabBar.detault(
              context,
              tabs,
              tabController: tabController,
            ),
          ),
        ),
        body: TabBarView(
          controller: tabController,
          children: List.generate(
            tabs.length,
            (i) => buildTabUi(
              context,
              i,
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTabUi(BuildContext context, int index) {
    final statusOptions = [
      'none',
      'accepted',
      'waiting',
    ];

    return ListView.separated(
      padding: [20.h, 24.w].symetricPad(),
      itemBuilder: (_, i) => CustomCard.businessJobRequest(
        context,
        statusOptions[index],
        onMessage: () {
          Navigator.pushNamed(context, RouteName.businessSingleChat)
              .whenComplete(() =>
                  ref.read(businessMainHomeProvider.notifier).setIndex(3));
        },
        onWait: () => tabController.animateTo(2),
        onAccept: () => tabController.animateTo(1),
      ),
      separatorBuilder: (_, i) => G.divider(
        context,
        h: 32.h,
      ),
      itemCount: 3,
    );
  }
}
