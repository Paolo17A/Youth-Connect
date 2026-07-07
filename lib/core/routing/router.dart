import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ywda/features/assessments/domain/entities/self_identification_data.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/routing/route_guards.dart';
import 'package:ywda/features/account/presentation/pages/edit_profile_page.dart';
import 'package:ywda/features/account/presentation/pages/profile_page.dart';
import 'package:ywda/features/account/presentation/pages/register_page.dart';
import 'package:ywda/features/account/presentation/pages/register_second_page.dart';
import 'package:ywda/features/assessments/presentation/pages/gender_development/edit_gender_page.dart';
import 'package:ywda/features/assessments/presentation/pages/gender_development/gender_development_page.dart';
import 'package:ywda/features/assessments/presentation/pages/hub/self_assessment_page.dart';
import 'package:ywda/features/assessments/presentation/pages/mental_health/add_emotion_entry_page.dart';
import 'package:ywda/features/assessments/presentation/pages/mental_health/emotional_tracker_page.dart';
import 'package:ywda/features/assessments/presentation/pages/mental_health/lusog_isip_page.dart';
import 'package:ywda/features/assessments/presentation/pages/mental_health/mental_health_page.dart';
import 'package:ywda/features/assessments/presentation/pages/mental_health/monthly_emotional_tracker_report_page.dart';
import 'package:ywda/features/assessments/presentation/pages/psychometric/personal_shield_page.dart';
import 'package:ywda/features/assessments/presentation/pages/psychometric/psychometric_hub_page.dart';
import 'package:ywda/features/assessments/presentation/pages/psychometric/slave_of_socials_page.dart';
import 'package:ywda/features/assessments/presentation/pages/psychometric/tolerance_test_page.dart';
import 'package:ywda/features/assessments/presentation/pages/psychometric/twenty_statements_page.dart';
import 'package:ywda/features/assessments/presentation/pages/self_identification/answer_self_identification_page.dart';
import 'package:ywda/features/assessments/presentation/pages/self_identification/self_identification_answered_categories_page.dart';
import 'package:ywda/features/assessments/presentation/pages/self_identification/self_identification_answered_questions_page.dart';
import 'package:ywda/features/assessments/presentation/pages/self_identification/self_identification_category_page.dart';
import 'package:ywda/features/assessments/presentation/pages/self_identification/self_identification_page.dart';
import 'package:ywda/features/assessments/presentation/pages/self_identification/view_self_identification_answers_page.dart';
import 'package:ywda/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:ywda/features/auth/presentation/pages/login_page.dart';
import 'package:ywda/features/auth/presentation/pages/sign_up_page.dart';
import 'package:ywda/core/session/session_viewmodel.dart';
import 'package:ywda/features/faqs/presentation/pages/all_faqs_page.dart';
import 'package:ywda/features/onboarding/presentation/pages/welcome_page.dart';
import 'package:ywda/features/organizations/presentation/pages/all_organizations_page.dart';
import 'package:ywda/features/organizations/presentation/pages/selected_organization_page.dart';
import 'package:ywda/features/projects/presentation/pages/all_projects_page.dart';
import 'package:ywda/features/projects/presentation/pages/home_page.dart';
import 'package:ywda/features/projects/presentation/pages/view_announcement_page.dart';
import 'package:ywda/core/presentation/pages/main_shell_page.dart';
import 'package:ywda/features/skills/presentation/pages/answer_quiz_page.dart';
import 'package:ywda/features/skills/presentation/pages/overall_leaderboard_page.dart';
import 'package:ywda/features/skills/presentation/pages/selected_skill_page.dart';
import 'package:ywda/features/skills/presentation/pages/selected_subskill_page.dart';
import 'package:ywda/features/skills/presentation/pages/skill_leaderboard_page.dart';
import 'package:ywda/features/skills/presentation/pages/skills_development_page.dart';
import 'package:ywda/features/skills/presentation/pages/submitted_quiz_result_page.dart';
import 'package:ywda/features/skills/presentation/pages/submitted_subskill_result_page.dart';
import 'package:ywda/features/surveys/presentation/pages/answer_survey_page.dart';
import 'package:ywda/core/models/skill_development_model.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: AppRoutes.welcome,
    redirect: (context, state) =>
        routeGuard(ref.read(sessionViewModelProvider), state),
    routes: [
      GoRoute(
        path: AppRoutes.welcome,
        builder: (context, state) => const WelcomePage(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: AppRoutes.signup,
        builder: (context, state) => const SignUpPage(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) {
          final extra = state.extra;
          if (extra is Map<String, dynamic>) {
            return RegisterPage(
              username: extra['username'] as String? ?? '',
              email: extra['email'] as String? ?? '',
              password: extra['password'] as String? ?? '',
            );
          }
          return const RegisterPage(username: '', email: '', password: '');
        },
      ),
      GoRoute(
        path: AppRoutes.registerStep2,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          return RegisterSecondPagePage(
            username: extra['username'] as String? ?? '',
            email: extra['email'] as String? ?? '',
            password: extra['password'] as String? ?? '',
            firstName: extra['firstName'] as String? ?? '',
            middleName: extra['middleName'] as String? ?? '',
            lastName: extra['lastName'] as String? ?? '',
            gender: extra['gender'] as String? ?? '',
            civilStatus: extra['civilStatus'] as String? ?? '',
            birthday: extra['birthday'] as DateTime? ?? DateTime.now(),
            city: extra['city'] as String? ?? '',
          );
        },
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainShellPage(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.assessment,
                builder: (context, state) => const SelfAssessmentPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (context, state) => const HomePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.organizations,
                builder: (context, state) => const AllOrganizationsPage(),
                routes: [
                  GoRoute(
                    path: ':orgId',
                    builder: (context, state) => SelectedOrganizationPage(
                      orgId: state.pathParameters['orgId']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (context, state) => const ProfilePage(),
                routes: [
                  GoRoute(
                    path: 'edit',
                    builder: (context, state) => const EditProfilePage(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.events,
        builder: (context, state) => const AllProjectsPage(),
      ),
      GoRoute(
        path: AppRoutes.faqs,
        builder: (context, state) => const AllFaqsPage(),
      ),
      GoRoute(
        path: AppRoutes.skills,
        builder: (context, state) => const SkillsDevelopmentPage(),
        routes: [
          GoRoute(
            path: 'leaderboard',
            builder: (context, state) => const OverallLeaderboardPage(),
          ),
          GoRoute(
            path: ':skillId',
            builder: (context, state) {
              final skillId = state.pathParameters['skillId']!;
              final skill = allSkillDevelopment.firstWhere(
                (s) => s.skillName == skillId,
                orElse: () => allSkillDevelopment.first,
              );
              if (state.extra is SkillDevelopmentModel) {
                return SelectedSkillPage(
                  selectedSkill: state.extra! as SkillDevelopmentModel,
                );
              }
              return SelectedSkillPage(selectedSkill: skill);
            },
            routes: [
              GoRoute(
                path: 'leaderboard',
                builder: (context, state) {
                  final extra = state.extra! as SkillDevelopmentModel;
                  return SkillLeaderboardPage(selectedSkill: extra);
                },
              ),
              GoRoute(
                path: 'subskills/:subskillId',
                builder: (context, state) {
                  final extra = state.extra as Map<String, dynamic>;
                  return SelectedSubskillPage(
                    selectedSkill: extra['skill'] as SkillDevelopmentModel,
                    selectedSubskill: extra['subskill'] as SubSkillModel,
                  );
                },
                routes: [
                  GoRoute(
                    path: 'quiz',
                    builder: (context, state) {
                      final extra = state.extra as Map<String, dynamic>;
                      return AnswerQuizPage(
                        selectedSkill: extra['skill'] as SkillDevelopmentModel,
                        selectedSubskill: extra['subskill'] as SubSkillModel,
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.surveysAnswer,
        builder: (context, state) => const AnswerSurveyPage(),
      ),
      GoRoute(
        path: AppRoutes.genderDevelopment,
        builder: (context, state) => const GenderDevelopmentPage(),
        routes: [
          GoRoute(
            path: 'edit',
            builder: (context, state) => const EditGenderPage(),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.mentalHealth,
        builder: (context, state) => const MentalHealthPage(),
        routes: [
          GoRoute(
            path: 'lusog-isip',
            builder: (context, state) => const LusogIsipPage(),
          ),
          GoRoute(
            path: 'emotion-tracker',
            builder: (context, state) => const EmotionalTrackerPage(),
          ),
          GoRoute(
            path: 'add-emotion',
            builder: (context, state) => const AddEmotionEntryPage(),
          ),
          GoRoute(
            path: 'report/:monthYear',
            builder: (context, state) {
              final extra = state.extra as Map<String, dynamic>? ?? {};
              return MonthlyEmotionalTrackerReportPage(
                monthYear: state.pathParameters['monthYear']!,
                monthlyEntry: extra['entries'] as List<dynamic>? ?? [],
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.psychometric,
        builder: (context, state) => const PsychometricHubPage(),
        routes: [
          GoRoute(
            path: 'twenty-statements',
            builder: (context, state) => const TwentyStatementsPage(),
          ),
          GoRoute(
            path: 'personal-shield',
            builder: (context, state) => const PersonalShieldPage(),
          ),
          GoRoute(
            path: 'slave-of-socials',
            builder: (context, state) => const SlaveOfSocialsPage(),
          ),
          GoRoute(
            path: 'tolerance-test',
            builder: (context, state) => const ToleranceTestPage(),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.selfIdentification,
        builder: (context, state) => const SelfIdentificationPage(),
        routes: [
          GoRoute(
            path: 'category',
            builder: (context, state) => const SelfIdentificationCategoryPage(),
          ),
          GoRoute(
            path: 'answer',
            builder: (context, state) {
              final extra = state.extra as Map<String, dynamic>;
              return AnswerSelfIdentificationPage(
                category: extra['category'] as String,
                question: extra['question'] as String,
                questionIndex: extra['questionIndex'] as int,
              );
            },
          ),
          GoRoute(
            path: 'view-answer',
            builder: (context, state) {
              final extra = state.extra as Map<String, dynamic>;
              return ViewSelfIdentificationAnswersPage(
                category: extra['category'] as String,
                question: extra['question'] as String,
                answer: extra['answer'] as String,
                dateAnswered: extra['dateAnswered'] is DateTime
                    ? extra['dateAnswered'] as DateTime
                    : DateTime.tryParse(
                          extra['dateAnswered']?.toString() ?? '',
                        ) ??
                        DateTime.now(),
              );
            },
          ),
          GoRoute(
            path: 'answered-categories',
            builder: (context, state) {
              final extra = state.extra
                  as Map<String, Map<String, SelfIdentificationAnswer>>;
              return SelfIdentificationAnsweredCategoriesPage(
                userAnswers: extra,
              );
            },
          ),
          GoRoute(
            path: 'answered-questions/:category',
            builder: (context, state) {
              final extra = state.extra as Map<String, dynamic>;
              return SelfIdentificationAnsweredQuestionsPage(
                answeredCategory: state.pathParameters['category']!,
                userAnsweredQuestions: extra['answers']
                    as Map<String, SelfIdentificationAnswer>,
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: '${AppRoutes.projects}/:projectId',
        builder: (context, state) {
          final extra = state.extra;
          return ViewAnnouncementPage(announcement: extra);
        },
      ),
      GoRoute(
        path: AppRoutes.quizResult,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return SubmittedQuizResultPage(
            selectedSkill: extra['skill'] as SkillDevelopmentModel,
            selectedSubskill: extra['subskill'] as SubSkillModel,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.subskillResult,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return SubmittedSubskillResultPage(
            thisSkill: extra['skill'] as SkillDevelopmentModel,
            thisSubskill: extra['subskill'] as SubSkillModel,
            submittedSubskill: extra['submitted'] as Map<dynamic, dynamic>,
            remarks: extra['remarks'] as String? ?? '',
          );
        },
      ),
    ],
  );

  ref.listen(sessionViewModelProvider, (_, __) => router.refresh());

  return router;
});
