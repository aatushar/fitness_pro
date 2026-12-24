# Renders the member app screens for the website's app section into
# assets/images/app/ (English and Bangla), in the app's own font.
#
#   powershell -ExecutionPolicy Bypass -File tool/screenshots/make_screenshots.ps1
#
# First run downloads Inter, the font the app gets from Google Fonts, into
# build/screenshot_fonts/ and checks each file against the hash google_fonts
# expects. Run again whenever a member screen changes.

$ErrorActionPreference = 'Stop'
Push-Location (Split-Path -Parent (Split-Path -Parent $PSScriptRoot))
try {
  # Weight => file hash, from google_fonts' Inter entry.
  $inter = [ordered]@{
    400 = 'ecdb53099b1a68cd24c6900ea5beeafec81bd3c8cb9d0f3c51b9986583ba3982'
    500 = '492dec3bc33255f9d81bd5fb18704ad72f96f9b9318e4171bc9f9be9dd4bf44b'
    600 = 'd7ba633bab7f40576e539a7e934a1301d7618dceea59c743de477c2c493462fc'
    700 = 'b7e339223d56e8c4210c86f1ba87b3d43d6c47e03956ea56f0a7a938ae61b2a3'
    800 = '06fb8b97ad04af6b7fa9f2fb17d3763d28f6694f777f33dcf147e84c55a4e81a'
  }
  $dir = 'build/screenshot_fonts'
  New-Item -ItemType Directory -Force $dir | Out-Null
  foreach ($weight in $inter.Keys) {
    $hash = $inter[$weight]
    $file = Join-Path $dir "inter_$weight.ttf"
    if (-not (Test-Path $file)) {
      Invoke-WebRequest -UseBasicParsing "https://fonts.gstatic.com/s/a/$hash.ttf" -OutFile $file
    }
    $actual = (Get-FileHash $file -Algorithm SHA256).Hash.ToLower()
    if ($actual -ne $hash) {
      Remove-Item $file
      throw "inter_$weight.ttf does not match its expected hash; deleted it, run again."
    }
  }

  & flutter test tool/screenshots/app_screenshots_test.dart
  if ($LASTEXITCODE -ne 0) { throw 'Rendering the screenshots failed' }
}
finally {
  Pop-Location
}
