@echo off
setlocal
ECHO THE MEKLIN METHOD 2026 A1 DESTROYER KIT
ECHO SET DRY_RUN=1 TO CONFIRM DELETIONS IF NEEDED
:: ============================================================================
:: CONFIGURATION (DRY RUN ENABLED BY DEFAULT FOR SAFETY)
:: ============================================================================
set "DRY_RUN=1"

set "TEMP_PS1=%TEMP%\force_clean_44_guids_%RANDOM%.ps1"

for /f "tokens=1 delims=:" %%A in ('findstr /n "^:PS_SCRIPT$" "%~f0"') do set "START_LINE=%%A"
more +%START_LINE% "%~f0" > "%TEMP_PS1%"

powershell -NoProfile -ExecutionPolicy Bypass -File "%TEMP_PS1%" -DryRun "%DRY_RUN%"

del /f /q "%TEMP_PS1%" >nul 2>&1

echo.
echo All hives scanned for all 44 GUIDs. Press F5 in Registry Editor to refresh.
pause
exit /b 0

:PS_SCRIPT
param(
    [string]$DryRun
)

$IsDryRun = ($DryRun -eq "1")

# Target GUIDs (Ensure there is NO comma after the very last item)
$TargetGuids = @(
    "{7F43B400-1A0E-4D57-BBC9-6B0C65F7A889}",
    "{1334e551-b2db-429b-a94a-7d6a226ffcbf}",
    "{133eac4f-5891-4d04-bada-d84870380a80}",
    "{1FCE6123-B675-4790-A629-F3E8AC06F839}",
    "{22EE26E5-2289-11d2-8F43-00C04FC2E0C7}",
    "{2F94D7B0-BF63-11D1-A6A2-00C04FB9988E}",
    "{58476F97-6464-4e49-9BCB-DD88816A60A3}",
    "{5DC41690-C6A6-11d1-9D35-006008B0E5CA}",
    "{5DC41691-C6A6-11d1-9D35-006008B0E5CA}",
    "{5DC41692-C6A6-11d1-9D35-006008B0E5CA}",
    "C6A6-11d1-9D35-006008B0E5CA",
    "{5DC41693-C6A6-11d1-9D35-006008B0E5CA}",
    "{5DC41694-C6A6-11d1-9D35-006008B0E5CA}",
    "{6131A8EC-78CE-11d2-A3F2-3078302C2030}",
    "{75C9378A-7E89-11d2-B116-00805FC73204}",
    "{7669CAD6-BDEC-11D1-A6A0-00C04FB9988E}",
    "{84D586C4-A423-11D2-B943-00C04F79D22F}",
    "{8DB2180F-BD29-11D1-8B7E-00C04FD7A924}",
    "{91888BF6-FED1-4acd-9CB1-6C2F80AE58A3}",
    "{92A5010F-4404-4035-8D53-B87F5A736809}",
    "{94426DE2-3211-11d2-A0DB-00C04F8EDCEE}",
    "{9B55AA0E-1BC2-46e4-B306-DF9BDFDCC644}",
    "{adacedf4-9c34-430e-a65f-488f0ab491da}",
    "{B2E8D89A-7A99-4b43-9638-DF4FF83EAC11}",
    "{BF981FDD-B743-11D1-A69A-00C04FB9988E}",
    "{E10A508F-1699-40ba-A0DD-9DEB2D4DCAC3}",
    "{E846F0A0-D367-11D1-8286-00A0C9231C29}",
    "{FE12CD81-5158-4bd8-A37C-A621BC0E143B}",
    "{640D3148-A423-11D2-B943-00C04F79D22F}",
    "{CFADAC75-E12C-11D1-B34C-00C04F990D54}",
    "{063B79F5-7539-11D2-9773-00A0C9B4D50C}",
    "{07D26616-6136-11D1-8C9C-00C04FC3261D}",
    "{15b0bb4c-0f7d-11D1-b21f-00C04Fb9473f}",
    "{31430c59-bed1-11D1-8De8-00C04FC2E0C7}",
    "{819469D2-D0CF-11d1-8E0B-00C04FC2E0C7}",
    "{A9397D66-3ED3-11D1-8D99-00C04FC2E0C7}",
    "{B4B3AECB-DFD6-11d1-9DAA-00805F85CFE3}",
    "{D5C66BE1-C209-11d1-8DEC-00C04FC2E0C7}",
    "5a1547af-335f-4ee5-b81e-48afc4cc681a",
    "73bf00aa-f928-4a23-b598-cd8afb33d717",
    "0d67d0a5-4736-4a43-b642-e77f2105b3e2",
    "4f133b63-9c9e-4196-be49-83286adb466e",
    "178167bc-4ee3-403e-8430-a6434162db17",
    "E579AB5F-1CC4-44b4-BED9-DE0991FF0623",
    "0B5A2C52-3EB9-470a-96E2-6C6D4570E40F",
    "7966B4D8-4FDC-4126-A10B-39A3209AD251",
    "2155fee3-2419-4373-b102-6843707eb41f",
    "426C82B9-D74C-4873-BC90-28FC7BE0A32A",
    "4db26476-6787-4046-b836-e8412a9e8a27",
    "50EF4544-AC9F-4A8E-B21B-8A26180DB13F",
    "7efc002a-071f-4ce7-b265-f4b4263d2fd2",
    "889900c3-59f3-4c2f-ae21-a409ea01e605",
    "CBE0FED3-4B91-4E90-8354-8A8C84EC6872",
    "0E58372A-2CA5-4866-8443-988215E6EE1F",
    "3eb3c877-1f16-487c-9050-104dbcd66683",
    "F9717507-6651-4EDB-BFF7-AE615179BCCF",
    "0358b920-0ac7-461f-98f4-58e32cd89148",
    "057EEE47-2572-4AA1-88D7-60CE2149E33C",
    "c39ee728-d419-4bd4-a3ef-eda059dbd935",
    "B06B0CE5-689B-4AFD-B326-0A08A1A647AF",
    "a168aadc-1674-49da-ad4f-4f27df8760d0",
    "178167bc-4ee3-403e-8430-a6434162db17",
    "973d20d7-562d-44b9-b70b-5a0f49ccdf3f",
    "5a1547af-335f-4ee5-b81e-48afc4cc681a",
    "73bf00aa-f928-4a23-b598-cd8afb33d717",
    "0d67d0a5-4736-4a43-b642-e77f2105b3e2",
    "4f133b63-9c9e-4196-be49-83286adb466e",
    "AB8902B4-09CA-4BB6-B78D-A8F59079A8D5",
    "6E3D2E94-E6D8-4afd-AFDE-ABD26CA88BF5",
    "E5B8E079-EE6D-4E33-A438-C87F2E959254",
    "2C256447-3F0D-4CBB-9D12-575BB20CDA0A",
    "9DCC3CC8-8609-4863-BAD4-03601F4C65E8",
    "4C596AEC-8544-4082-BA9F-EB0A7D8E65C6",
    "7A7C3277-8F84-4636-95B2-EBB5507FF77E",
    "4E14FB9F-2E22-11D1-9964-00C04FBBB345",
    "64B8F404-A4AE-11D1-B7B6-00C04FB926AF",
    "609B954B-4FB6-11D1-9971-00C04FBBB345",
    "4FB6-11D1-9971-00C04FBBB345",
    "609B9555-4FB6-11D1-9971-00C04FBBB345",
    "609B9557-4FB6-11D1-9971-00C04FBBB345",
    "99CC098F-A48A-4E9C-8E58-965C0AFC19D5",
    "888C-11D1-B763-00C04FB926AF",
    "A0E8F279-888C-11D1-B763-00C04FB926AF",
    "A0E8F27A-888C-11D1-B763-00C04FB926AF",
    "4A6B0E16-2E38-11D1-9965-00C04FBBB345",
    "784121F1-62A6-4B89-855F-D65F296DE83A",
    "7FB7EA43-2D76-4EA8-8CD9-3DECC270295E",
    "DA538EE2-F4DE-11D1-B6BB-00805FC79216",
    "E0498C93-4EFE-11D1-9971-00C04FBBB345",
    "E341516B-2E32-11D1-9964-00C04FBBB345",
    "F89AC270-D4EB-11D1-B682-00805FC79216",
    "FB2B72A0-7A68-11D1-88F9-0080C7D771BF",
    "FB2B72A1-7A68-11D1-88F9-0080C7D771BF",
    "7A68-11D1-88F9-0080C7D771BF",
    "FB2C85F8-002F-48FB-8EAE-BE8254F790DF",
    "FB388AAA-567D-4024-AF8E-6E93EE748573",
    "FBC1D17D-C498-43A0-81AF-423DDD530AF6",
    "F4A07D70-2E25-11D1-9964-00C04FBBB345",
    "5B9F-11D1-8DD2-00AA004ABD5E",
    "FAF53CC4-BD73-4E36-83F1-2B23F46E513E",
    "26c409cc-ae86-11d1-b616-00805fc79216",
    "7701A9C3-BD68-438f-83E0-67BF4F53A422",
    "D5978650-5B9F-11D1-8DD2-00AA004ABD5E",
    "D5978640-5B9F-11D1-8DD2-00AA004ABD5E",
    "D5978630-5B9F-11D1-8DD2-00AA004ABD5E",
    "D5978620-5B9F-11D1-8DD2-00AA004ABD5E",
    "4E14FB90-2E22-11D1-9964-00C04FBBB345",
    "0343E2F4-86F6-11D1-B760-00C04FB926AF",
    "0771CB93-DA7C-44B5-8196-422E6A2FBC40",
    "07723EA8-4389-4A6B-BD2E-BF790EA24952",
    "36383E77-35C2-4B45-8277-329E4BEDF47F",
    "4A6B0E15-2E38-11D1-9965-00C04FBBB345",
    "D0565000-9DF4-11D1-A281-00C04FCA0AA7",
    "4E14FBA2-2E22-11D1-9964-00C04FBBB345",
    "7542E960-79C7-11D1-88F9-0080C7D771BF",
    "AB944620-79C6-11D1-88F9-0080C7D771BF",
    "CDBEC9C0-7A68-11D1-88F9-0080C7D771BF",
    "ecabafbc-7f19-11d2-978e-0000f8757e2a",
    "ecabafab-7f19-11d2-978e-0000f8757e2a",
    "ecabafac-7f19-11d2-978e-0000f8757e2a",
    "ecabafad-7f19-11d2-978e-0000f8757e2a",
    "ecabafae-7f19-11d2-978e-0000f8757e2a",
    "ecabafaf-7f19-11d2-978e-0000f8757e2a",
    "ecabafb0-7f19-11d2-978e-0000f8757e2a",
    "ecabafb1-7f19-11d2-978e-0000f8757e2a",
    "ecabafb2-7f19-11d2-978e-0000f8757e2a",
    "ecabafb3-7f19-11d2-978e-0000f8757e2a",
    "ecabafb4-7f19-11d2-978e-0000f8757e2a",
    "ecabafb5-7f19-11d2-978e-0000f8757e2a",
    "ecabafb6-7f19-11d2-978e-0000f8757e2a",
    "ecabafb7-7f19-11d2-978e-0000f8757e2a",
    "ecabafb9-7f19-11d2-978e-0000f8757e2a",
    "ecabafbc-7f19-11d2-978e-0000f8757e2a",
    "ecabafc0-7f19-11d2-978e-0000f8757e2a",
    "ecabafc2-7f19-11d2-978e-0000f8757e2a",
    "ecabafc3-7f19-11d2-978e-0000f8757e2a",
    "ecabafc4-7f19-11d2-978e-0000f8757e2a",
    "ecabafc6-7f19-11d2-978e-0000f8757e2a",
    "ecabafc7-7f19-11d2-978e-0000f8757e2a",
    "ecabafc9-7f19-11d2-978e-0000f8757e2a",
    "ecabafca-7f19-11d2-978e-0000f8757e2a",
    "ecabafcb-7f19-11d2-978e-0000f8757e2a",
    "ecabafcc-7f19-11d2-978e-0000f8757e2a",
    "ecabafcd-7f19-11d2-978e-0000f8757e2a",
    "ecabafce-7f19-11d2-978e-0000f8757e2a",
    "ecabafcf-7f19-11d2-978e-0000f8757e2a",
    "ecabafd0-7f19-11d2-978e-0000f8757e2a",
    "ECABAFD1-7F19-11D2-978E-0000F8757E2A",
    "ecabafd3-7f19-11d2-978e-0000f8757e2a",
    "ecabb0a8-7f19-11d2-978e-0000f8757e2a",
    "ecabb0aa-7f19-11d2-978e-0000f8757e2a",
    "ecabb0ab-7f19-11d2-978e-0000f8757e2a",
    "ecabb0ac-7f19-11d2-978e-0000f8757e2a",
    "ecabb0bd-7f19-11d2-978e-0000f8757e2a",
    "ecabb0be-7f19-11d2-978e-0000f8757e2a",
    "ecabb0bf-7f19-11d2-978e-0000f8757e2a",
    "ecabb0c0-7f19-11d2-978e-0000f8757e2a",
    "ECABB0C3-7F19-11D2-978E-0000F8757E2A",
    "ecabb0c4-7f19-11d2-978e-0000f8757e2a",
    "ecabb0c5-7f19-11d2-978e-0000f8757e2a",
    "ECABB0C6-7F19-11D2-978E-0000F8757E2A",
    "ecabb0c7-7f19-11d2-978e-0000f8757e2a",
    "ecabb0c8-7f19-11d2-978e-0000f8757e2a",
    "ECABB0C9-7F19-11D2-978E-0000F8757E2A",
    "ECABB0CA-7F19-11D2-978E-0000F8757E2A",
    "ECB17B16-24AF-41E2-864C-34FE5427FF37",
    "2A005C11-A5DE-11CF-9E66-00AA00A3F464",
    "40B92C37-5745-4872-96CE-24D0BE89763A",
    "455ACF57-5345-11D2-99CF-00C04F797BC9",
    "4B2E958D-0393-11D1-B1AB-00AA00BA3258",
    "51372af3-cae7-11cf-be81-00aa00a2fa25",
    "5cb66670-d3d4-11cf-acab-00a024a55aef",
    "71E38F91-7E88-11CF-9EDE-0080C78B7F89",
    "7998DC37-D3FE-487C-A60A-7701FCC70CC6",
    "A0E174B3-D26E-11D2-8F84-00805FC7BCD9",
    "ed6ae9cf-ad35-46b7-ac30-3f8b9eb5349f",
    "1BE1F766-5536-11D1-B726-00C04FB926AF",
    "4E14FBA2-2E22-11D1-9964-00C04FBBB345",
    "BB07BACD-CD56-4E63-A8FF-CBF0355FB9F4",
    "754A73E3-B0A5-4305-A45A-428186716507",
    "A87F050D-3FFD-4682-8E77-34E530624CB4",
    "EB521D7D-4095-4E61-88FB-BF25700F142A",
    "7548A939-2776-46CF-8F62-1D1F488DEDF0",
    "4486DF98-22A5-4F6B-BD5C-8CADCEC0A6DE",
    "2A11F42C-3E81-4ad4-9CBE-45579D89671A",
    "0B5A2C52-3EB9-470a-96E2-6C6D4570E40F",
    "E579AB5F-1CC4-44b4-BED9-DE0991FF0623",
    "4B2E958D-0393-11D1-B1AB-00AA00BA3258",
    "ecabafc6-7f19-11d2-978e-0000f8757e2a",
    "2A005C11-A5DE-11CF-9E66-00AA00A3F464",
    "71E38F91-7E88-11CF-9EDE-0080C78B7F89",
    "a41a4187-5a86-4e26-b40a-856f9035d9cb",
    "6EB22881-8A19-11D0-81B6-00A0C9231C29",
    "B43A0C1E-B63F-4691-B68F-CD807A45DA01",
    "34C1D1EC-9C33-4A71-B9DD-A6F2A9AAD950",
    "4590F811-1D3A-11D0-891F-00AA004B2E24",
    "55c92734-d682-4d71-983e-d6ec3f16059f",
    "807C1E6C-1D00-453f-B920-B61BB7CDD997",
    "179b8a65-b0f6-41d9-acea-12006ef9b32a",
    "msft:rm/algorithm/activedirectory/1.0",
    "msft:rm/algorithm/bios/4.0",
    "msft:rm/algorithm/flags/1.0",
    "msft:rm/algorithm/hwid/4.0",
    "msft:rm/algorithm/inherited/1.0",
    "msft:rm/algorithm/phone/1.0",
    "msft:rm/algorithm/pkey/2005",
    "msft:rm/algorithm/pkey/2009",
    "msft:rm/algorithm/pkey/detect",
    "msft:rm/algorithm/vmd/1.0",
    "msft:rm/algorithm/volume/1.0",
    "msft:spp/action/createprocess/1.0",
    "msft:spp/action/kernel/1.0",
    "msft:spp/action/reeval/1.0",
    "msft:spp/action/vlactivate/1.0",
    "msft:spp/ActionScheduler/1.0",
    "msft:spp/apihandler/object/activedirectorypublisher/1.0",
    "msft:spp/collector/global/1.0",
    "msft:spp/collector/kms/1.0",
    "msft:spp/licenseacquisition/payloadhandler/eul/1.0",
    "msft:spp/licenseacquisition/payloadhandler/pa/1.0",
    "msft:spp/licenseacquisition/payloadhandler/pkc/1.0",
    "msft:spp/licenseacquisition/payloadhandler/rac/1.0",
    "msft:spp/licenseacquisition/payloadhandler/spc/1.0",
    "msft:spp/licenseacquisition/sequence/1.0",
    "msft:spp/statecollector/pkey",
    "msft:spp/TaskScheduler/1.0",
    "msft:spp/volume/services/kms/1.0",
    "msft:spp/volume/services/kms/activationinfo/1.0",
    "msft:spp/windowsfunctionality/agent/7.0",
    "%windir%\system32\spp\tokens",
    "%windir%\system32\oem",
    "8C11EFA1-92C3-11D1-BC1E-00C04FA31489",
    "FC5988CF-6D6A-4812-ADD9-2DDE4F47346F",
    "C92A9617-0EAE-4235-BD2B-84540EF1FFA9",
    "c42d83ff-5958-4af4-a0dd-ba02fed39662",
    "28c9f48f-d244-45a8-842f-dc9fbc9b6e92",
    "96ab095a-9519-4f5c-81ee-c510b0a45463",
    "a676b545-4cfb-4306-a067-502d9a0f2220",
    "eb7428f5-ab1f-4322-a4cc-1f1a9b2c5e98"
)

