abstract final class AppRoutes {
  static const welcome = '/';
  static const login = '/login';
  static const signup = '/signup';
  static const forgotPassword = '/forgot-password';
  static const register = '/register';
  static const registerStep2 = '/register/step-2';
  static const home = '/home';
  static const assessment = '/assessment';
  static const organizations = '/organizations';
  static const profile = '/profile';
  static const profileEdit = '/profile/edit';
  static const events = '/events';
  static const faqs = '/faqs';
  static const skills = '/skills';
  static const surveysAnswer = '/surveys/answer';
  static const genderDevelopment = '/assessment/gender-development';
  static const editGender = '/assessment/gender-development/edit';
  static const mentalHealth = '/assessment/mental-health';
  static const lusogIsip = '/assessment/mental-health/lusog-isip';
  static const emotionTracker = '/assessment/mental-health/emotion-tracker';
  static const addEmotion = '/assessment/mental-health/add-emotion';
  static const psychometric = '/assessment/psychometric';
  static const twentyStatements = '/assessment/psychometric/twenty-statements';
  static const personalShield = '/assessment/psychometric/personal-shield';
  static const slaveOfSocials = '/assessment/psychometric/slave-of-socials';
  static const toleranceTest = '/assessment/psychometric/tolerance-test';
  static const selfIdentification = '/assessment/self-identification';
  static const selfIdentificationCategory =
      '/assessment/self-identification/category';
  static const selfIdentificationAnswer =
      '/assessment/self-identification/answer';
  static const selfIdentificationViewAnswer =
      '/assessment/self-identification/view-answer';
  static const selfIdentificationAnsweredCategories =
      '/assessment/self-identification/answered-categories';
  static const skillsLeaderboard = '/skills/leaderboard';
  static const quizResult = '/skills/quiz-result';
  static const subskillResult = '/skills/subskill-result';
  static const projects = '/projects';

  static String organizationDetail(String orgId) => '/organizations/$orgId';
  static String projectDetail(String projectId) => '$projects/$projectId';
  static String skillDetail(String skillId) => '/skills/$skillId';
  static String subskillDetail(String skillId, String subskillId) =>
      '/skills/$skillId/subskills/$subskillId';
  static String subskillQuiz(String skillId, String subskillId) =>
      '/skills/$skillId/subskills/$subskillId/quiz';
  static String skillLeaderboard(String skillId) =>
      '/skills/$skillId/leaderboard';
  static String emotionalReport(String monthYear) =>
      '/assessment/mental-health/report/$monthYear';
  static String selfIdentificationAnsweredQuestions(String category) =>
      '/assessment/self-identification/answered-questions/$category';
}
