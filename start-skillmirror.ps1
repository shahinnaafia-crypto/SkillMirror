# SkillMirror Quick Launcher (no passwords are saved to disk)
$ErrorActionPreference = "Stop"

$javaExe = "C:\Program Files\Java\jdk-17\bin\java.exe"
$mysqlExe = "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"
$mvnBin = "$env:USERPROFILE\tools\apache-maven-3.9.16\bin"
$projectDir = "C:\Users\shahin\.gemini\antigravity\scratch\skillmirror"
$jarPath = "$projectDir\target\skillmirror-1.0.0.jar"

$env:JAVA_HOME = "C:\Program Files\Java\jdk-17"

Write-Host ""
Write-Host "=== SkillMirror Launcher ===" -ForegroundColor Cyan

$dbUser = Read-Host "MySQL username (press Enter for root)"
if ([string]::IsNullOrWhiteSpace($dbUser)) {
    $dbUser = "root"
}

$securePwd = Read-Host "MySQL password for '$dbUser'" -AsSecureString
$bstr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($securePwd)
try {
    $dbPass = [Runtime.InteropServices.Marshal]::PtrToStringAuto($bstr)
} finally {
    [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstr)
}

Write-Host "Checking MySQL and creating databases if needed..." -ForegroundColor Yellow
$sql = "CREATE DATABASE IF NOT EXISTS skillmirror_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci; CREATE DATABASE IF NOT EXISTS skillmirror_test CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
$env:MYSQL_PWD = $dbPass
try {
    & $mysqlExe -u $dbUser -e $sql
    if ($LASTEXITCODE -ne 0) {
        Write-Host "ERROR: MySQL rejected that username/password." -ForegroundColor Red
        exit 1
    }
} finally {
    Remove-Item Env:MYSQL_PWD -ErrorAction SilentlyContinue
}

$env:DB_USERNAME = $dbUser
$env:DB_PASSWORD = $dbPass

Set-Location $projectDir

if (-not (Test-Path $jarPath)) {
    Write-Host "Building SkillMirror JAR..." -ForegroundColor Yellow
    & "$mvnBin\mvn.cmd" package "-DskipTests"
    if ($LASTEXITCODE -ne 0) {
        Write-Host "ERROR: Maven build failed." -ForegroundColor Red
        exit 1
    }
}

Write-Host ""
Write-Host "Starting SkillMirror on http://localhost:8080 ..." -ForegroundColor Green
Write-Host "(Wait for 'Started SkillMirrorApplication', then refresh http://localhost:8080)" -ForegroundColor Gray
Write-Host "(Keep this window open. Press Ctrl+C to stop.)" -ForegroundColor Gray
Write-Host ""

& $javaExe -jar $jarPath
