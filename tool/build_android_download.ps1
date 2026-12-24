# Builds the Android app and puts it where the website serves it:
# web/downloads/fitness-pro.apk, behind the "Download for Android" button.
#
#   powershell -ExecutionPolicy Bypass -File tool/build_android_download.ps1 -ApiBaseUrl https://api.example.com
#
# -ApiBaseUrl is the backend the installed app will talk to. Leave it out and
# the app keeps its development default (10.0.2.2:8080), which only an
# Android emulator on this PC can reach; real phones need the live server.
param([string]$ApiBaseUrl = '')

$ErrorActionPreference = 'Stop'
Push-Location (Split-Path -Parent $PSScriptRoot)
try {
  $flutterArgs = @('build', 'apk', '--release')
  if ($ApiBaseUrl) { $flutterArgs += "--dart-define=API_BASE_URL=$ApiBaseUrl" }
  & flutter @flutterArgs
  if ($LASTEXITCODE -ne 0) { throw 'flutter build apk failed' }

  New-Item -ItemType Directory -Force 'web/downloads' | Out-Null
  Copy-Item 'build/app/outputs/flutter-apk/app-release.apk' 'web/downloads/fitness-pro.apk' -Force
  Write-Host 'Copied to web/downloads/fitness-pro.apk. Run flutter build web to ship it with the site.'
}
finally {
  Pop-Location
}
