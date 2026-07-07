import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_buttons_widgets.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_styling_widgets.dart';

class PsychometricHubPage extends HookConsumerWidget {
  const PsychometricHubPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 149, 184, 218),
      body: SafeArea(
          child: allPadding8Pix(Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 35),
            child: Text('Self Identification',
                style: AppTextStyles.poppins(
                    textStyle: const TextStyle(
                        color: Colors.black,
                        fontSize: 27,
                        fontWeight: FontWeight.bold))),
          ),
          selfAssessmentButton('', 'Twenty Statement Test',
              () => context.go(AppRoutes.twentyStatements),
              size: 18),
          selfAssessmentButton('', 'My Personal Shield',
              () => context.go(AppRoutes.personalShield)),
          selfAssessmentButton('', 'Are you as Slave of Social Approval',
              () => context.go(AppRoutes.slaveOfSocials),
              size: 16),
          selfAssessmentButton(
              '',
              'Tolerance Test \n What is your Level of People Tolerance',
              () => context.go(AppRoutes.toleranceTest),
              size: 15),
        ],
      ))),
    );
  }
}
