@echo off
echo The Meklin Method 2026 - Github A2 Destroyer Kit
setlocal EnableDelayedExpansion
set "DRYRUN=0"
set "TARGET_DRIVE=C:\"
for %%A in (%*) do (
    if /I "%%~A"=="/dryrun"  set "DRYRUN=1"
    if /I "%%~A"=="--dryrun" set "DRYRUN=1"
    if /I "%%~A"=="-dryrun"  set "DRYRUN=1"
    if not "%%~A"=="/dryrun" if not "%%~A"=="--dryrun" if not "%%~A"=="-dryrun" set "TARGET_DRIVE=%%~A"
)
set "TMP_PS1=%TEMP%\appdeleter_%RANDOM%.ps1"
powershell.exe -NoProfile -Command "$lines = Get-Content -LiteralPath '%~f0'; $idx = [Array]::IndexOf($lines, '#POWERSHELL_START'); $lines[($idx+1)..($lines.Count-1)] | Set-Content -LiteralPath '%TMP_PS1%' -Encoding UTF8"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%TMP_PS1%"
set "RC=%ERRORLEVEL%"
del /f /q "%TMP_PS1%" >nul 2>&1
timeout /t 7
exit /b %RC%
#POWERSHELL_START

$DryRun = ($env:DRYRUN -eq "1")
$Drive  = if ($env:TARGET_DRIVE) { $env:TARGET_DRIVE.TrimEnd('\') + '\' } else { "C:\" }

$TargetPrefixes = @(
    "BingWeather",
    "Copilot",
    "BingSearch",
    "microsoftedgedevtoolsclient",
    "Windows.PrintDialog",
    "Microsoft.Windows.ShellExperienceHost",
    "Microsoft.Windows.ParentalControls",
    "1527c705-839a-4832-9118-54d4Bd6a0c89",
    "c5e2524a-ea46-4f67-841f-6a9465d9d515",
    "E2A4F912-2574-4A75-9BB0-0D023378592B",
    "F46D4000-FD22-4DB4-AC8E-4E1DDDE828FE",
    "Microsoft.MSPaint",
    "Microsoft.AAD.BrokerPlugin",
    "Microsoft.AccountsControl",
    "Microsoft.AsyncTextService",
    "Microsoft.BioEnrollment",
    "microsoft.creddialoghost",
    "Microsoft.ECApp",
    "Microsoft.LockApp",
    "Microsoft.MicrosoftEdge",
    "Microsoft.MicrosoftEdgeDevToolsClient",
    "Microsoft.Windows.AddSuggestedFoldersToLibraryDialog",
    "Microsoft.Windows.AppRep",
    "Microsoft.Windows.AppResolverUX",
    "Microsoft.Windows.AssignedAccessLockApp",
    "Microsoft.Windows.CallingShellApp",
    "Microsoft.Windows.CapturePicker",
    "Microsoft.Windows.CloudExperienceHost",
    "Microsoft.Windows.ContentDeliveryManager",
    "Microsoft.Windows.FileExplorer",
    "Microsoft.Windows.FilePicker",
    "microsoft.windows.narratorquickstart",
    "Microsoft.Windows.OOBENetworkCaptivePortal",
    "Microsoft.Windows.OOBENetworkConnectionFlow",
    "Microsoft.Windows.PeopleExperienceHost",
    "Microsoft.Windows.PinningConfirmationDialog",
    "Microsoft.Windows.Search",
    "Microsoft.Windows.SecureAssessmentBrowser",
    "Microsoft.Windows.XGpuEjectDialog",
    "Microsoft.XboxGameCallableUI",
    "MicrosoftWindows.UndockedDevKit",
    "NcsiUwpApp",
    "ParentalControls",
    "ShellExperienceHost",
    "Windows.CBSPreview",
    "Microsoft.549981C3F5F10",
    "Microsoft.BingWeather",
    "Microsoft.GetHelp",
    "Microsoft.Advertising.Xaml",
    "Microsoft.DesktopAppInstaller",
    "Microsoft.Getstarted",
    "Microsoft.Microsoft3DViewer",
    "Microsoft.MicrosoftEdge.Stable",
    "Microsoft.MicrosoftOfficeHub",
    "Microsoft.MicrosoftSolitaireCollection",
    "Microsoft.MicrosoftStickyNotes",
    "Microsoft.Office.OneNote",
    "Microsoft.People",
    "Microsoft.ScreenSketch",
    "Microsoft.Services.Store.Engagement",
    "Microsoft.StorePurchaseApp",
    "Microsoft.Wallet",
    "Microsoft.Windows.Photos",
    "Microsoft.WindowsAlarms",
    "Microsoft.WindowsCalculator",
    "Microsoft.WindowsCamera",
    "microsoft.windowscommunicationsapps",
    "Microsoft.WindowsFeedbackHub",
    "Microsoft.WindowsMaps",
    "Microsoft.WindowsStore",
    "Microsoft.XboxApp",
    "Microsoft.XboxGameOverlay",
    "Microsoft.XboxIdentityProvider",
    "Microsoft.XboxSpeechToTextOverlay",
    "Microsoft.YourPhone",
    "MicrosoftWindows.Client.CBS",
    "Microsoft.Windows.AppRep.ChxApp"
)

$ExcludePrefixes = @(
    "amd64_microsoft-windows-fileexplorer-common",
    "Microsoft.NET.Native.Framework",
    "Microsoft.NET.Native.Runtime",
    "Microsoft.UI.Xaml",
    "Microsoft.VCLibs",
    "Microsoft.Windows.StartMenuExperienceHost",
    "Microsoft.Windows.SecHealthUI",
    "Microsoft.WindowsAppRuntime"
)
$csCode = @'
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Runtime.InteropServices;

public static class Win32Unlock {
    [StructLayout(LayoutKind.Sequential)] struct RM_UNIQUE_PROCESS { public int dwProcessId; public System.Runtime.InteropServices.ComTypes.FILETIME ProcessStartTime; }
    [StructLayout(LayoutKind.Sequential, CharSet = CharSet.Unicode)] struct RM_PROCESS_INFO {
        public RM_UNIQUE_PROCESS Process;
        [MarshalAs(UnmanagedType.ByValTStr, SizeConst = 256)] public string strAppName;
        [MarshalAs(UnmanagedType.ByValTStr, SizeConst = 64)] public string strServiceShortName;
        public int ApplicationType; public uint AppStatus; public uint TSSessionId;
        [MarshalAs(UnmanagedType.Bool)] public bool bRestartable;
    }
    [StructLayout(LayoutKind.Sequential, Pack = 1)] struct TokPriv1Luid { public int Count; public long Luid; public int Attr; }
    [DllImport("kernel32.dll", ExactSpelling = true)] static extern IntPtr GetCurrentProcess();
    [DllImport("advapi32.dll", ExactSpelling = true, SetLastError = true)] static extern bool OpenProcessToken(IntPtr h, int acc, ref IntPtr phtok);
    [DllImport("advapi32.dll", SetLastError = true, CharSet = CharSet.Unicode)] static extern bool LookupPrivilegeValue(string host, string name, ref long pluid);
    [DllImport("advapi32.dll", ExactSpelling = true, SetLastError = true)] static extern bool AdjustTokenPrivileges(IntPtr htok, bool disall, ref TokPriv1Luid newst, int len, IntPtr prev, IntPtr relen);
    [DllImport("rstrtmgr.dll", CharSet = CharSet.Unicode)] static extern int RmStartSession(out uint pSessionHandle, int dwSessionFlags, string strSessionKey);
    [DllImport("rstrtmgr.dll")] static extern int RmEndSession(uint pSessionHandle);
    [DllImport("rstrtmgr.dll", CharSet = CharSet.Unicode)] static extern int RmRegisterResources(uint pSessionHandle, uint nFiles, string[] rgsFilenames, uint nApplications, [In] RM_UNIQUE_PROCESS[] rgApplications, uint nServices, string[] rgsServiceNames);
    [DllImport("rstrtmgr.dll")] static extern int RmGetList(uint dwSessionHandle, out uint pnProcInfoNeeded, ref uint pnProcInfo, [In, Out] RM_PROCESS_INFO[] rgAffectedApps, ref uint lpdwRebootReasons);
    [DllImport("kernel32.dll", SetLastError = true, CharSet = CharSet.Unicode)] public static extern bool MoveFileEx(string lpExistingFileName, string lpNewFileName, int dwFlags);

    public static void EnablePrivilege(string privName) {
        IntPtr htok = IntPtr.Zero;
        if (!OpenProcessToken(GetCurrentProcess(), 0x0028, ref htok)) return;
        TokPriv1Luid tp = new TokPriv1Luid { Count = 1, Luid = 0, Attr = 0x00000002 };
        if (LookupPrivilegeValue(null, privName, ref tp.Luid)) AdjustTokenPrivileges(htok, false, ref tp, 0, IntPtr.Zero, IntPtr.Zero);
    }

    public static List<Process> GetLockingProcesses(string folderOrFilePath) {
        var found = new Dictionary<int, Process>();
        uint handle;
        if (RmStartSession(out handle, 0, Guid.NewGuid().ToString()) == 0) {
            try {
                string[] resources = new string[] { folderOrFilePath };
                if (RmRegisterResources(handle, 1, resources, 0, null, 0, null) == 0) {
                    uint needed = 0, count = 0, reasons = 0;
                    if (RmGetList(handle, out needed, ref count, null, ref reasons) == 234 && needed > 0) {
                        var infos = new RM_PROCESS_INFO[needed]; count = needed;
                        if (RmGetList(handle, out needed, ref count, infos, ref reasons) == 0) {
                            for (int i = 0; i < count; i++) {
                                try { var p = Process.GetProcessById(infos[i].Process.dwProcessId); found[p.Id] = p; } catch { }
                            }
                        }
                    }
                }
            } finally { RmEndSession(handle); }
        }
        foreach (var proc in Process.GetProcesses()) {
            try {
                foreach (ProcessModule mod in proc.Modules) {
                    if (mod.FileName != null && mod.FileName.StartsWith(folderOrFilePath, StringComparison.OrdinalIgnoreCase)) { found[proc.Id] = proc; break; }
                }
            } catch { }
        }
        return new List<Process>(found.Values);
    }
}
'@
Add-Type -TypeDefinition $csCode -ErrorAction SilentlyContinue
[Win32Unlock]::EnablePrivilege("SeDebugPrivilege")
[Win32Unlock]::EnablePrivilege("SeTakeOwnershipPrivilege")
[Win32Unlock]::EnablePrivilege("SeRestorePrivilege")
[Win32Unlock]::EnablePrivilege("SeBackupPrivilege")

$TargetRegex  = '^(' + (($TargetPrefixes  | ForEach-Object { [regex]::Escape($_) }) -join '|') + ')(_|$)'
$ExcludeRegex = '^(' + (($ExcludePrefixes | ForEach-Object { [regex]::Escape($_) }) -join '|') + ')(_|$)'

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host " Mode  : $(if ($DryRun) { 'DRY RUN (/dryrun) - No changes will be made' } else { 'LIVE EXECUTION - Takeown + Reset ACL + Unlock + Delete' })" -ForegroundColor $(if ($DryRun) { 'Yellow' } else { 'Red' })
Write-Host " Drive : $Drive" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan

if (-not $DryRun) {
    foreach ($Svc in @("TrustedInstaller","AppXSvc","ClipSVC","InstallService","TokenBroker","wlidsvc","LicenseManager","FrameServer","FrameServerMonitor")) { Stop-Service -Name $Svc -Force -ErrorAction SilentlyContinue }
    $UwpHosts = @("Cortana","SearchHost","SearchApp","StartMenuExperienceHost","ShellExperienceHost","RuntimeBroker","ApplicationFrameHost","WinStore.App","YourPhone","PhoneExperienceHost","GameBar","Microsoft.Notes","HxOutlook","HxTsr","Video.UI","Music.UI","WindowsCamera")
    Get-Process -Name $UwpHosts -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue

    $RootsToUnlock = [System.Collections.Generic.List[string]]::new()
    $RootsToUnlock.Add((Join-Path $Drive "Program Files\WindowsApps"))
    $RootsToUnlock.Add((Join-Path $Drive "Windows\SystemApps"))
    $RootsToUnlock.Add((Join-Path $Drive "ProgramData\Microsoft\Windows\AppRepository"))
    $RootsToUnlock.Add((Join-Path $Drive "ProgramData\Microsoft\Windows\AppRepository\Packages"))
    $RootsToUnlock.Add((Join-Path $Drive "Users\defaultuser0"))
    $RootsToUnlock.Add((Join-Path $Drive "Users\defaultuser0\AppData\Local\Packages"))
    foreach ($OldDir in (Get-ChildItem -LiteralPath $Drive -Directory -Filter "Windows.old*" -Force -ErrorAction SilentlyContinue)) {
        $RootsToUnlock.Add($OldDir.FullName)
        $RootsToUnlock.Add((Join-Path $OldDir.FullName "Windows\SystemApps"))
        $RootsToUnlock.Add((Join-Path $OldDir.FullName "Program Files\WindowsApps"))
    }

    foreach ($RootDir in $RootsToUnlock) {
        if (Test-Path -LiteralPath $RootDir) {
            & icacls.exe "${RootDir}" /setowner "NT SERVICE\TrustedInstaller" /C /Q >$null 2>&1
            & icacls.exe "${RootDir}" /grant "*S-1-5-80-956008885-3418522649-1831038044-1853292631-2271478464:F" /grant "*S-1-5-32-544:F" /C /Q >$null 2>&1
        }
    }
}

$FoundPaths = [System.Collections.Generic.List[string]]::new()
$Stack = [System.Collections.Generic.Stack[string]]::new()
$Stack.Push($Drive)

$InfraExcludeRegex = '^(Shared|Mutable|MutableBackup|MovedPackages)$'

while ($Stack.Count -gt 0) {
    $Current = $Stack.Pop()
    try { $SubDirs = [System.IO.Directory]::GetDirectories($Current) } catch { continue }
    foreach ($SubDir in $SubDirs) {
        try {
            $Info = [System.IO.DirectoryInfo]::new($SubDir)
            if ($Info.Attributes -band [System.IO.FileAttributes]::ReparsePoint) { continue }
            if ($Info.Name -match $InfraExcludeRegex) { continue }

            $IsOldAppFolder = ($Info.FullName -match '\\Windows\.old(\.\d+)?\\(Windows\\SystemApps|Program Files\\WindowsApps)\\[^\\]+$') -and ($Info.Name -like '*_*')
            if ($IsOldAppFolder -or (($Info.Name -match $TargetRegex) -and ($Info.Name -notmatch $ExcludeRegex))) {
                $FoundPaths.Add($Info.FullName)
            }
            $Stack.Push($Info.FullName)
        } catch { continue }
    }
}

$MatchedPaths = $FoundPaths | Sort-Object { $_.Length } -Descending -Unique
if (-not $MatchedPaths) {
    Write-Host "No matching folders found on $Drive. Continuing to WinSxS..." -ForegroundColor Green
} else {
    Write-Host "Found $($MatchedPaths.Count) matching folder(s):" -ForegroundColor White
}

$ExplorerWasStopped = $false
$ProtectedNames = @("System","Idle","csrss","wininit","winlogon","lsass","services","smss","svchost")
$EmptyDir = Join-Path $env:TEMP ("empty_" + [guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $EmptyDir -Force | Out-Null

function Invoke-WipeFolder([string]$TargetFolder, [string]$EmptySource) {
    & icacls.exe "${TargetFolder}" /setowner "NT SERVICE\TrustedInstaller" /T /C /Q >$null 2>&1
    & icacls.exe "${TargetFolder}" /inheritance:e /grant "*S-1-5-80-956008885-3418522649-1831038044-1853292631-2271478464:(OI)(CI)F" /grant "*S-1-5-32-544:(OI)(CI)F" /grant "*S-1-5-18:(OI)(CI)F" /T /C /Q >$null 2>&1
    & attrib.exe -R -H -S "${TargetFolder}\*" /S /D >$null 2>&1
    & attrib.exe -R -H -S "${TargetFolder}" >$null 2>&1
    & robocopy.exe "$EmptySource" "$TargetFolder" /MIR /B /R:0 /W:0 /NFL /NDL /NJH /NJS /NC /NS /NP >$null 2>&1
    & cmd.exe /c rd /s /q "$TargetFolder" >$null 2>&1
    if (Test-Path -LiteralPath $TargetFolder) {
        Remove-Item -LiteralPath $TargetFolder -Recurse -Force -ErrorAction SilentlyContinue
    }
}

try {
    foreach ($Path in $MatchedPaths) {
        if (-not (Test-Path -LiteralPath $Path)) { continue }
        if ($DryRun) { Write-Host "[DRY RUN] $Path" -ForegroundColor Yellow; continue }

        Write-Host "[PROCESSING] $Path" -ForegroundColor Cyan
        Invoke-WipeFolder $Path $EmptyDir

        # If anything remains, scan the folder and every surviving file across ALL running processes
        if (Test-Path -LiteralPath $Path) {
            $ItemsToCheck = @($Path) + (Get-ChildItem -LiteralPath $Path -File -Recurse -Force -ErrorAction SilentlyContinue | Select-Object -ExpandProperty FullName)
            $StoppedAny = $false
            $StoppedPids = @{}

            foreach ($Item in $ItemsToCheck) {
                $Lockers = [Win32Unlock]::GetLockingProcesses($Item)
                foreach ($Proc in $Lockers) {
                    if ($Proc.Id -eq $PID -or $StoppedPids.ContainsKey($Proc.Id)) { continue }
                    if ($ProtectedNames -contains $Proc.ProcessName) {
                        Write-Warning "   Locked by protected system process: $($Proc.ProcessName) (PID $($Proc.Id)) on $Item"
                        continue
                    }
                    Write-Host "   [UNLOCKING] Killing $($Proc.ProcessName) (PID $($Proc.Id)) holding $(Split-Path $Item -Leaf)..." -ForegroundColor Magenta
                    if ($Proc.ProcessName -ieq "explorer") { $ExplorerWasStopped = $true }
                    try {
                        Stop-Process -Id $Proc.Id -Force -ErrorAction Stop
                        $StoppedPids[$Proc.Id] = $true
                        $StoppedAny = $true
                    } catch {
                        Write-Warning "   Failed to stop $($Proc.ProcessName) (PID $($Proc.Id)): $($_.Exception.Message)"
                    }
                }
            }

            if ($StoppedAny) {
                Start-Sleep -Milliseconds 500
                Invoke-WipeFolder $Path $EmptyDir
            }
        }

        if (-not (Test-Path -LiteralPath $Path)) {
            Write-Host "[DELETED]    $Path" -ForegroundColor Green
        } else {
            Write-Warning "[STILL EXISTS - QUEUED FOR REBOOT] $Path"
            Get-ChildItem -LiteralPath $Path -Recurse -Force -ErrorAction SilentlyContinue |
                Sort-Object { $_.FullName.Length } -Descending |
                ForEach-Object {
                    Write-Host "   Leftover: $($_.FullName)" -ForegroundColor Red
                    [Win32Unlock]::MoveFileEx($_.FullName, $null, 4) | Out-Null
                }
            [Win32Unlock]::MoveFileEx($Path, $null, 4) | Out-Null
        }
    }

    # Final sweep on all surviving Windows.old* app package & metadata folders
    foreach ($OldDir in (Get-ChildItem -LiteralPath $Drive -Directory -Filter "Windows.old*" -Force -ErrorAction SilentlyContinue)) {
        $OldTargets = @(
            (Join-Path $OldDir.FullName "Windows\SystemApps"),
            (Join-Path $OldDir.FullName "Program Files\WindowsApps"),
            (Join-Path $OldDir.FullName "ProgramData\Microsoft\Windows\AppRepository\Packages")
        )
        $OldUsersDir = Join-Path $OldDir.FullName "Users"
        if (Test-Path -LiteralPath $OldUsersDir) {
            foreach ($U in (Get-ChildItem -LiteralPath $OldUsersDir -Directory -Force -ErrorAction SilentlyContinue)) {
                $OldTargets += (Join-Path $U.FullName "AppData\Local\Packages")
            }
        }

        foreach ($OldAppRoot in $OldTargets) {
            if (-not (Test-Path -LiteralPath $OldAppRoot)) { continue }
            Get-ChildItem -LiteralPath $OldAppRoot -Directory -Force -ErrorAction SilentlyContinue |
                Where-Object { ($_.Name -like '*_*') -and ($_.Name -notmatch $InfraExcludeRegex) } |
                ForEach-Object {
                    $OldPkg = $_.FullName
                    Write-Host "[FINAL SWEEP] $OldPkg" -ForegroundColor Cyan
                    Invoke-WipeFolder $OldPkg $EmptyDir
                    if (Test-Path -LiteralPath $OldPkg) {
                        Get-ChildItem -LiteralPath $OldPkg -Recurse -Force -ErrorAction SilentlyContinue |
                            Sort-Object { $_.FullName.Length } -Descending |
                            ForEach-Object { [Win32Unlock]::MoveFileEx($_.FullName, $null, 4) | Out-Null }
                        [Win32Unlock]::MoveFileEx($OldPkg, $null, 4) | Out-Null
                    } else {
                        Write-Host "[DELETED]    $OldPkg" -ForegroundColor Green
                    }
                }
        }
    }

 # Clean matching WinSxS folders & files (FileMaps, Manifests, Catalogs, etc.) across live Windows AND Windows.old*
    $WinSxSRoots = [System.Collections.Generic.List[string]]::new()
    $WinSxSRoots.Add((Join-Path $Drive "Windows\WinSxS"))
    foreach ($OldDir in (Get-ChildItem -LiteralPath $Drive -Directory -Filter "Windows.old*" -Force -ErrorAction SilentlyContinue)) {
        $WinSxSRoots.Add((Join-Path $OldDir.FullName "Windows\WinSxS"))
    }

    function Test-WinSxSMatch([string]$Name) {
        $n = $Name.ToLowerInvariant()
        $isTarget = $false
        foreach ($p in $TargetPrefixes) {
            $pLow = $p.ToLowerInvariant()
            $pDash = $pLow.Replace('.', '-')
            if ($n.Contains($pLow) -or $n.Contains($pDash)) { $isTarget = $true; break }
        }
        if (-not $isTarget) { return $false }

        foreach ($e in $ExcludePrefixes) {
            $eLow = $e.ToLowerInvariant()
            $eDash = $eLow.Replace('.', '-')
            if ($n.Contains($eLow) -or $n.Contains($eDash)) { return $false }
        }
        return $true
    }

    foreach ($SxSRoot in $WinSxSRoots) {
        if (-not (Test-Path -LiteralPath $SxSRoot)) { continue }

        if (-not $DryRun) {
            & icacls.exe "${SxSRoot}" /setowner "*S-1-5-32-544" /C /Q >$null 2>&1
            & icacls.exe "${SxSRoot}" /grant "*S-1-5-32-544:F" /grant "*S-1-5-18:F" /C /Q >$null 2>&1
        }

        # 1. Matching WinSxS component directories
        Get-ChildItem -LiteralPath $SxSRoot -Directory -Force -ErrorAction SilentlyContinue |
            Where-Object { Test-WinSxSMatch $_.Name } |
            ForEach-Object {
                if ($DryRun) {
                    Write-Host "[DRY RUN WINSXS DIR] $($_.FullName)" -ForegroundColor Yellow
                } else {
                    Write-Host "[WINSXS DIR]  $($_.FullName)" -ForegroundColor Cyan
                    Invoke-WipeFolder $_.FullName $EmptyDir
                }
            }

        # 2. Matching files inside WinSxS\FileMaps, WinSxS\Manifests, WinSxS\Catalogs, and WinSxS root
        $SxSSubDirs = @($SxSRoot) + (Get-ChildItem -LiteralPath $SxSRoot -Directory -Force -ErrorAction SilentlyContinue |
            Where-Object { $_.Name -in @("FileMaps", "Manifests", "Catalogs", "Backup", "Temp") } |
            Select-Object -ExpandProperty FullName)

        foreach ($SubDir in $SxSSubDirs) {
            if (-not $DryRun) {
                & icacls.exe "${SubDir}" /setowner "*S-1-5-32-544" /C /Q >$null 2>&1
                & icacls.exe "${SubDir}" /grant "*S-1-5-32-544:F" /grant "*S-1-5-18:F" /C /Q >$null 2>&1
            }

            Get-ChildItem -LiteralPath $SubDir -File -Force -ErrorAction SilentlyContinue |
                Where-Object { Test-WinSxSMatch $_.Name } |
                ForEach-Object {
                    $fPath = $_.FullName
                    if ($DryRun) {
                        Write-Host "[DRY RUN WINSXS FILE] $fPath" -ForegroundColor Yellow
                    } else {
                        Write-Host "[WINSXS FILE] $fPath" -ForegroundColor Cyan
                        & icacls.exe "${fPath}" /setowner "*S-1-5-32-544" /C /Q >$null 2>&1
                        & icacls.exe "${fPath}" /grant "*S-1-5-32-544:F" /grant "*S-1-5-18:F" /C /Q >$null 2>&1
                        & attrib.exe -R -H -S "${fPath}" >$null 2>&1
                        & cmd.exe /c del /f /q "$fPath" >$null 2>&1
                        if (Test-Path -LiteralPath $fPath) {
                            Remove-Item -LiteralPath $fPath -Force -ErrorAction SilentlyContinue
                        }
                        if (Test-Path -LiteralPath $fPath) {
                            Write-Warning "   [QUEUED FOR REBOOT] $fPath"
                            [Win32Unlock]::MoveFileEx($fPath, $null, 4) | Out-Null
                        }
                    }
                }
        }
    }

# Sweep remaining files across AppRepository and all folders matching target prefixes
$FileDirs = @($Drive)
Get-ChildItem -Path $Drive -Directory -Force -EA 0 | ForEach-Object { $FileDirs += $_.FullName }
Get-ChildItem -Path $Drive -Filter "AppRepository" -Directory -Recurse -Force -EA 0 | ForEach-Object {
    Get-ChildItem -Path $_.FullName -File -Force -EA 0 | Where-Object {
        ($_.Name -match $TargetRegex) -and ($_.Name -notmatch $ExcludeRegex)
    } | ForEach-Object {
        if ($DryRun) { Write-Host "[DRY FILE] $($_.FullName)" -ForegroundColor Yellow }
        else {
            icacls "$($_.FullName)" /setowner "*S-1-5-32-544" /C /Q >$null 2>&1
            icacls "$($_.FullName)" /grant "*S-1-5-32-544:F" /C /Q >$null 2>&1
            attrib -R -H -S "$($_.FullName)" >$null 2>&1
            Remove-Item -LiteralPath $_.FullName -Force -EA 0
        }
    }
}

# Sweep WinSxS\Temp subfolders (PendingRenames, InFlight, PendingDeletes)
foreach ($Root in $WinSxSRoots) {
    $TempPath = Join-Path $Root "Temp"
    if (-not (Test-Path -LiteralPath $TempPath)) { continue }
    Get-ChildItem -LiteralPath $TempPath -File -Recurse -Force -EA 0 |
        Where-Object { Test-WinSxSMatch $_.Name } |
        ForEach-Object {
            if ($DryRun) { Write-Host "[DRY TEMP] $($_.FullName)" -ForegroundColor Yellow }
            else {
                icacls "$($_.FullName)" /setowner "*S-1-5-32-544" /C /Q >$null 2>&1
                icacls "$($_.FullName)" /grant "*S-1-5-32-544:F" /C /Q >$null 2>&1
                attrib -R -H -S "$($_.FullName)" >$null 2>&1
                cmd /c del /f /q "$($_.FullName)" >$null 2>&1
            }
        }
}

}
finally {
    Remove-Item -LiteralPath $EmptyDir -Recurse -Force -ErrorAction SilentlyContinue
}

if ($ExplorerWasStopped -and -not (Get-Process -Name "explorer" -ErrorAction SilentlyContinue)) {
    Write-Host "[RESTARTING] Relaunching explorer.exe with user trust level..." -ForegroundColor Cyan
    Start-Process "runas.exe" -ArgumentList "/trustlevel:0x20000 explorer.exe" -WindowStyle Hidden
}

Write-Host "Done." -ForegroundColor Cyan
