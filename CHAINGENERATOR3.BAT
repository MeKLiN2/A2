@echo off
setlocal
echo The Meklin Method 2026, A2 Destroyer Kit for Windows 7 and 10! github-meklin2
:: ============================================================================
:: CONFIGURATION (SET DRY_RUN=0 FOR LIVE DELETION, OR RUN GENERATED .BAT FILE)
:: ============================================================================
set "DRY_RUN=0"
set "LOG_FILE=%~dp0log.txt"
set "OUT_BAT=%~dp0EXECUTE_CLEANUP.BAT"
set "OUT_REG=%~dp0EXECUTE_CLEANUP.REG"

set "TEMP_PS1=%TEMP%\clean_guid_%RANDOM%.ps1"

for /f "tokens=1 delims=:" %%A in ('findstr /n "^:PS_SCRIPT$" "%~f0"') do set "START_LINE=%%A"
more +%START_LINE% "%~f0" > "%TEMP_PS1%"

powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Transcript -Path '%LOG_FILE%' -Force | Out-Null; & '%TEMP_PS1%' -DryRun '%DRY_RUN%' -OutBat '%OUT_BAT%' -OutReg '%OUT_REG%'; Stop-Transcript | Out-Null"

del /f /q "%TEMP_PS1%" >nul 2>&1

echo.
echo ============================================================================
echo Log saved to:        %LOG_FILE%
echo Clickable BAT saved: %OUT_BAT%
echo Reviewable REG saved:%OUT_REG%
echo ============================================================================
timeout /t 7
exit /b 0

:PS_SCRIPT
param(
    [string]$DryRun,
    [string]$OutBat,
    [string]$OutReg
)

$IsDryRun = ($DryRun -eq "1")

# ============================================================================
# TARGET GUIDS ({A4A1A128-...} removed)
# ============================================================================
$TargetGuids = @(
    "{3eb3c877-1f16-487c-9050-104dbcd66683}",
    "{F9717507-6651-4EDB-BFF7-AE615179BCCF}",
    "{0358b920-0ac7-461f-98f4-58e32cd89148}",
    "{057EEE47-2572-4AA1-88D7-60CE2149E33C}",
    "{c39ee728-d419-4bd4-a3ef-eda059dbd935}",
    "{B06B0CE5-689B-4AFD-B326-0A08A1A647AF}",
    "{7966b4d8-4fdc-4126-a10b-39a3209ad251}",
    "{973d20d7-562d-44b9-b70b-5a0f49ccdf3f}",
    "{178167bc-4ee3-403e-8430-a6434162db17}",
    "{5a1547af-335f-4ee5-b81e-48afc4cc681a}",
    "{73bf00aa-f928-4a23-b598-cd8afb33d717}",
    "{0d67d0a5-4736-4a43-b642-e77f2105b3e2}",
    "{3D714C66-F079-4218-8FEE-6ECE804C3672}",
    "{4f133b63-9c9e-4196-be49-83286adb466e}",
    "{F2157B59-546A-4DF2-AD32-E79823CE0A06}"
)

# ============================================================================
# PROTECTED ROOT CONTAINERS (Blocks deleting structural Windows folders)
# ============================================================================
$ProtectedList = @(
    "CLSID", "TypeLib", "AppID", "Interface", "Record", "Component Categories", "MIME",
    "WOW6432Node", "WOW6432Node\CLSID", "WOW6432Node\TypeLib", "WOW6432Node\AppID", "WOW6432Node\Interface",
    "Software", "Software\Classes", "Software\Classes\CLSID", "Software\Classes\TypeLib",
    "Software\Classes\AppID", "Software\Classes\Interface", "Software\Classes\WOW6432Node",
    "Software\Classes\WOW6432Node\CLSID", "Software\Classes\WOW6432Node\TypeLib",
    "Software\Classes\WOW6432Node\AppID", "Software\Classes\WOW6432Node\Interface",
    "Software\WOW6432Node", "Software\Microsoft", "Software\Microsoft\Windows",
    "Software\Microsoft\Windows\CurrentVersion", "System", "System\CurrentControlSet",
    "System\CurrentControlSet\Control", "System\CurrentControlSet\Services"
)

