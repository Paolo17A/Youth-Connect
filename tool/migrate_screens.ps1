$ErrorActionPreference = 'Stop'
$root = 'c:\Users\paolo\Documents\GitHub\Youth-Connect'
$lib = Join-Path $root 'lib'
$screensDir = Join-Path $lib 'screens'
$widgetsSrc = Join-Path $lib 'widgets'
$widgetsDest = Join-Path $lib 'features\shared\presentation\widgets'

$migrations = [ordered]@{
  'welcome_screen.dart' = 'features/onboarding/presentation/pages/welcome_page.dart'
  'login_screen.dart' = 'features/auth/presentation/pages/login_page.dart'
  'sign_up_screen.dart' = 'features/auth/presentation/pages/sign_up_page.dart'
  'forgot_password_screen.dart' = 'features/auth/presentation/pages/forgot_password_page.dart'
  'register_screen.dart' = 'features/account/presentation/pages/register_page.dart'
  'register_second_page_screen.dart' = 'features/account/presentation/pages/register_second_page.dart'
  'user_profile.dart' = 'features/account/presentation/pages/profile_page.dart'
  'edit_profile_screen.dart' = 'features/account/presentation/pages/edit_profile_page.dart'
  'home_screen.dart' = 'features/projects/presentation/pages/home_page.dart'
  'all_projects_screen.dart' = 'features/projects/presentation/pages/all_projects_page.dart'
  'view_announcement_screen.dart' = 'features/projects/presentation/pages/view_announcement_page.dart'
  'self_assessment_screen.dart' = 'features/assessments/presentation/pages/hub/self_assessment_page.dart'
  'gender_development_screen.dart' = 'features/assessments/presentation/pages/gender_development/gender_development_page.dart'
  'edit_gender_screen.dart' = 'features/assessments/presentation/pages/gender_development/edit_gender_page.dart'
  'mental_health_screen.dart' = 'features/assessments/presentation/pages/mental_health/mental_health_page.dart'
  'lusog_isip_screen.dart' = 'features/assessments/presentation/pages/mental_health/lusog_isip_page.dart'
  'emotional_tracker_screen.dart' = 'features/assessments/presentation/pages/mental_health/emotional_tracker_page.dart'
  'add_emotion_entry_screen.dart' = 'features/assessments/presentation/pages/mental_health/add_emotion_entry_page.dart'
  'monthly_emotional_tracker_report_screen.dart' = 'features/assessments/presentation/pages/mental_health/monthly_emotional_tracker_report_page.dart'
  'new_self_identification_screen.dart' = 'features/assessments/presentation/pages/psychometric/psychometric_hub_page.dart'
  'twenty_statements_screen.dart' = 'features/assessments/presentation/pages/psychometric/twenty_statements_page.dart'
  'personal_shield_screen.dart' = 'features/assessments/presentation/pages/psychometric/personal_shield_page.dart'
  'slave_of_socials_screen.dart' = 'features/assessments/presentation/pages/psychometric/slave_of_socials_page.dart'
  'tolerance_test_screen.dart' = 'features/assessments/presentation/pages/psychometric/tolerance_test_page.dart'
  'self_identification_screen.dart' = 'features/assessments/presentation/pages/self_identification/self_identification_page.dart'
  'self_identification_category_screen.dart' = 'features/assessments/presentation/pages/self_identification/self_identification_category_page.dart'
  'answer_self_identification_screen.dart' = 'features/assessments/presentation/pages/self_identification/answer_self_identification_page.dart'
  'view_self_identification_answers_screen.dart' = 'features/assessments/presentation/pages/self_identification/view_self_identification_answers_page.dart'
  'self_identification_answered_categories_screen.dart' = 'features/assessments/presentation/pages/self_identification/self_identification_answered_categories_page.dart'
  'self_identification_answered_questions_screen.dart' = 'features/assessments/presentation/pages/self_identification/self_identification_answered_questions_page.dart'
  'skills_development_screen.dart' = 'features/skills/presentation/pages/skills_development_page.dart'
  'selected_skill_screen.dart' = 'features/skills/presentation/pages/selected_skill_page.dart'
  'selected_subskill_screen.dart' = 'features/skills/presentation/pages/selected_subskill_page.dart'
  'answer_quiz_screen.dart' = 'features/skills/presentation/pages/answer_quiz_page.dart'
  'submitted_quiz_result_screen.dart' = 'features/skills/presentation/pages/submitted_quiz_result_page.dart'
  'submitted_subskill_result_screen.dart' = 'features/skills/presentation/pages/submitted_subskill_result_page.dart'
  'skill_leaderboard_screen.dart' = 'features/skills/presentation/pages/skill_leaderboard_page.dart'
  'overall_leaderboard_screen.dart' = 'features/skills/presentation/pages/overall_leaderboard_page.dart'
  'answer_survey_screen.dart' = 'features/surveys/presentation/pages/answer_survey_page.dart'
  'all_faqs_screen.dart' = 'features/faqs/presentation/pages/all_faqs_page.dart'
}

