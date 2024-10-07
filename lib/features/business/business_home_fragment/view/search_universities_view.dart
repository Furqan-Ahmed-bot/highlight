// ignore_for_file: unused_local_variable

import 'package:highlight/resources/basic_export.dart';

import '../../../athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';
import '../provder/business_home_provider.dart';

class FilterUniversitiesView extends ConsumerStatefulWidget {
  const FilterUniversitiesView({
    super.key,
  });

  @override
  ConsumerState<FilterUniversitiesView> createState() =>
      _FilterUniversitiesViewState();
}

class _FilterUniversitiesViewState
    extends ConsumerState<FilterUniversitiesView> {
  @override
  void initState() {
    Future.microtask(() {
      ref.read(athleteCreateProfileProvider.notifier).getAllUniversities();
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final athleteProfileProvider = ref.watch(athleteCreateProfileProvider);
    final athleteProfileController =
        ref.read(athleteCreateProfileProvider.notifier);
    return Scaffold(
      floatingActionButton: CustomTextButton(
        onTap: () {
          Navigator.pop(context);
        },
        //onApply ?? () => Navigator.pop(context),
        text: 'Done',
        bgColor: context.primary,
      ),
      appBar: CustomAppBar.primary(context, title: 'Universities'),
      body: Column(
        children: [
          athleteProfileProvider.loading
              ? Utils.spinkit
              : Expanded(
                  child: ListView.builder(
                      padding: 24.w.horizontalPad(),
                      itemCount: athleteProfileProvider.allUniversities.length,
                      itemBuilder: (_, i) {
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: InkWell(
                            onTap: () {
                              athleteProfileController.selectedUniversities(
                                  athleteProfileProvider.allUniversities[i]
                                      ['id']);
                            },
                            child: Container(
                              decoration: athleteProfileProvider
                                      .selectedUniversities
                                      .contains(athleteProfileProvider
                                          .allUniversities[i]['id'])
                                  ? G.cardDecoration1(context, isSelected: true)
                                  : G.cardDecoration1(context,
                                      isSelected: false),
                              height: 50,
                              width: 0.9.sw,
                              child: Row(
                                children: [
                                  20.horizontalSpace,
                                  Text(
                                    '${athleteProfileProvider.allUniversities[i]['name']}',
                                    style: TextStyle(
                                        color: athleteProfileProvider
                                                .selectedUniversities
                                                .contains(athleteProfileProvider
                                                    .allUniversities[i]['id'])
                                            ? Colors.white
                                            : Color(0XFF172671)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                ),
        ],
      ),
    );
  }
}
