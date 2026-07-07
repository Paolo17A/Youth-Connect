/// Firestore collection paths, subcollection paths, document IDs, and field names.
abstract final class FirestoreCollections {
  FirestoreCollections._();

  static const users = 'users';
  static const orgs = 'orgs';
  static const projects = 'projects';
  static const surveys = 'surveys';
  static const faqs = 'faqs';
}

/// Firebase Storage root paths.
abstract final class StoragePaths {
  StoragePaths._();

  static const profilePics = 'profilePics';
  static const shieldEntries = 'shieldEntries';
}

/// Active user document schema version.
abstract final class UserSchemaVersions {
  UserSchemaVersions._();

  static const current = 2;
}

/// `users/{uid}` document fields.
abstract final class UserFields {
  UserFields._();

  static const schemaVersion = 'schemaVersion';
  static const accountInitialized = 'accountInitialized';
  static const userType = 'userType';
  static const username = 'username';
  static const email = 'email';
  static const firstName = 'firstName';
  static const middleName = 'middleName';
  static const lastName = 'lastName';
  static const birthday = 'birthday';
  static const gender = 'gender';
  static const civilStatus = 'civilStatus';
  static const city = 'city';
  static const school = 'school';
  static const organization = 'organization';
  static const categoryGeneral = 'categoryGeneral';
  static const categorySpecific = 'categorySpecific';
  static const orgPosition = 'orgPosition';
  static const profileImageURL = 'profileImageURL';
  static const dateEmailVerificationSent = 'dateEmailVerificationSent';

  // Legacy monolith fields (schema v1)
  static const genderDevelopment = 'genderDevelopment';
  static const emotionTracker = 'emotionTracker';
  static const selfIdentification = 'selfIdentification';
  static const skillsDeveloped = 'skillsDeveloped';
  static const surveyAnswers = 'surveyAnswers';
  static const toleranceTest = 'toleranceTest';
  static const slaveOfSocials = 'slaveOfSocials';
  static const twentyStatements = 'twentyStatements';
  static const personalShield = 'personalShield';
  static const hasTwentyStatementsBadge = 'hasTwentyStatementsBadge';
  static const hasPersonalShieldBadge = 'hasPersonalShieldBadge';
}

/// Stored values for [UserFields.userType].
abstract final class UserTypes {
  UserTypes._();

  static const client = 'CLIENT';
  static const admin = 'ADMIN';
  static const orgHead = 'ORG HEAD';
}

/// Subcollections under `users/{uid}`.
abstract final class UserSubcollections {
  UserSubcollections._();

  static const assessments = 'assessments';
  static const skills = 'skills';
  static const surveys = 'surveys';
}

/// Document IDs under `users/{uid}/assessments`.
abstract final class UserAssessmentDocs {
  UserAssessmentDocs._();

  static const genderDevelopment = 'gender_development';
  static const emotionTracker = 'emotion_tracker';
  static const psychometric = 'psychometric';
  static const selfIdentification = 'self_identification';
}

/// Document IDs under `users/{uid}/skills`.
abstract final class UserSkillsDocs {
  UserSkillsDocs._();

  static const progress = 'progress';
}

/// Document IDs under `users/{uid}/surveys`.
abstract final class UserSurveyDocs {
  UserSurveyDocs._();

  static const answers = 'answers';
}

/// Fields inside the gender development assessment document.
abstract final class GenderDevelopmentFields {
  GenderDevelopmentFields._();

  static const genderIdentity = 'genderIdentity';
  static const genderExpression = 'genderExpression';
  static const biologicalSex = 'biologicalSex';
  static const sexAttract = 'sexAttract';
  static const romanceAttract = 'romanceAttract';
}

/// Axis keys used inside gender development sliders.
abstract final class GenderAxis {
  GenderAxis._();

  static const male = 'M';
  static const female = 'F';
}

/// Fields inside emotion tracker entries.
abstract final class EmotionTrackerFields {
  EmotionTrackerFields._();

  static const emotion = 'emotion';
  static const description = 'description';
  static const dateTime = 'dateTime';
  static const entries = 'entries';
}

/// Fields inside the psychometric assessment document.
abstract final class PsychometricFields {
  PsychometricFields._();

  static const toleranceTest = 'toleranceTest';
  static const slaveOfSocials = 'slaveOfSocials';
  static const twentyStatements = 'twentyStatements';
  static const personalShield = 'personalShield';
  static const hasTwentyStatementsBadge = 'hasTwentyStatementsBadge';
  static const hasPersonalShieldBadge = 'hasPersonalShieldBadge';
}

/// Fields inside psychometric test result maps (tolerance, socials, statements).
abstract final class PsychometricTestFields {
  PsychometricTestFields._();

  static const entries = 'entries';
  static const rating = 'rating';
}

/// Fields inside a personal shield entry.
abstract final class PersonalShieldFields {
  PersonalShieldFields._();

  static const imageURL = 'imageURL';
}

/// Fields inside self-identification answers.
abstract final class SelfIdentificationFields {
  SelfIdentificationFields._();

  static const answer = 'answer';
  static const dateAdded = 'dateAdded';
}

/// Fields inside skills progress subskill entries.
abstract final class SkillsProgressFields {
  SkillsProgressFields._();

  static const status = 'status';
  static const grade = 'grade';
  static const score = 'score';
  static const answers = 'answers';
  static const remarks = 'remarks';
  static const videoTitle = 'videoTitle';
  static const videoURL = 'videoURL';
  static const essayTitle = 'essayTitle';
  static const essayContent = 'essayContent';
}

/// Stored values for [SkillsProgressFields.status].
abstract final class SkillsProgressStatus {
  SkillsProgressStatus._();

  static const pending = 'PENDING';
  static const graded = 'GRADED';
}

/// `orgs/{orgId}` document fields.
abstract final class OrgFields {
  OrgFields._();

  static const name = 'name';
  static const nature = 'nature';
  static const contactDetails = 'contactDetails';
  static const intro = 'intro';
  static const socMed = 'socMed';
  static const logoURL = 'logoURL';
  static const coverURL = 'coverURL';
  static const members = 'members';
}

/// `projects/{projectId}` document fields.
abstract final class ProjectFields {
  ProjectFields._();

  static const title = 'title';
  static const content = 'content';
  static const dateAdded = 'dateAdded';
  static const projectDate = 'projectDate';
  static const projectDateEnd = 'projectDateEnd';
  static const imageURLs = 'imageURLs';
  static const participants = 'participants';
  static const organizer = 'organizer';
}

/// `surveys/{surveyId}` document fields.
abstract final class SurveyFields {
  SurveyFields._();

  static const dateAdded = 'dateAdded';
  static const questions = 'questions';
}

/// Fields inside survey question objects.
abstract final class SurveyQuestionFields {
  SurveyQuestionFields._();

  static const question = 'question';
  static const questionType = 'questionType';
}

/// Stored values for [SurveyQuestionFields.questionType].
abstract final class SurveyQuestionTypes {
  SurveyQuestionTypes._();

  static const essay = 'ESSAY';
}

/// `faqs/{faqId}` document fields.
abstract final class FaqFields {
  FaqFields._();

  static const question = 'question';
  static const answer = 'answer';
}

/// Appended to Firestore documents when mapping to in-memory maps.
abstract final class FirestoreMetaFields {
  FirestoreMetaFields._();

  static const id = 'id';
}
