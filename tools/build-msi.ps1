param(
    [ValidateSet('x64')][string]$Platform = 'x64'
)

$ErrorActionPreference = 'Stop'

function Assert-Command {
    param([string]$Name)
    if (-not (Get-Command $Name -ErrorAction SilentlyContinue)) {
        throw "Required tool '$Name' was not found in PATH. Install WiX Toolset and ensure $Name is available."
    }
}

Assert-Command -Name 'candle.exe'
Assert-Command -Name 'light.exe'

$repoRoot = Resolve-Path "$PSScriptRoot/.."
$distRoot = Join-Path $repoRoot 'dist'
$binaryPath = Join-Path $distRoot "smtp2graph-win-$Platform.exe"

if (-not (Test-Path $binaryPath)) {
    throw "Could not find $binaryPath. Run 'npm run build-binaries' on Windows to produce the executable first."
}

$workDir = Join-Path $distRoot 'msi'
New-Item -ItemType Directory -Force -Path $workDir | Out-Null

$packageJson = Get-Content (Join-Path $repoRoot 'package.json') -Raw | ConvertFrom-Json
$version = $packageJson.version
$manufacturer = $packageJson.author

$wxsFile = Join-Path $repoRoot 'tools/msi/smtp2graph.wxs'
$iconPath = Join-Path $repoRoot 'tools/SMTP2Graph.ico'
$configExamplePath = Join-Path $repoRoot 'config.example.yml'
$licensePath = Join-Path $repoRoot 'LICENSE'
$readmePath = Join-Path $repoRoot 'readme.md'

$candleArgs = @(
    "-dProductVersion=$version",
    "-dManufacturer=$manufacturer",
    "-dBinaryPath=$binaryPath",
    "-dConfigExamplePath=$configExamplePath",
    "-dLicensePath=$licensePath",
    "-dReadmePath=$readmePath",
    "-dIconPath=$iconPath",
    '-o', (Join-Path $workDir 'smtp2graph.wixobj'),
    $wxsFile
)

Write-Host "Compiling WiX sources..."
candle.exe @candleArgs

$msiName = "smtp2graph-$version-$Platform.msi"
$msiPath = Join-Path $distRoot $msiName

$lightArgs = @(
    '-ext', 'WixUIExtension',
    '-ext', 'WixUtilExtension',
    '-o', $msiPath,
    (Join-Path $workDir 'smtp2graph.wixobj')
)

Write-Host "Linking MSI..."
light.exe @lightArgs

Write-Host "MSI created at $msiPath"
