/// Central registry for bundled image asset paths.
abstract final class AppImages {
  AppImages._();

  static const String _root = 'assets/images';
  static const String _icons = '$_root/icons';
  static const String _emotions = '$_root/emotions';
  static const String _shield = '$_root/shield';
  static const String organizations = '$_root/Organizations';

  // Brand
  static const String ywdaLogo = '$_root/ywda_logo.png';

  // Icons — UI & navigation
  static const String design = '$_icons/Design.png';
  static const String blackBadge = '$_icons/blackBadge.png';
  static const String iconEdit = '$_icons/icon-edit.png';
  static const String android = '$_icons/android.png';

  // Icons — assessment hubs
  static const String genderBread = '$_icons/Gender Bread.png';
  static const String bread = '$_icons/Bread.png';
  static const String selfIdentification = '$_icons/Self Identification.png';
  static const String siBg = '$_icons/si_bg.jpg';
  static const String siBgPortrait = '$_icons/si_bg-portrait.jpg';
  static const String self = '$_icons/self.png';
  static const String mentalHealth = '$_icons/mh.png';
  static const String brain = '$_icons/brain.png';
  static const String lusogIsip = '$_icons/lusog-isip.png';
  static const String dohLogo = '$_icons/DOH-logo.png';

  // Icons — skills
  static const String iconsBrain = '$_icons/icons-brain.png';
  static const String iconsGender = '$_icons/icons-gender.png';
  static const String iconsHeart = '$_icons/icons-heart.png';
  static const String iconsRanking = '$_icons/icons-ranking.png';
  static const String iconsBeginner = '$_icons/icons-beginner.png';
  static const String iconsNovice = '$_icons/icons-novice.png';
  static const String iconsPro = '$_icons/icons-pro.png';
  static const String iconsLeadership = '$_icons/icons-leadership.png';
  static const String iconsCreativity = '$_icons/icons-creativity.png';
  static const String iconsCareer = '$_icons/icons-career.png';
  static const String iconsDigital = '$_icons/icons-digital.png';
  static const String iconsHealth = '$_icons/icons-health.png';
  static const String iconsEnvironmental = '$_icons/icons-environmental.png';

  // Emotions
  static const String emotionHappiness = '$_emotions/happiness.png';
  static const String emotionAnger = '$_emotions/anger.png';
  static const String emotionBored = '$_emotions/bored.png';
  static const String emotionIdk = '$_emotions/Idk what to feel.png';
  static const String emotionSadness = '$_emotions/sadness.png';
  static const String emotionStress = '$_emotions/stress.png';
  static const String emotionNull = '$_emotions/null.png';

  // Personal shield
  static const String shieldPersonal = '$_shield/PersonalShield.png';
  static const String shieldSomethingIDoWell = '$_shield/somethingIDoWell.png';
  static const String shieldGreatestStrength =
      '$_shield/myGreatestCharacterStrength.png';
  static const String shieldBestCompliment = '$_shield/bestCompliment.png';
  static const String shieldWorstFlaw = '$_shield/worstCharacterFlaw.png';
  static const String shieldWhatMakesMeUnique =
      '$_shield/whatMakesMeUnique.png';
  static const String shieldFavoritePeople = '$_shield/favoritePeople.png';

  /// Organization logo under [organizations].
  static String organizationLogo(String fileName) =>
      '$organizations/$fileName';

  /// Cloud asset for an emotional-tracker emotion code (HAPPY, ANGRY, etc.).
  static String emotionForCode(String emotion) {
    return switch (emotion) {
      'HAPPY' => emotionHappiness,
      'ANGRY' => emotionAnger,
      'BORED' => emotionBored,
      'IDK' => emotionIdk,
      'SAD' => emotionSadness,
      'STRESS' => emotionStress,
      _ => emotionNull,
    };
  }
}
