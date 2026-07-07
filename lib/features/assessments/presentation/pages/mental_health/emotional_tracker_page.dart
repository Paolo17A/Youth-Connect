import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/core/utils/image_util.dart';
import 'package:ywda/core/utils/toast_util.dart';
import 'package:ywda/features/assessments/presentation/viewmodels/assessment_viewmodel.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_containers_widget.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_styling_widgets.dart';

class EmotionalTrackerPage extends HookConsumerWidget {
  const EmotionalTrackerPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(true);
    final groupedEmotionEntries = useState<Map<String, dynamic>>({});
    final assessmentViewModel = ref.read(assessmentViewModelProvider);

    DateTime toDateTime(dynamic value) {
      if (value is DateTime) return value;
      return (value as dynamic).toDate() as DateTime;
    }

    String getEmotionCloudPath(String emotion) =>
        AppImages.emotionForCode(emotion);

    Future<void> getEmotionalTrackerEntries() async {
      try {
        final emotionTracker = await assessmentViewModel.getEmotionTracker();

        final grouped = <String, dynamic>{};
        for (var emotionEntry in emotionTracker.entries) {
          Map<dynamic, dynamic> emotionData = emotionEntry.value;
          DateTime emotionDateTime = toDateTime(emotionData['dateTime']);
          String month = DateFormat('MMMM').format(emotionDateTime);
          int year = emotionDateTime.year;
          String formattedCategory = '$month ${year.toString()}';

          if (!grouped.keys.contains(formattedCategory)) {
            grouped[formattedCategory] = {
              'entries': [
                {
                  'dateTime': emotionDateTime,
                  'emotion': emotionData['emotion'],
                  'description': emotionData['description']
                }
              ]
            };
          } else {
            List<dynamic> currentEntries =
                grouped[formattedCategory]['entries'];
            Map<dynamic, dynamic> newEntry = {
              'dateTime': emotionDateTime,
              'emotion': emotionData['emotion'],
              'description': emotionData['description']
            };
            currentEntries.add(newEntry);
            grouped[formattedCategory]['entries'] = currentEntries;
          }
        }
        groupedEmotionEntries.value = grouped;
        isLoading.value = false;
      } catch (error) {
        showToast('Error getting emotional tracker entries: $error');
        isLoading.value = false;
      }
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        getEmotionalTrackerEntries();
      });
      return null;
    }, const []);

    final entries = groupedEmotionEntries.value;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
          automaticallyImplyLeading: true,
          elevation: 0,
          backgroundColor: Colors.transparent),
      body: switchedLoadingContainer(
          isLoading.value,
          Stack(
            children: [
              Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    image: const DecorationImage(
                        image: AssetImage(AppImages.siBg),
                        fit: BoxFit.cover)),
                child: const SingleChildScrollView(
                  child: Column(
                    children: [],
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Image.asset(AppImages.mentalHealth, scale: 1),
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                child: allPadding8Pix(SingleChildScrollView(
                  child: Column(
                    children: [
                      const Gap(80),
                      Container(
                        height: MediaQuery.of(context).size.height * 0.8,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                            border: Border.all(color: Colors.black, width: 0.2),
                            borderRadius: BorderRadius.circular(25),
                            color: const Color.fromARGB(255, 219, 219, 219)
                                .withValues(alpha: 0.5)),
                        child: entries.isNotEmpty
                            ? CarouselSlider.builder(
                                itemCount: entries.length,
                                itemBuilder: ((context, index, _) {
                                  List<dynamic> monthEntries = entries[
                                      entries.keys.toList()[index]]['entries'];
                                  return Padding(
                                    padding: const EdgeInsets.all(15),
                                    child: Column(children: [
                                      Text(entries.keys.toList()[index],
                                          style: AppTextStyles.inter(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 17)),
                                      SizedBox(
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.6,
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.85,
                                        child: Wrap(
                                            children: monthEntries
                                                .map((entry) => Image.asset(
                                                    getEmotionCloudPath(
                                                        entry['emotion']),
                                                    scale: 5))
                                                .toList()),
                                      ),
                                      ElevatedButton(
                                          onPressed: () => context.push(
                                              AppRoutes.emotionalReport(
                                                  entries.keys.toList()[index]),
                                              extra: {
                                                'entries': monthEntries,
                                              }),
                                          style: ElevatedButton.styleFrom(
                                              backgroundColor:
                                                  const Color.fromARGB(
                                                      255, 175, 210, 244)),
                                          child: Text('Monthly Report',
                                              style: AppTextStyles.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.bold)))
                                    ]),
                                  );
                                }),
                                options: CarouselOptions(
                                    height: MediaQuery.of(context).size.height *
                                        0.75,
                                    viewportFraction: 1,
                                    enableInfiniteScroll: false))
                            : Center(
                                child: Text(
                                    'NO EMOTIONAL TRACKER ENTRIES AVAILABLE',
                                    textAlign: TextAlign.center,
                                    style: AppTextStyles.poppins(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 30)),
                              ),
                      ),
                    ],
                  ),
                )),
              )
            ],
          )),
    );
  }
}