# ============================================================================
# PROTECTED CONTAINER PATHS (Relative to Hive Root, Case-Insensitive)
# Prevents deleting critical Windows structural folders when walking up a level
# ============================================================================
$ProtectedList = @(
    "SYSTEM\CurrentControlSet\Control",
    "SOFTWARE\WOW6432Node\Classes\AppID",
    "CLSID",
    "TypeLib",
    "AppID",
    "Interface",
    "Record",
    "Component Categories",
    "MIME",
    "WOW6432Node",
    "WOW6432Node\CLSID",
    "WOW6432Node\TypeLib",
    "WOW6432Node\AppID",
    "WOW6432Node\Interface",
    "Software",
    "Software\Classes",
    "Software\Classes\CLSID",
    "Software\Classes\TypeLib",
    "Software\Classes\AppID",
    "Software\Classes\Interface",
    "Software\Classes\WOW6432Node",
    "Software\Classes\WOW6432Node\CLSID",
    "Software\Classes\WOW6432Node\TypeLib",
    "Software\Classes\WOW6432Node\AppID",
    "Software\Classes\WOW6432Node\Interface",
    "Software\WOW6432Node",
    "Software\Microsoft",
    "Software\Microsoft\Windows",
    "Software\Microsoft\Windows\CurrentVersion",
    "System",
    "System\CurrentControlSet",
    "System\CurrentControlSet\Services"
)

