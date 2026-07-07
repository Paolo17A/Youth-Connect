import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/features/assessments/presentation/viewmodels/assessment_viewmodel.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_buttons_widgets.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_containers_widget.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_styling_widgets.dart';

class MentalHealthPage extends HookConsumerWidget {
  const MentalHealthPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(true);
    final hasEmotionEntryToday = useState(false);
    final assessmentViewModel = ref.read(assessmentViewModelProvider);

    DateTime toDateTime(dynamic value) {
      if (value is DateTime) return value;
      return (value as dynamic).toDate() as DateTime;
    }

    bool isDateEqual(DateTime selectedDate, DateTime workoutDate) {
      return selectedDate.year == workoutDate.year &&
          selectedDate.month == workoutDate.month &&
          selectedDate.day == workoutDate.day;
    }

    Future<void> getEmotionalHistory() async {
      final scaffoldMessenger = ScaffoldMessenger.of(context);
      try {
        final emotionTracker = await assessmentViewModel.getEmotionTracker();
        var hasEntryToday = false;
        for (var emotion in emotionTracker.entries) {
          final emotionMap = emotion.value as Map<String, dynamic>;
          final emotionDate = toDateTime(emotionMap['dateTime']);
          if (isDateEqual(DateTime.now(), emotionDate)) {
            hasEntryToday = true;
            break;
          }
        }
        hasEmotionEntryToday.value = hasEntryToday;
        isLoading.value = false;
      } catch (error) {
        scaffoldMessenger.showSnackBar(
            SnackBar(content: Text('Error getting Emotional History: $error')));
        isLoading.value = false;
      }
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        getEmotionalHistory();
      });
      return null;
    }, const []);

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 149, 184, 218),
      body: SafeArea(
          child: switchedLoadingContainer(
        isLoading.value,
        allPadding8Pix(Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 35),
              child: Text('Mental Health',
                  style: AppTextStyles.poppins(
                      textStyle: const TextStyle(
                          color: Colors.black,
                          fontSize: 27,
                          fontWeight: FontWeight.bold))),
            ),
            selfAssessmentButton('', 'Emotional Tracker: My Feelings', () {
              if (hasEmotionEntryToday.value) {
                context.go(AppRoutes.emotionTracker);
              } else {
                context.go(AppRoutes.addEmotion);
              }
            }, size: 18),
            selfAssessmentButton(
                'assets/images/icons/lusog-isip.png',
                'Lusog Isip',
                () => context.go(AppRoutes.lusogIsip)),
          ],
        )),
      )),
    );
  }
}
