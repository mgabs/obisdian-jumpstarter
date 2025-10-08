# Obsidian Vault Setup Script for Windows
# Automates the configuration of the optimized 17-plugin setup

Write-Host "🚀 Setting up Obsidian Vault with optimized configuration..." -ForegroundColor Green
Write-Host ""

# Load configuration
$config = Get-Content "obsidian-config.json" | ConvertFrom-Json

Write-Host "📁 Creating folder structure..." -ForegroundColor Yellow

# Create folder structure
$config.folders.PSObject.Properties | ForEach-Object {
    $folderPath = $_.Value
    if (-not (Test-Path $folderPath)) {
        New-Item -ItemType Directory -Path $folderPath -Force | Out-Null
        Write-Host "  ✅ Created: $folderPath" -ForegroundColor Green
    } else {
        Write-Host "  ⚠️  Exists: $folderPath" -ForegroundColor Yellow
    }
}

# Create README files for each folder
$folderReadmes = @{
    "00-Inbox/" = "Quick capture point for new items"
    "01-Daily/" = "Daily notes and planning"
    "02-Weekly/" = "Weekly planning and review"
    "03-Monthly/" = "Monthly planning and review"
    "04-Yearly/" = "Yearly planning and review"
    "04-Projects/" = "Active project management"
    "05-People/" = "People and contact management"
    "06-Meetings/" = "Meeting notes and records"
    "07-Knowledge/" = "Knowledge base and reference"
    "08-Study/" = "Study materials and notes"
    "10-Attachments/" = "Images, files, and media"
    "templates/" = "Note templates and automation"
    "12-Archive/" = "Archived and completed items"
}

$folderReadmes.GetEnumerator() | ForEach-Object {
    $readmePath = Join-Path $_.Key "README.md"
    if (-not (Test-Path $readmePath)) {
        $content = "# $($_.Key.Replace('/', ''))`n`n$($_.Value)`n"
        Set-Content -Path $readmePath -Value $content
        Write-Host "  ✅ Created README: $readmePath" -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "🔌 Plugin Configuration Summary:" -ForegroundColor Cyan
Write-Host "  Core Plugins: 6" -ForegroundColor White
Write-Host "  Community Plugins: 11" -ForegroundColor White
Write-Host "  Total Plugins: 17" -ForegroundColor White

Write-Host ""
Write-Host "📋 Next Steps:" -ForegroundColor Yellow
Write-Host "1. Open Obsidian and create a new vault in this directory" -ForegroundColor White
Write-Host "2. Go to Settings → Community plugins" -ForegroundColor White
Write-Host "3. Toggle 'Community plugins' ON" -ForegroundColor White
Write-Host "4. Install the plugins listed in the configuration" -ForegroundColor White
Write-Host "5. Configure each plugin using the settings in obsidian-config.json" -ForegroundColor White
Write-Host "6. Set up hotkeys as specified in the configuration" -ForegroundColor White

Write-Host ""
Write-Host "📚 Documentation:" -ForegroundColor Cyan
Write-Host "- Plugin Setup Guide: how-to/PLUGIN_SETUP.md" -ForegroundColor White
Write-Host "- Quick Add Workflow: how-to/QUICK_ADD_WORKFLOW.md" -ForegroundColor White
Write-Host "- Obsidian Guide: how-to/OBSIDIAN_GUIDE.md" -ForegroundColor White

Write-Host ""
Write-Host "✅ Setup script completed!" -ForegroundColor Green
Write-Host "🎯 Your optimized Obsidian vault is ready for maximum productivity!" -ForegroundColor Green
