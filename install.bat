@echo off
setlocal enabledelayedexpansion

set "SCRIPT_DIR=%~dp0"
set "SKILLS_DIR=%SCRIPT_DIR%surveywork"
set "ALL_SKILLS=academic-pipeline paper-deep-reader paper-filter paper-prioritizer pdf-processor review-generator wos-parser"

if "%~1"=="" goto :usage
if "%~1"=="--help" goto :usage
if "%~1"=="-h" goto :usage

set "TARGET=%~1"
if not exist "%TARGET%" (
    echo [ERROR] 目标目录不存在: %TARGET%
    exit /b 1
)

:: resolve to absolute path
pushd "%TARGET%" >nul 2>&1 && set "TARGET=%CD%" && popd

set "DEST=%TARGET%\.claude\skills"
if not exist "%DEST%" mkdir "%DEST%"

:: determine skills
set "WITH_DEPS=0"
set "SELECTED="

shift
:parse
if "%~1"=="" goto :install
if "%~1"=="--with-deps" (
    set "WITH_DEPS=1"
    shift
    goto :parse
)
if "%~1"=="--skills" (
    set "SELECTED=%~2"
    shift
    shift
    goto :parse
)
shift
goto :parse

:install
if defined SELECTED (
    echo [INFO] 安装指定技能到 %DEST%/
    set "TO_INSTALL=%SELECTED:,= %"
) else (
    echo [INFO] 安装全部 7 个技能到 %DEST%/
    set "TO_INSTALL=%ALL_SKILLS%"
)

for %%s in (%TO_INSTALL%) do (
    if exist "%SKILLS_DIR%\%%s" (
        if exist "%DEST%\%%s" rmdir /s /q "%DEST%\%%s"
        xcopy /e /i /q "%SKILLS_DIR%\%%s" "%DEST%\%%s"
        echo [OK] %%s
    ) else (
        echo [ERROR] 未知技能: %%s
        exit /b 1
    )
)

if "%WITH_DEPS%"=="1" (
    echo [INFO] 安装 Python 依赖...
    pip install -r "%SKILLS_DIR%\requirements.txt"
)

echo.
echo [INFO] 完成。在 Claude Code 中试试: /wos-parser
exit /b 0

:usage
echo Usage: install.bat ^<target-project-dir^> [--skills a,b] [--with-deps]
echo.
echo   ^<target-project-dir^>   你的项目根目录
echo   --skills wos-parser      只安装指定技能（逗号分隔）
echo   --with-deps              同时安装 Python 依赖
echo.
echo Examples:
echo   install.bat C:\my-project
echo   install.bat C:\my-project --skills wos-parser,pdf-processor --with-deps
exit /b 0
