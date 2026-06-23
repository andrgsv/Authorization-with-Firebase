$ErrorActionPreference = "Stop"

$settingsPath = Join-Path $PSScriptRoot "android\settings.gradle.kts"
$appGradlePath = Join-Path $PSScriptRoot "android\app\build.gradle.kts"

if (-not (Test-Path $settingsPath)) {
    throw "android\settings.gradle.kts was not found."
}

if (-not (Test-Path $appGradlePath)) {
    throw "android\app\build.gradle.kts was not found."
}

$settings = Get-Content $settingsPath -Raw

if ($settings -notmatch "com\.google\.gms\.google-services") {
    $settings = $settings -replace `
        'id\("com\.android\.application"\)\s+version\s+"([^"]+)"\s+apply false', `
        'id("com.android.application") version "$1" apply false' + "`r`n    " + 'id("com.google.gms.google-services") version "4.5.0" apply false'

    Set-Content -Path $settingsPath -Value $settings -Encoding UTF8
}

$appGradle = Get-Content $appGradlePath -Raw

if ($appGradle -notmatch "com\.google\.gms\.google-services") {
    $appGradle = $appGradle -replace `
        'plugins\s*\{', `
        'plugins {' + "`r`n    " + 'id("com.google.gms.google-services")'

    Set-Content -Path $appGradlePath -Value $appGradle -Encoding UTF8
}

Write-Host "Firebase Gradle configuration added."
