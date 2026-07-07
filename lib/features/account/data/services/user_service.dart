import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ywda/core/data/firestore_schema.dart';
import 'package:ywda/core/data/json_converters.dart';

/// Reads/writes user data using split subcollections (schema v2) with legacy
/// monolith fallback during transition.
class UserService {
  UserService(this._firestore);

  final FirebaseFirestore _firestore;

  DocumentReference<Map<String, dynamic>> _user(String uid) =>
      _firestore.collection(FirestoreCollections.users).doc(uid);

  CollectionReference<Map<String, dynamic>> _assessments(String uid) =>
      _user(uid).collection(UserSubcollections.assessments);

  DocumentReference<Map<String, dynamic>> _skillsProgress(String uid) =>
      _user(uid)
          .collection(UserSubcollections.skills)
          .doc(UserSkillsDocs.progress);

  DocumentReference<Map<String, dynamic>> _surveyAnswers(String uid) =>
      _user(uid)
          .collection(UserSubcollections.surveys)
          .doc(UserSurveyDocs.answers);

  Future<bool> usesSubcollections(String uid) async {
    final profile = await _user(uid).get();
    return profile.data()?[UserFields.schemaVersion] == UserSchemaVersions.current;
  }

  Future<Map<String, dynamic>> getProfile(String uid) async {
    final doc = await _user(uid).get();
    return Map<String, dynamic>.from(doc.data() ?? {});
  }

  Future<void> createProfile(String uid, Map<String, dynamic> profileData) async {
    final batch = _firestore.batch();
    final userRef = _user(uid);
    final data = stripNullFields(profileData);

    batch.set(
      userRef,
      {
        ...data,
        UserFields.schemaVersion: UserSchemaVersions.current,
      },
      SetOptions(merge: true),
    );

    batch.set(
      _assessments(uid).doc(UserAssessmentDocs.genderDevelopment),
      emptyGenderDevelopment(),
      SetOptions(merge: true),
    );
    batch.set(
      _assessments(uid).doc(UserAssessmentDocs.emotionTracker),
      <String, dynamic>{},
      SetOptions(merge: true),
    );
    batch.set(
      _assessments(uid).doc(UserAssessmentDocs.psychometric),
      emptyPsychometric(),
      SetOptions(merge: true),
    );
    batch.set(
      _assessments(uid).doc(UserAssessmentDocs.selfIdentification),
      <String, dynamic>{},
      SetOptions(merge: true),
    );
    batch.set(
      _skillsProgress(uid),
      <String, dynamic>{},
      SetOptions(merge: true),
    );
    batch.set(
      _surveyAnswers(uid),
      <String, dynamic>{},
      SetOptions(merge: true),
    );

    await batch.commit();
  }

  Future<void> ensureAssessmentSubcollections(String uid) async {
    final batch = _firestore.batch();

    batch.set(
      _assessments(uid).doc(UserAssessmentDocs.genderDevelopment),
      emptyGenderDevelopment(),
      SetOptions(merge: true),
    );
    batch.set(
      _assessments(uid).doc(UserAssessmentDocs.emotionTracker),
      <String, dynamic>{},
      SetOptions(merge: true),
    );
    batch.set(
      _assessments(uid).doc(UserAssessmentDocs.psychometric),
      emptyPsychometric(),
      SetOptions(merge: true),
    );
    batch.set(
      _assessments(uid).doc(UserAssessmentDocs.selfIdentification),
      <String, dynamic>{},
      SetOptions(merge: true),
    );
    batch.set(
      _skillsProgress(uid),
      <String, dynamic>{},
      SetOptions(merge: true),
    );
    batch.set(
      _surveyAnswers(uid),
      <String, dynamic>{},
      SetOptions(merge: true),
    );

    await batch.commit();
  }

  Future<void> updateProfile(String uid, Map<String, dynamic> data) async {
    final patch = stripNullFields(data);
    if (patch.isEmpty) return;
    await _user(uid).set(patch, SetOptions(merge: true));
  }