$ProtectedSet = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)
foreach ($p in $ProtectedList) { [void]$ProtectedSet.Add($p.Trim('\')) }

# Compile a single pre-built case-insensitive regex that matches GUIDs with or without curly braces
$CleanPatterns = $TargetGuids | ForEach-Object {
    $bareGuid = $_.Trim().Trim('{}')
    '\{?' + [regex]::Escape($bareGuid) + '\}?'
}
$RegexPattern = '(?i)(' + ($CleanPatterns -join '|') + ')'
$CompiledRegex = New-Object System.Text.RegularExpressions.Regex($RegexPattern, [System.Text.RegularExpressions.RegexOptions]::Compiled)

function Delete-RegistryTreeDirect {
    param(
        [Microsoft.Win32.RegistryKey]$RootHive,
        [string]$SubKeyPath,
        [Microsoft.Win32.RegistryView]$View
    )
    $fullPath = "$($RootHive.Name)\$SubKeyPath"
    try {
        $RootHive.DeleteSubKeyTree($SubKeyPath, $false)
        Write-Output "  [DELETED] $fullPath [$View]"
    } catch {
        $regFlag = if ($View -eq [Microsoft.Win32.RegistryView]::Registry64) { "/reg:64" } else { "/reg:32" }
        $out = & reg.exe delete "$fullPath" /f $regFlag 2>&1
        if ($LASTEXITCODE -eq 0) {
            Write-Output "  [DELETED via reg.exe] $fullPath [$View]"
        } else {
            Write-Output "  [FAILED] $fullPath [$View] -> $out"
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
        } catch {
            continue
        }

        Write-Host "==================================================" -ForegroundColor Cyan
        Write-Host "SCANNING HIVE: $($hive.Name) [$view]" -ForegroundColor Cyan
        Write-Host "==================================================" -ForegroundColor Cyan
        Write-Output "=================================================="
        Write-Output "SCANNING HIVE: $($hive.Name) [$view]"
        Write-Output "=================================================="

        $stack = New-Object System.Collections.Stack
        $stack.Push("")

        while ($stack.Count -gt 0) {
            $currentPath = $stack.Pop()
            try {
                $regKey = if ($currentPath -eq "") { $hive } else { $hive.OpenSubKey($currentPath, $false) }
                if (-not $regKey) { continue }

                $matched = $false
                $isDirectKeyMatch = $false
                $targetToDelete = ""
                $matchReason = ""

                # 1. Match key path directly against any of the GUIDs
                if ($currentPath -ne "") {
                    $m = $CompiledRegex.Match($currentPath)
                    if ($m.Success) {
                        $targetToDelete = $currentPath
                        $matched = $true
                        $isDirectKeyMatch = $true
                        $matchReason = "Matched KeyPath on '$($m.Value)' at '$($hive.Name)\$currentPath'"
                    }
                }

                # 2. Match (Default) via "" and all named values (names + data)
                if (-not $matched) {
                    $valNames = @("") + $regKey.GetValueNames()
                    foreach ($vName in $valNames) {
                        $displayVName = if ($vName -eq "") { "(Default)" } else { $vName }
                        $valData = $regKey.GetValue($vName, $null, [Microsoft.Win32.RegistryValueOptions]::DoNotExpandEnvironmentNames)

                        $mName = if ($vName -ne "") { $CompiledRegex.Match($vName) } else { [System.Text.RegularExpressions.Match]::Empty }
                        $mData = if ($valData -is [string]) { $CompiledRegex.Match($valData) } else { [System.Text.RegularExpressions.Match]::Empty }

                        if ($mName.Success -or $mData.Success) {
                            $hitStr = if ($mName.Success) { "ValueName '$displayVName' (matched '$($mName.Value)')" } else { "ValueData in '$displayVName' = '$valData' (matched '$($mData.Value)')" }
                            $lastSlash = $currentPath.LastIndexOf("\")
                            if ($lastSlash -gt 0) {
                                $targetToDelete = $currentPath.Substring(0, $lastSlash)
                                $matched = $true
                                $matchReason = "Matched $hitStr at '$($hive.Name)\$currentPath' -> walked up 1 level"
                            } else {
                                Write-Host "  [IGNORED ROOT HIT] $hitStr at '$($hive.Name)\$currentPath'" -ForegroundColor DarkGray
                                Write-Output "  [IGNORED ROOT HIT] $hitStr at '$($hive.Name)\$currentPath'"
                            }
                            break
                        }
                    }
                }

                # Check Depth Guard AND Protected Container Allowlist
                if ($matched) {
                    $cleanTarget = $targetToDelete.Trim('\')
                    $depth = ($cleanTarget -split "\\").Count
                    $fullTarget = "$($hive.Name)\$cleanTarget"

                    if ($ProtectedSet.Contains($cleanTarget)) {
                        Write-Host "  [SKIPPED PROTECTED] $fullTarget [$view]" -ForegroundColor Green
                        Write-Host "      Detail: $matchReason" -ForegroundColor DarkGray
                        Write-Output "  [SKIPPED PROTECTED] $fullTarget [$view] | $matchReason"
                    }
                    elseif ((-not $isDirectKeyMatch) -and ($depth -lt 2)) {
                        Write-Host "  [SKIPPED SHALLOW (Depth=$depth)] $fullTarget [$view]" -ForegroundColor Green
                        Write-Host "      Detail: $matchReason" -ForegroundColor DarkGray
                        Write-Output "  [SKIPPED SHALLOW (Depth=$depth)] $fullTarget [$view] | $matchReason"
                    }
                    else {
                        $regKey.Close()
                        if ($IsDryRun) {
                            # Console: Bright Yellow isolated path + DarkGray reason underneath
                            Write-Host "  [TARGET_ROOT] $fullTarget [$view]" -ForegroundColor Yellow
                            Write-Host "      Detail: $matchReason" -ForegroundColor DarkGray

                            # Log file: Isolated [TARGET_ROOT] line for instant findstr filtering
                            Write-Output "  [TARGET_ROOT] $fullTarget [$view]"
                            Write-Output "      Detail: $matchReason"
                        } else {
                            Write-Host "  [DELETING_ROOT] $fullTarget [$view]" -ForegroundColor Red
                            Write-Host "      Detail: $matchReason" -ForegroundColor DarkGray

                            Write-Output "  [DELETING_ROOT] $fullTarget [$view]"
                            Write-Output "      Detail: $matchReason"
                            Delete-RegistryTreeDirect -RootHive $hive -SubKeyPath $cleanTarget -View $view
                        }
                        continue
                    }
                }

                foreach ($sub in $regKey.GetSubKeyNames()) {
                    $nextPath = if ($currentPath -eq "") { $sub } else { "$currentPath\$sub" }
                    $stack.Push($nextPath)
                }
                $regKey.Close()
            } catch {
                Write-Host "  [ERROR] $($hive.Name)\$currentPath [$view] -> $($_.Exception.Message)" -ForegroundColor DarkGray
                Write-Output "  [ERROR] $($hive.Name)\$currentPath [$view] -> $($_.Exception.Message)"
            }
        }
        $hive.Close()
    }
}
