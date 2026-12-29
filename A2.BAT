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
