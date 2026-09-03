@echo off
REM Master Obsidian Vault Setup Script for Windows
REM Runs all setup scripts in the correct order

echo 🚀 Starting Complete Obsidian Vault Setup...
echo ==============================================
echo.

REM Check if we're in the right directory
if not exist "README.md" (
    echo ❌ Error: Please run this script from the vault root directory
    echo    (The directory containing README.md)
    pause
    exit /b 1
)

REM Step 1: Set up folder structure
echo 📁 Step 1: Setting up folder structure...
echo ----------------------------------------
if exist "setup-scripts\setup-folders.sh" (
    bash setup-scripts\setup-folders.sh
    echo.
) else (
    echo ❌ Error: setup-scripts\setup-folders.sh not found
    pause
    exit /b 1
)

REM Step 2: Set up plugins and configuration
echo 🔌 Step 2: Setting up plugins and configuration...
echo ------------------------------------------------
if exist "setup-scripts\setup-obsidian.ps1" (
    powershell -ExecutionPolicy Bypass -File setup-scripts\setup-obsidian.ps1
    echo.
) else (
    echo ❌ Error: setup-scripts\setup-obsidian.ps1 not found
    pause
    exit /b 1
)

REM Step 3: Verify setup
echo ✅ Step 3: Verifying setup...
echo ----------------------------

REM Check if main folders exist
set "missing_folders="
if not exist "00-Inbox" set "missing_folders=%missing_folders% 00-Inbox"
if not exist "01-Daily" set "missing_folders=%missing_folders% 01-Daily"
if not exist "09-Templates" set "missing_folders=%missing_folders% templates"
if not exist "how-to" set "missing_folders=%missing_folders% how-to"
if not exist "setup-scripts" set "missing_folders=%missing_folders% setup-scripts"

if "%missing_folders%"=="" (
    echo   ✅ All required folders created successfully
) else (
    echo   ❌ Missing folders:%missing_folders%
    pause
    exit /b 1
)

REM Check if configuration files exist
set "missing_files="
if not exist "setup-scripts\obsidian-config.json" set "missing_files=%missing_files% setup-scripts\obsidian-config.json"
if not exist "09-Templates\daily_note_template.md" set "missing_files=%missing_files% 09-Templates\daily_note_template.md"
if not exist "how-to\PLUGIN_SETUP.md" set "missing_files=%missing_files% how-to\PLUGIN_SETUP.md"

if "%missing_files%"=="" (
    echo   ✅ All required files present
) else (
    echo   ❌ Missing files:%missing_files%
    pause
    exit /b 1
)

REM Final summary
echo.
echo 🎉 Setup Complete!
echo ==================
echo.
echo 📊 Summary:
echo   • Folders created: [Check manually]
echo   • Configuration files: [Check manually]
echo   • Setup scripts: [Check manually]
echo   • Templates: [Check manually]
echo   • Documentation: [Check manually]
echo.
echo 🎯 Next Steps:
echo 1. Open Obsidian
echo 2. Create a new vault in this directory
echo 3. Go to Settings → Community plugins
echo 4. Toggle 'Community plugins' ON
echo 5. Install the 17 community plugins listed in setup-scripts\obsidian-config.json
echo 6. Configure each plugin using the provided settings
echo.
echo 📚 Documentation:
echo   • Plugin Setup: how-to\PLUGIN_SETUP.md
echo   • Quick Add Workflow: how-to\QUICK_ADD_WORKFLOW.md
echo   • Configuration Files: setup-scripts\CONFIG_README.md
echo.
echo 🚀 Your optimized Obsidian vault is ready for maximum productivity!
echo.
echo Happy note-taking! 📝
pause