$errors = [System.Collections.Generic.List[string]]::new()
$migratedCount = 0
$widgetsCopied = 0

function Transform-MigratedContent([string]$content) {
  $pairs = @(
    ,@('SubmittesSubskillResultScreen', 'SubmittedSubskillResultPage')
    ,@('ViewSelfIdentificationAnswerScreen', 'ViewSelfIdentificationAnswersPage')
    ,@('AllFAQsScreen', 'AllFaqsPage')
    ,@('NewSelfIdentificationScreen', 'PsychometricHubPage')
    ,@('UserProfileScreen', 'ProfilePage')
    ,@('AddEmotionEntryPage', 'AddEmotionEntryPage')
    ,@('AddEmotionEntry', 'AddEmotionEntryPage')
    ,@('\bLusogIsip\b', 'LusogIsipPage')
  )
  foreach ($p in $pairs) {
    if ($p[0] -match '\\b') {
      $content = [regex]::Replace($content, $p[0], $p[1])
    } else {
      $content = $content.Replace($p[0], $p[1])
    }
  }
  $content = [regex]::Replace($content, '\b([A-Za-z_]\w*)Screen\b', '${1}Page')
  $content = [regex]::Replace($content, '\b(_?[A-Za-z_]\w*)ScreenState\b', '${1}PageState')

  $content = $content -replace "import 'package:ywda/widgets/app_bottom_navbar_widget\.dart';\r?\n?", ''
  $content = $content -replace "import '\.\./widgets/app_bottom_navbar_widget\.dart';\r?\n?", ''
  $content = $content -replace "import 'package:ywda/widgets/app_drawer_widget\.dart';", "import 'package:ywda/features/shared/presentation/widgets/app_drawer.dart';"
  $content = $content -replace "import 'package:ywda/widgets/custom_textfield_widget\.dart';", "import 'package:ywda/features/shared/presentation/widgets/custom_text_field.dart';"
  $content = [regex]::Replace($content, "import 'package:ywda/widgets/([^']+)';", { param($m) "import 'package:ywda/features/shared/presentation/widgets/$($m.Groups[1].Value)';" })

  $content = $content.Replace('appDrawer(context)', 'const AppDrawer()')
  $content = [regex]::Replace($content, '^\s*bottomNavigationBar:.*\r?\n', '', 'Multiline')

  foreach ($entry in $migrations.GetEnumerator()) {
    $srcFile = $entry.Key
    $destRel = $entry.Value
    $content = $content.Replace("package:ywda/screens/$srcFile", "package:ywda/$destRel")
  }

  $routeMap = [ordered]@{
    "Navigator.popUntil(context, ModalRoute.withName('/home'))" = "context.go('/home')"
    "Navigator.popUntil(context, ModalRoute.withName('/skills'))" = "context.go('/skills')"
    "Navigator.popAndPushNamed(context, '/assessment')" = "context.go('/assessment')"
    "Navigator.pushReplacementNamed(context, '/login')" = "context.go('/login')"
    "Navigator.pushReplacementNamed(context, '/skills')" = "context.go('/skills')"
    "Navigator.pushNamed(context, '/home')" = "context.go('/home')"
    "Navigator.pushNamed(context, '/login')" = "context.go('/login')"
    "Navigator.pushNamed(context, '/assessment')" = "context.go('/assessment')"
    "Navigator.pushNamed(context, '/organization')" = "context.go('/organizations')"
    "Navigator.pushNamed(context, '/profile')" = "context.go('/profile')"
    "Navigator.pushNamed(context, '/faqs')" = "context.go('/faqs')"
    "Navigator.pushNamed(context, '/signup')" = "context.go('/signup')"
    "Navigator.pushNamed(context, '/forgot')" = "context.go('/forgot-password')"
    "Navigator.pushNamed(context, '/edit')" = "context.push('/profile/edit')"
    "Navigator.pushNamed(context, '/events')" = "context.go('/events')"
    "Navigator.pushNamed(context, '/skills')" = "context.go('/skills')"
    "Navigator.pushNamed(context, '/answerSurvey')" = "context.go('/surveys/answer')"
    "Navigator.pushNamed(context, '/mentalHealth')" = "context.go('/assessment/mental-health')"
    "Navigator.pushNamed(context, '/genderDevelopment')" = "context.go('/assessment/gender-development')"
    "Navigator.pushNamed(context, '/editGender')" = "context.go('/assessment/gender-development/edit')"
    "Navigator.pushNamed(context, '/lusogIsip')" = "context.go('/assessment/mental-health/lusog-isip')"
    "Navigator.pushNamed(context, '/emotionTracker')" = "context.go('/assessment/mental-health/emotion-tracker')"
    "Navigator.pushNamed(context, '/addEmotion')" = "context.go('/assessment/mental-health/add-emotion')"
    "Navigator.pushNamed(context, '/newSelfIdentification')" = "context.go('/assessment/psychometric')"
    "Navigator.pushNamed(context, '/twentyStatements')" = "context.go('/assessment/psychometric/twenty-statements')"
    "Navigator.pushNamed(context, '/personalShield')" = "context.go('/assessment/psychometric/personal-shield')"
    "Navigator.pushNamed(context, '/slaveOfSocials')" = "context.go('/assessment/psychometric/slave-of-socials')"
    "Navigator.pushNamed(context, '/toleranceTest')" = "context.go('/assessment/psychometric/tolerance-test')"
    "Navigator.pushNamed(context, '/selfIdentification')" = "context.go('/assessment/self-identification')"
    "Navigator.pushNamed(context, '/selfIdentificationCategory')" = "context.go('/assessment/self-identification/category')"
    "Navigator.pushNamed(context, '/overallLeaderboard')" = "context.go('/skills/leaderboard')"
  }
  foreach ($key in $routeMap.Keys) {
    $val = $routeMap[$key]
    $ofKey = $key -replace 'Navigator\.', 'Navigator.of(context).'
    $content = $content.Replace($ofKey, $val)
    $content = $content.Replace($key, $val)
  }

  $content = [regex]::Replace($content, 'Navigator\.(?:of\(context\)\.)?pushNamed\(\s*context,\s*''(/[^'']+)''\s*\)', {
    param($m)
    $route = $m.Groups[1].Value
    $map2 = @{
      '/home' = "context.go('/home')"
      '/login' = "context.go('/login')"
      '/genderDevelopment' = "context.go('/assessment/gender-development')"
      '/newSelfIdentification' = "context.go('/assessment/psychometric')"
      '/selfIdentification' = "context.go('/assessment/self-identification')"
    }
    if ($map2.ContainsKey($route)) { return $map2[$route] }
    return $m.Value
  })

  $content = [regex]::Replace($content, 'Navigator\.of\(context\)\.pushReplacementNamed\(\s*''([^'']+)''\s*\)', {
    param($m)
    $route = $m.Groups[1].Value
    $map3 = @{
      '/signup' = "context.go('/signup')"
      '/editGender' = "context.go('/assessment/gender-development/edit')"
      '/skills' = "context.go('/skills')"
      '/login' = "context.go('/login')"
    }
    if ($map3.ContainsKey($route)) { return $map3[$route] }
    return $m.Value
  })

  $content = [regex]::Replace($content, 'Navigator\.pushReplacementNamed\(\s*context,\s*''([^'']+)''\s*\)', {
    param($m)
    $route = $m.Groups[1].Value
    $map3 = @{
      '/signup' = "context.go('/signup')"
      '/editGender' = "context.go('/assessment/gender-development/edit')"
      '/skills' = "context.go('/skills')"
      '/login' = "context.go('/login')"
      '/selfIdentification' = "context.go('/assessment/self-identification')"
    }
    if ($map3.ContainsKey($route)) { return $map3[$route] }
    return $m.Value
  })

  $content = [regex]::Replace($content, 'Navigator\.of\(context\)\.pushNamed\(\s*''([^'']+)''\s*\)', {
    param($m)
    $route = $m.Groups[1].Value
    $map4 = @{
      '/forgot' = "context.go('/forgot-password')"
      '/signup' = "context.go('/signup')"
      '/login' = "context.go('/login')"
      '/edit' = "context.push('/profile/edit')"
      '/mentalHealth' = "context.go('/assessment/mental-health')"
      '/emotionTracker' = "context.go('/assessment/mental-health/emotion-tracker')"
      '/addEmotion' = "context.go('/assessment/mental-health/add-emotion')"
      '/lusogIsip' = "context.go('/assessment/mental-health/lusog-isip')"
      '/twentyStatements' = "context.go('/assessment/psychometric/twenty-statements')"
      '/personalShield' = "context.go('/assessment/psychometric/personal-shield')"
      '/slaveOfSocials' = "context.go('/assessment/psychometric/slave-of-socials')"
      '/toleranceTest' = "context.go('/assessment/psychometric/tolerance-test')"
    }
    if ($map4.ContainsKey($route)) { return $map4[$route] }
    return $m.Value
  })


  $content = [regex]::Replace($content, 'Navigator\.pushReplacementNamed\(\s*context,\s*''(/[^'']+)''\s*\)', {
    param($m)
    $route = $m.Groups[1].Value
    $map5 = @{
      '/selfIdentificationCategory' = "context.go('/assessment/self-identification/category')"
    }
    if ($map5.ContainsKey($route)) { return $map5[$route] }
    return $m.Value
  })
  if ($content -match 'context\.(go|push)\(' -and $content -notmatch "import 'package:go_router/go_router.dart'") {
    $content = "import 'package:go_router/go_router.dart';`r`n" + $content
  }

  return $content
}