  Future<Map<String, dynamic>> getGenderDevelopment(String uid) =>
      _readAssessment(
        uid,
        UserAssessmentDocs.genderDevelopment,
        UserFields.genderDevelopment,
        emptyGenderDevelopment(),
      );

  Future<void> setGenderDevelopment(String uid, Map<String, dynamic> data) =>
      _writeAssessment(uid, UserAssessmentDocs.genderDevelopment, data);

  Future<Map<String, dynamic>> getEmotionTracker(String uid) => _readAssessment(
        uid,
        UserAssessmentDocs.emotionTracker,
        UserFields.emotionTracker,
        <String, dynamic>{},
      );

  Future<void> setEmotionTracker(String uid, Map<String, dynamic> data) =>
      _writeAssessment(uid, UserAssessmentDocs.emotionTracker, data);

  Future<Map<String, dynamic>> getPsychometric(String uid) async {
    if (await usesSubcollections(uid)) {
      final doc =
          await _assessments(uid).doc(UserAssessmentDocs.psychometric).get();
      return Map<String, dynamic>.from(doc.data() ?? emptyPsychometric());
    }
    final profile = await getProfile(uid);
    return {
      PsychometricFields.toleranceTest: profile[PsychometricFields.toleranceTest] ??
          emptyPsychometricTest(),
      PsychometricFields.slaveOfSocials:
          profile[PsychometricFields.slaveOfSocials] ?? emptyPsychometricTest(),
      PsychometricFields.twentyStatements:
          profile[PsychometricFields.twentyStatements] ?? emptyPsychometricTest(),
      PsychometricFields.personalShield:
          profile[PsychometricFields.personalShield] ?? <String, dynamic>{},
      PsychometricFields.hasTwentyStatementsBadge:
          profile[PsychometricFields.hasTwentyStatementsBadge] ?? false,
      PsychometricFields.hasPersonalShieldBadge:
          profile[PsychometricFields.hasPersonalShieldBadge] ?? false,
    };
  }

  Future<void> setPsychometric(String uid, Map<String, dynamic> data) =>
      _writeAssessment(uid, UserAssessmentDocs.psychometric, data);

  Future<void> updatePsychometricFields(
    String uid,
    Map<String, dynamic> fields,
  ) async {
    final current = await getPsychometric(uid);
    await setPsychometric(uid, {...current, ...fields});
  }

  Future<Map<String, dynamic>> getSelfIdentification(String uid) =>
      _readAssessment(
        uid,
        UserAssessmentDocs.selfIdentification,
        UserFields.selfIdentification,
        {},
      );

  Future<void> setSelfIdentification(String uid, Map<String, dynamic> data) =>
      _writeAssessment(uid, UserAssessmentDocs.selfIdentification, data);

  Future<Map<String, dynamic>> getSkillsProgress(String uid) async {
    if (await usesSubcollections(uid)) {
      final doc = await _skillsProgress(uid).get();
      return Map<String, dynamic>.from(doc.data() ?? {});
    }
    final profile = await getProfile(uid);
    final legacy = profile[UserFields.skillsDeveloped];
    if (legacy is Map) return Map<String, dynamic>.from(legacy);
    return {};
  }

  Future<void> setSkillsProgress(String uid, Map<String, dynamic> data) async {
    await _skillsProgress(uid).set(data, SetOptions(merge: true));
    await _user(uid).set(
      {UserFields.schemaVersion: UserSchemaVersions.current},
      SetOptions(merge: true),
    );
  }

  Future<Map<String, dynamic>> getSurveyAnswers(String uid) async {
    if (await usesSubcollections(uid)) {
      final doc = await _surveyAnswers(uid).get();
      return Map<String, dynamic>.from(doc.data() ?? {});
    }
    final profile = await getProfile(uid);
    final legacy = profile[UserFields.surveyAnswers];
    if (legacy is Map) return Map<String, dynamic>.from(legacy);
    return {};
  }

