$content = Get-Content 'c:\Users\paolo\Documents\GitHub\Youth-Connect\lib\screens\login_screen.dart' -Raw -Encoding UTF8
$pairs = @(
  @('SubmittesSubskillResultScreen', 'SubmittedSubskillResultPage')
  @('ViewSelfIdentificationAnswerScreen', 'ViewSelfIdentificationAnswersPage')
  @('AllFAQsScreen', 'AllFaqsPage')
  @('NewSelfIdentificationScreen', 'PsychometricHubPage')
  @('UserProfileScreen', 'ProfilePage')
  @('AddEmotionEntry', 'AddEmotionEntryPage')
  @('\bLusogIsip\b', 'LusogIsipPage')
)
foreach ($p in $pairs) {
  if ($p[0] -match '\\b') { $content = [regex]::Replace($content, $p[0], $p[1]) }
  else { $content = $content.Replace($p[0], $p[1]) }
}
Write-Output ('pairs: ' + [regex]::Match($content, 'class \w+').Value)
$content = [regex]::Replace($content, '\b([A-Za-z_]\w*)Screen\b', '${1}Page')
Write-Output ('screen: ' + [regex]::Match($content, 'class \w+').Value)
