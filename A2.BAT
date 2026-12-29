@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion

:: Generate the ASCII Escape character (0x1B)
for /f %%a in ('echo prompt $E^| cmd') do set "ESC=%%a"

:: Define Wolfenstein 3D VGA Palette
set "BG_TEAL=%ESC%[48;2;0;64;64m"
set "BOX_GRAY=%ESC%[48;2;168;168;168m"
set "TEXT_BLACK=%ESC%[38;2;0;0;0m"
set "SHADOW_DARK=%ESC%[38;2;84;84;84m"
set "HIGHLIGHT_WHITE=%ESC%[38;2;255;255;255m"
set "BAR_EMPTY=%ESC%[48;2;40;40;40m"
set "RESET=%ESC%[0m"

:: Hide cursor and clear screen
<nul set /p "=%ESC%[?25l%ESC%[2J"

:: Fill 80x24 screen area with VGA Teal
set "BLANK_LINE=                                                                                "
for /l %%r in (1,1,24) do (
    <nul set /p "=%ESC%[%%r;1H%BG_TEAL%%BLANK_LINE%"
)

:: Draw 3D beveled dialog box (with even 34-char interior)
<nul set /p "=%ESC%[9;22H%BOX_GRAY%%HIGHLIGHT_WHITE%╔══════════════════════════════════%SHADOW_DARK%╗"
<nul set /p "=%ESC%[10;22H%HIGHLIGHT_WHITE%║                                  %SHADOW_DARK%║"
<nul set /p "=%ESC%[11;22H%HIGHLIGHT_WHITE%║%TEXT_BLACK%           GET PSYCHED            %SHADOW_DARK%║"
<nul set /p "=%ESC%[12;22H%HIGHLIGHT_WHITE%║                                  %SHADOW_DARK%║"
<nul set /p "=%ESC%[13;22H%HIGHLIGHT_WHITE%║  %BAR_EMPTY%                              %BOX_GRAY%  %SHADOW_DARK%║"
<nul set /p "=%ESC%[14;22H%HIGHLIGHT_WHITE%║                                  %SHADOW_DARK%║"
<nul set /p "=%ESC%[15;22H%HIGHLIGHT_WHITE%╚%SHADOW_DARK%══════════════════════════════════╝"

:: Animate 30 blocks in a SINGLE PowerShell instance (~5 seconds total)
powershell -NoProfile -Command "$e=[char]27; $b=[char]0x2588; 1..30 | ForEach-Object { $c=24+$_; Write-Host -NoNewline \"$e[13;${c}H$e[48;2;40;40;40m$e[38;2;200;0;0m$b\"; Start-Sleep -Milliseconds 155 }; Write-Host -NoNewline \"$e[13;54H$e[38;2;252;252;84m$b\"; Start-Sleep -Milliseconds 200"

:: Reset colors, restore cursor, and clean exit
<nul set /p "=%RESET%%ESC%[25;1H%ESC%[?25h"
echo.

@ECHO OFF
echo                *********************************************************************
echo                ********** MeKLiN Method A1 DeSTRoYeR KIT FOR WINDOWS v3.1 **********
echo                *********************************************************************
SET SCRIPTPATH=%~DP0
ECHO LOCATION OF .BAT FILE: %SCRIPTPATH%
ECHO YOUR NAME IS:
echo %userprofile%
C:\WINDOWS\SYSTEM32\WHOAMI.EXE /USER
echo.
echo.
echo [1] Run All
echo [0] Exit
echo.
set /P c=Press a key then press Enter: 
if /I "%c%" EQU "1" goto :all
if /I "%c%" EQU "0" goto :somewhere_else
:all
:choice
set /P c=Are you sure you want to delete a lot of stuff? press key [Y/N] then press ENTER 
if /I "%c%" EQU "Y" goto :somewhere
if /I "%c%" EQU "N" goto :somewhere_else
goto :choice
:somewhere
REG DELETE HKEY_LOCAL_MACHINE\SOFTWARE\AMDLOG /F
reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" /v ParseAutoexec /f
START /WAIT %SCRIPTPATH%\APPDELETER.BAT
START /WAIT %SCRIPTPATH%\CHAINGENERATOR3.BAT

cls
echo.
echo.
echo.
echo *** If you are reading this all the scripts ran successfully. ***
echo *** Now running final services disabler .BAT file! ***
echo *** After that, you can become the Administrator if you want to. ***
echo.
echo                         [Lovingly hand-edited by MeKLiN Method]  stumblechat.com/room/meatspace
echo                         [Dec. 28 2026: MEANT TO BE RUN ON C:\ ]  youtube.com/indicator27
echo                         [       with NSUDO.EXE                ]  youtube.com/genjiaeneid
echo                         [       github.com/meklin2            ]  archive.org/details/@meklin
echo                         [       github.com/meklin2/A1         ]  facebook.com/DrMeklin
echo.
echo.
pause
START /WAIT %SCRIPTPATH%\SSSERV.BAT
echo APPDELETER.BAT COMPLETED
echo CHAINGENERATOR3.BAT COMPLETED
echo ALL TASKS COMPLETED
echo lag loading profile on windows boot? press Ctrl Alt Del
goto :somewhere_else
goto :choice2
:somewhere_else
echo BYE!
pause