$ProtectedSet = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)
foreach ($p in $ProtectedList) { [void]$ProtectedSet.Add($p.Trim('\')) }

# Build regex safely (ignores blank entries)
$CleanPatterns = $TargetGuids | Where-Object { -not [string]::IsNullOrWhiteSpace($_) } | ForEach-Object {
    $bareGuid = $_.Trim().Trim('{}')
    '\{?' + [regex]::Escape($bareGuid) + '\}?'
}
$CompiledRegex = New-Object System.Text.RegularExpressions.Regex(('(?i)(' + ($CleanPatterns -join '|') + ')'), [System.Text.RegularExpressions.RegexOptions]::Compiled)

$SeenCommands = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)
$BatLines = New-Object System.Collections.Generic.List[string]
$RegLines = New-Object System.Collections.Generic.List[string]

$BatLines.Add("@echo off")
$BatLines.Add("echo Running reviewed registry deletions...")
$BatLines.Add("")

$RegLines.Add("Windows Registry Editor Version 5.00")
$RegLines.Add("")

function Delete-RegistryTreeDirect {
    param(
        [Microsoft.Win32.RegistryKey]$RootHive,
        [string]$SubKeyPath,
        [Microsoft.Win32.RegistryView]$View,
        [string]$MatchedTarget
    )
    $fullPath = "$($RootHive.Name)\$SubKeyPath"
    try {
        $RootHive.DeleteSubKeyTree($SubKeyPath, $false)
        Write-Host "  [DELETED] $fullPath [$View]  <-- Target: $MatchedTarget" -ForegroundColor Red
    } catch {
        $regFlag = if ($View -eq [Microsoft.Win32.RegistryView]::Registry64) { "/reg:64" } else { "/reg:32" }
        $out = & reg.exe delete "$fullPath" /f $regFlag 2>&1
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  [DELETED] $fullPath [$View]  <-- Target: $MatchedTarget" -ForegroundColor Red
        } else {
            Write-Host "  [FAILED]  $fullPath [$View] ($out)  <-- Target: $MatchedTarget" -ForegroundColor DarkYellow
        }
    }
}

$HiveEnums = @(
    [Microsoft.Win32.RegistryHive]::ClassesRoot,
    [Microsoft.Win32.RegistryHive]::CurrentUser,
    [Microsoft.Win32.RegistryHive]::LocalMachine,
    [Microsoft.Win32.RegistryHive]::Users,
    [Microsoft.Win32.RegistryHive]::CurrentConfig
)
$Views = @(
    [Microsoft.Win32.RegistryView]::Registry64,
    [Microsoft.Win32.RegistryView]::Registry32
)

foreach ($hEnum in $HiveEnums) {
    foreach ($view in $Views) {
        try {
            $hive = [Microsoft.Win32.RegistryKey]::OpenBaseKey($hEnum, $view)
        } catch { continue }

        Write-Host "SCANNING: $($hive.Name) [$view]" -ForegroundColor Cyan

        $stack = New-Object System.Collections.Stack
        $stack.Push("")

        while ($stack.Count -gt 0) {
            $currentPath = $stack.Pop()
            try {
                $regKey = if ($currentPath -eq "") { $hive } else { $hive.OpenSubKey($currentPath, $false) }
                if (-not $regKey) { continue }

                $matched = $false
                $targetToDelete = ""
                $matchedTarget = ""

                # 1. Direct Key Path Match
                if ($currentPath -ne "") {
                    $m = $CompiledRegex.Match($currentPath)
                    if ($m.Success) {
                        $targetToDelete = $currentPath
                        $matchedTarget = $m.Value
                        $matched = $true
                    }
                }

                # 2. Value Name or Data Match -> Walk Up 1 Level
                if (-not $matched) {
                    $valNames = @("") + $regKey.GetValueNames()
                    foreach ($vName in $valNames) {
                        $valData = $regKey.GetValue($vName, $null, [Microsoft.Win32.RegistryValueOptions]::DoNotExpandEnvironmentNames)
                        $mName = if ($vName -ne "") { $CompiledRegex.Match($vName) } else { [System.Text.RegularExpressions.Match]::Empty }
                        $mData = if ($valData -is [string]) { $CompiledRegex.Match($valData) } else { [System.Text.RegularExpressions.Match]::Empty }

                        if ($mName.Success -or $mData.Success) {
                            $lastSlash = $currentPath.LastIndexOf("\")
                            if ($lastSlash -gt 0) {
                                $targetToDelete = $currentPath.Substring(0, $lastSlash)
                                $matchedTarget = if ($mName.Success) { $mName.Value } else { $mData.Value }
                                $matched = $true
                            }
                            break
                        }
                    }
                }

                if ($matched) {
                    $cleanTarget = $targetToDelete.Trim('\')
                    $fullTarget = "$($hive.Name)\$cleanTarget"

                    if ($ProtectedSet.Contains($cleanTarget)) {
                        Write-Host "  [PROTECTED] $fullTarget [$view]  <-- Target: $matchedTarget" -ForegroundColor Magenta
                    } else {
                        $regKey.Close()
                        $regFlag = if ($view -eq [Microsoft.Win32.RegistryView]::Registry64) { "/reg:64" } else { "/reg:32" }
                        $cmd = "reg.exe delete `"$fullTarget`" /f $regFlag"

                        if ($SeenCommands.Add($cmd)) {
                            $BatLines.Add("REM Target: $matchedTarget")
                            $BatLines.Add($cmd)
                            $BatLines.Add("")

                            $RegLines.Add("; Target: $matchedTarget [$view]")
                            $RegLines.Add("[-$fullTarget]")
                            $RegLines.Add("")
                        }

                        if ($IsDryRun) {
                            Write-Host "  [DRY RUN] $fullTarget [$view]  <-- Target: $matchedTarget" -ForegroundColor Yellow
                        } else {
                            Delete-RegistryTreeDirect -RootHive $hive -SubKeyPath $cleanTarget -View $view -MatchedTarget $matchedTarget
                        }
                        continue
                    }
                }

                foreach ($sub in $regKey.GetSubKeyNames()) {
                    $nextPath = if ($currentPath -eq "") { $sub } else { "$currentPath\$sub" }
                    $stack.Push($nextPath)
                }
                $regKey.Close()
            } catch {}
        }
        $hive.Close()
    }
}

$BatLines.Add("echo.")
$BatLines.Add("echo Cleanup complete. Press F5 in Regedit.")
$BatLines.Add("pause")

[System.IO.File]::WriteAllLines($OutBat, $BatLines)
[System.IO.File]::WriteAllLines($OutReg, $RegLines, [System.Text.Encoding]::Unicode)
