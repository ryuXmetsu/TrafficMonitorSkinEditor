# TrafficMonitor Skin Editor

A Windows editor for creating and editing [TrafficMonitor](https://github.com/ryuXmetsu/TrafficMonitor) skins.

## Projects

- `TrafficMonitorSkinEditor` contains the original editor.
- `TrafficMonitorSkinEditor2` contains the newer XML skin editor.
- `CommonTools` contains shared components.

## Run on Windows

Download the **TrafficMonitorSkinEditor-win-x64** artifact from a successful
[Windows portable build](https://github.com/ryuXmetsu/TrafficMonitorSkinEditor/actions/workflows/windows-build.yml).
Extract the entire archive to a writable folder and run
`TrafficMonitorSkinEditor2.exe`. The legacy editor is
`TrafficMonitorSkinEditor.exe`. Keep the DLLs beside the executables.

GitHub Actions artifacts require a GitHub sign-in and expire. The workflow can
also be run manually from the Actions tab.

## Build locally

Install Visual Studio 2022 or its Build Tools with the C++ desktop workload,
MFC for the x64/x86 build tools, and a Windows 10 or 11 SDK. In PowerShell,
run `./scripts/build-windows.ps1` from the repository root. The script builds
both editors and creates a portable package under
`artifacts/TrafficMonitorSkinEditor-win-x64`.

Alternatively, open `TrafficMonitorSkinEditor.sln` in Visual Studio and build
the Release x64 configuration. The executable and its project DLLs are in
`bin/x64_Release`. A manual build also needs the Visual C++ and MFC
redistributables installed or placed beside the executables.

## Skin collection

Browse the [TrafficMonitor skin repository](https://github.com/ryuXmetsu/TrafficMonitorSkin) for examples and downloads.

## 中文

这是用于 TrafficMonitor 的皮肤编辑器。
