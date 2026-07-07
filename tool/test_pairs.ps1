$s = 'class LoginScreen extends StatefulWidget'
$tests = @(
  @('SubmittesSubskillResultScreen', 'SubmittedSubskillResultPage')
  @('ViewSelfIdentificationAnswerScreen', 'ViewSelfIdentificationAnswersPage')
  @('AllFAQsScreen', 'AllFaqsPage')
  @('NewSelfIdentificationScreen', 'PsychometricHubPage')
  @('UserProfileScreen', 'ProfilePage')
  @('AddEmotionEntry', 'AddEmotionEntryPage')
)
foreach ($p in $tests) {
  $r = $s.Replace($p[0], $p[1])
  if ($r -ne $s) { Write-Output "$($p[0]) CHANGED to $r" }
}
$r2 = [regex]::Replace($s, '\bLusogIsip\b', 'LusogIsipPage')
Write-Output "lusog: $r2"