if (Test-Path $widgetsSrc) {
  New-Item -ItemType Directory -Force -Path $widgetsDest | Out-Null
  Get-ChildItem $widgetsSrc -File | ForEach-Object {
    try {
      Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $widgetsDest $_.Name) -Force
      $script:widgetsCopied++
    } catch {
      $errors.Add("Widget copy failed: $($_.Name) - $_")
    }
  }
} else {
  $errors.Add('lib/widgets not found')
}

foreach ($entry in $migrations.GetEnumerator()) {
  $srcName = $entry.Key
  $destRel = $entry.Value
  $srcPath = Join-Path $screensDir $srcName
  $destPath = Join-Path $lib ($destRel -replace '/', '\')

  if (-not (Test-Path $srcPath)) {
    $errors.Add("Source missing: $srcName")
    continue
  }

  try {
    $destDir = Split-Path $destPath -Parent
    New-Item -ItemType Directory -Force -Path $destDir | Out-Null
    Copy-Item -LiteralPath $srcPath -Destination $destPath -Force
    $raw = Get-Content -LiteralPath $destPath -Raw -Encoding UTF8
    $transformed = Transform-MigratedContent $raw
    [System.IO.File]::WriteAllText($destPath, $transformed, [System.Text.UTF8Encoding]::new($false))
    $migratedCount++
  } catch {
    $errors.Add("Migrate failed: $srcName -> $destRel : $_")
  }
}

Write-Output "MIGRATED_COUNT=$migratedCount"
Write-Output "WIDGETS_COPIED=$widgetsCopied"
Write-Output "ERROR_COUNT=$($errors.Count)"
foreach ($e in $errors) { Write-Output "ERROR: $e" }