  Future<void> setSurveyAnswers(String uid, Map<String, dynamic> data) async {
    await _surveyAnswers(uid).set(data, SetOptions(merge: true));
    await _user(uid).set(
      {UserFields.schemaVersion: UserSchemaVersions.current},
      SetOptions(merge: true),
    );
  }

  Future<bool> usernameExists(String username) async {
    final query = await _firestore
        .collection(FirestoreCollections.users)
        .where(UserFields.username, isEqualTo: username)
        .get();
    return query.docs.isNotEmpty;
  }

  Future<bool> emailExists(String email) async {
    final query = await _firestore
        .collection(FirestoreCollections.users)
        .where(UserFields.email, isEqualTo: email)
        .get();
    return query.docs.isNotEmpty;
  }

  Future<void> ensureUserType(String uid, String userType) async {
    final profile = await getProfile(uid);
    if (!profile.containsKey(UserFields.userType)) {
      await updateProfile(uid, {UserFields.userType: userType});
    }
  }

  Future<void> updateDateEmailVerificationSent(String uid) async {
    await updateProfile(uid, {
      UserFields.dateEmailVerificationSent: DateTime.now(),
    });
  }

  Future<List<Map<String, dynamic>>> getClientUsersWithSkills() async {
    final snapshot = await _firestore
        .collection(FirestoreCollections.users)
        .where(UserFields.userType, isEqualTo: UserTypes.client)
        .get();
    return snapshot.docs
        .map((doc) => {FirestoreMetaFields.id: doc.id, ...doc.data()})
        .toList();
  }

  Future<Map<String, dynamic>> _readAssessment(
    String uid,
    String docId,
    String legacyField,
    Map<String, dynamic> defaultValue,
  ) async {
    if (await usesSubcollections(uid)) {
      final doc = await _assessments(uid).doc(docId).get();
      return Map<String, dynamic>.from(doc.data() ?? defaultValue);
    }
    final profile = await getProfile(uid);
    final legacy = profile[legacyField];
    if (legacy is Map) return Map<String, dynamic>.from(legacy);
    return defaultValue;
  }

  Future<void> _writeAssessment(
    String uid,
    String docId,
    Map<String, dynamic> data,
  ) async {
    await _assessments(uid).doc(docId).set(data, SetOptions(merge: true));
    await _user(uid).set(
      {UserFields.schemaVersion: UserSchemaVersions.current},
      SetOptions(merge: true),
    );
  }

  static Map<String, dynamic> emptyGenderDevelopment() => {
        GenderDevelopmentFields.genderIdentity: {
          GenderAxis.male: 0,
          GenderAxis.female: 0,
        },
        GenderDevelopmentFields.genderExpression: {
          GenderAxis.male: 0,
          GenderAxis.female: 0,
        },
        GenderDevelopmentFields.biologicalSex: {
          GenderAxis.male: 0,
          GenderAxis.female: 0,
        },
        GenderDevelopmentFields.sexAttract: {
          GenderAxis.male: 0,
          GenderAxis.female: 0,
        },
        GenderDevelopmentFields.romanceAttract: {
          GenderAxis.male: 0,
          GenderAxis.female: 0,
        },
      };

  static Map<String, dynamic> emptyPsychometricTest() => {
        PsychometricTestFields.entries: <dynamic>[],
        PsychometricTestFields.rating: '',
      };

  static Map<String, dynamic> emptyPsychometric() => {
        PsychometricFields.toleranceTest: emptyPsychometricTest(),
        PsychometricFields.slaveOfSocials: emptyPsychometricTest(),
        PsychometricFields.twentyStatements: emptyPsychometricTest(),
        PsychometricFields.personalShield: <String, dynamic>{},
        PsychometricFields.hasTwentyStatementsBadge: false,
        PsychometricFields.hasPersonalShieldBadge: false,
      };
}
