import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/features/assessments/presentation/viewmodels/assessment_viewmodel.dart';
import 'package:ywda/features/shared/presentation/widgets/app_drawer.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_buttons_widgets.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_containers_widget.dart';

class SelfAssessmentPage extends HookConsumerWidget {
  const SelfAssessmentPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(true);
    final hasPersonalShieldBadge = useState(false);
    final hasTwentyStatementsBadge = useState(false);
    final assessmentViewModel = ref.read(assessmentViewModelProvider);

    Future<void> getBadges() async {
      final scaffoldMessenger = ScaffoldMessenger.of(context);
      try {
        final psych = await assessmentViewModel.getPsychometric();
        hasPersonalShieldBadge.value =
            psych['hasPersonalShieldBadge'] as bool? ?? false;
        hasTwentyStatementsBadge.value =
            psych['hasTwentyStatementsBadge'] as bool? ?? false;
        isLoading.value = false;
      } catch (error) {
        scaffoldMessenger.showSnackBar(
            SnackBar(content: Text('Error getting badges: $error')));
        isLoading.value = false;
      }
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        getBadges();
      });
      return null;
    }, const []);

    void displayBadgesDialog() {
      showDialog(
          context: context,
          builder: ((context) => AlertDialog(
                content: SingleChildScrollView(
                  child: Column(
                    children: [
                      Text('EARNED BADGES',
                          style: AppTextStyles.poppins(
                              fontWeight: FontWeight.bold)),
                      const Gap(40),
                      if (!hasPersonalShieldBadge.value &&
                          !hasTwentyStatementsBadge.value)
                        Text('You have not yet earned any badges.',
                            style: AppTextStyles.poppins(
                                fontWeight: FontWeight.bold, fontSize: 13)),
                      if (hasPersonalShieldBadge.value)
                        Row(
                          children: [
                            Image.asset('assets/images/icons/blackBadge.png'),
                            Text('Personal Shield Badge',
                                style: AppTextStyles.poppins(
                                    fontWeight: FontWeight.bold, fontSize: 15)),
                          ],
                        ),
                      if (hasTwentyStatementsBadge.value)
                        Row(
                          children: [
                            Image.asset('assets/images/icons/blackBadge.png'),
                            Text('Twenty Statements Badge',
                                style: AppTextStyles.poppins(
                                    fontWeight: FontWeight.bold, fontSize: 15)),
                          ],
                        )
                    ],
                  ),
                ),
              )));
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        context.go(AppRoutes.home);
      },
      child: Scaffold(
          appBar: AppBar(
            elevation: 0,
            automaticallyImplyLeading: true,
            actions: [
              Transform.scale(
                scale: 1.5,
                child: IconButton(
                    onPressed: displayBadgesDialog,
                    icon: Image.asset('assets/images/icons/blackBadge.png')),
              )
            ],
          ),
          drawer: const AppDrawer(),
          body: RefreshIndicator(
            onRefresh: () async {
              isLoading.value = true;
              await getBadges();
            },
            child: switchedLoadingContainer(
                isLoading.value,
                SafeArea(
                  child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          selfAssessmentButton(
                              'assets/images/icons/Bread.png',
                              'GENDER DEVELOPMENT', () {
                            context.go(AppRoutes.genderDevelopment);
                          }, size: 18),
                          selfAssessmentButton(
                              'assets/images/icons/icons-brain.png',
                              'MENTAL HEALTH', () async {
                            context.go(AppRoutes.mentalHealth);
                          }),
                          selfAssessmentButton(
                              'assets/images/icons/Self Identification.png',
                              'SELF IDENTIFICATION', () {
                            context.go(AppRoutes.psychometric);
                          })
                        ],
                      )),
                )),
          )),
    );
  }
}
