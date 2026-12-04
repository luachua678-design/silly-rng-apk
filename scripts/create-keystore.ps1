$ErrorActionPreference = "Stop"
Write-Host "Dang tao file release.keystore cho Silly RNG (com.sillyrng.game)..."
keytool -genkey -v -keystore release.keystore -alias "sillyrng-release" -keyalg RSA -keysize 2048 -validity 10000
$bytes = [System.IO.File]::ReadAllBytes("release.keystore")
$b64 = [Convert]::ToBase64String($bytes)
Set-Content -Path "keystore_base64.txt" -Value $b64
Write-Host "Hoan tat! Hay copy noi dung file keystore_base64.txt vao GitHub Secret ANDROID_KEYSTORE_BASE64."
