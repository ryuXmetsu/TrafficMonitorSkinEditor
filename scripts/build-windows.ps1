param(
    [string]$OutputDirectory = (Join-Path $PSScriptRoot '../artifacts/TrafficMonitorSkinEditor-win-x64')
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio/Installer/vswhere.exe'
if (-not (Test-Path $vswhere)) { throw 'Install Visual Studio 2022 Build Tools with C++ and MFC.' }
$vs = & $vswhere -latest -products '*' -version '[17.0,18.0)' -requires Microsoft.Component.MSBuild Microsoft.VisualStudio.Component.VC.ATLMFC -property installationPath
if (-not $vs) { throw 'Visual Studio 2022 with MSBuild and C++ MFC is required.' }
$msbuild = Join-Path $vs 'MSBuild/Current/Bin/MSBuild.exe'
& $msbuild (Join-Path $root 'TrafficMonitorSkinEditor.sln') /m /p:Configuration=Release /p:Platform=x64 /v:minimal
if ($LASTEXITCODE -ne 0) { throw "MSBuild failed with exit code $LASTEXITCODE." }

$bin = Join-Path $root 'bin/x64_Release'
$required = @('TrafficMonitorSkinEditor.exe', 'TrafficMonitorSkinEditor2.exe', 'CommonTools.dll', 'SciLexer.dll')
foreach ($name in $required) {
    if (-not (Test-Path (Join-Path $bin $name))) { throw "Missing build output $name." }
}

# Include the Visual C++ and MFC redistributable libraries from Visual Studio.
$redistRoot = Join-Path $vs 'VC/Redist/MSVC'
$redist = Get-ChildItem $redistRoot -Directory | Where-Object { $_.Name -match '^\d+\.\d+\.\d+' } |
    Sort-Object { [version]$_.Name } -Descending | Select-Object -First 1
if (-not $redist) { throw 'Visual C++ redistributable files were not found.' }
$runtimeDirs = @(Get-ChildItem (Join-Path $redist.FullName 'x64') -Directory |
    Where-Object { $_.Name -match '^Microsoft\.VC\d+\.(CRT|MFC)$' })
if (-not ($runtimeDirs.Name -match '\.CRT$') -or -not ($runtimeDirs.Name -match '\.MFC$')) {
    throw 'Both x64 CRT and MFC redistributable directories are required.'
}

New-Item -ItemType Directory -Force -Path $OutputDirectory | Out-Null
foreach ($name in $required) { Copy-Item (Join-Path $bin $name) $OutputDirectory -Force }
foreach ($dir in $runtimeDirs) { Copy-Item (Join-Path $dir.FullName '*.dll') $OutputDirectory -Force }
Copy-Item (Join-Path $root 'scripts/README-windows.txt') $OutputDirectory -Force
Write-Output "Windows portable package prepared at $OutputDirectory"
