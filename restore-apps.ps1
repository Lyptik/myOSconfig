# 1. Define the path to your exported winget JSON file
$JsonPath = "$home\Desktop\my_installed_apps.json"

# Check if the backup file actually exists before proceeding
if (-not (Test-Path $JsonPath)) {
    Write-Error "Error: Backup file not found at $JsonPath. Please place your JSON file there or update the `$JsonPath` variable."
    exit
}

Write-Host "Reading backup file and preparing to install the latest versions..." -ForegroundColor Cyan

# 2. Parse the JSON file to extract the App IDs
$BackupData = Get-Content -Raw -Path $JsonPath | ConvertFromJson
$Apps = $BackupData.Sources.Packages

Write-Host "Found $($Apps.Count) apps to restore.`n" -ForegroundColor Green

# 3. Loop through each app and install the latest available version
foreach ($App in $Apps) {
    Write-Host "--------------------------------------------------" -ForegroundColor Gray
    Write-Host "Installing: $($App.PackageIdentifier)" -ForegroundColor Cyan
    
    # We omit the '--version' argument so winget automatically fetches the latest version.
    # '--accept-source-agreements' and '--accept-package-agreements' ensure a silent, automated install.
    winget install --id $($App.PackageIdentifier) --exact --accept-source-agreements --accept-package-agreements
}

Write-Host "`n--------------------------------------------------" -ForegroundColor Gray
Write-Host "App restoration process completed!" -ForegroundColor Green