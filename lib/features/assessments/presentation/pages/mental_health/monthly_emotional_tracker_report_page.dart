import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_styling_widgets.dart';

class MonthlyEmotionalTrackerReportPage extends HookConsumerWidget {
  final String monthYear;
  final List<dynamic> monthlyEntry;
  const MonthlyEmotionalTrackerReportPage(
      {super.key, required this.monthYear, required this.monthlyEntry});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emotionMap = useMemoized(() {
      final map = <String, int>{};
      for (var element in monthlyEntry) {
        if (map.containsKey(element['emotion'])) {
          map[element['emotion']] = map[element['emotion']]! + 1;
        } else {
          map[element['emotion']] = 1;
        }
      }
      return map;
    }, [monthlyEntry]);

    String getEmotionCloudPath(String emotion) {
      if (emotion == 'HAPPY') {
        return 'assets/images/emotions/happiness.png';
      }
      if (emotion == 'ANGRY') {
        return 'assets/images/emotions/anger.png';
      }
      if (emotion == 'BORED') {
        return 'assets/images/emotions/bored.png';
      }
      if (emotion == 'IDK') {
        return 'assets/images/emotions/Idk what to feel.png';
      }
      if (emotion == 'SAD') {
        return 'assets/images/emotions/sadness.png';
      }
      if (emotion == 'STRESS') {
        return 'assets/images/emotions/stress.png';
      }
      return 'assets/images/emotions/null.png';
    }

    Color getEmotionColor(String emotion) {
      if (emotion == 'HAPPY') {
        return Colors.yellow;
      }
      if (emotion == 'ANGRY') {
        return const Color.fromARGB(255, 134, 26, 18);
      }
      if (emotion == 'BORED') {
        return Colors.orange;
      }
      if (emotion == 'IDK') {
        return Colors.green;
      }
      if (emotion == 'SAD') {
        return Colors.blue;
      }
      if (emotion == 'STRESS') {
        return Colors.purple;
      }
      return Colors.transparent;
    }

    return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
            automaticallyImplyLeading: true,
            elevation: 0,
            backgroundColor: Colors.transparent),
        body: Stack(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                image: const DecorationImage(
                    image: AssetImage('assets/images/icons/si_bg.jpg'),
                    fit: BoxFit.cover),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Image.asset('assets/images/icons/mh.png', scale: 1),
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              child: SingleChildScrollView(
                  child: allPadding8Pix(Column(
                children: [
                  const Gap(80),
                  Text(monthYear,
                      style: AppTextStyles.inter(
                          fontWeight: FontWeight.bold, fontSize: 25)),
                  const Gap(40),
                  Column(
                      children: emotionMap.entries.map((emotion) {
                    Color thisColor = getEmotionColor(emotion.key);
                    return SizedBox(
                      width: MediaQuery.of(context).size.width * 0.9,
                      child: Row(children: [
                        Image.asset(
                          getEmotionCloudPath(emotion.key),
                          scale: 6,
                        ),
                        Container(
                          width: 20 * emotion.value.toDouble(),
                          height: 10,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: thisColor),
                        ),
                        const Gap(30),
                        Text(emotion.value.toString(),
                            selectionColor: thisColor,
                            style: AppTextStyles.inter(
                                fontWeight: FontWeight.bold,
                                fontSize: 35,
                                color: thisColor))
                      ]),
                    );
                  }).toList())
                ],
              ))),
            )
          ],
        ));
  }
}
