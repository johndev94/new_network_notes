$ErrorActionPreference = 'Stop'
$vault = Split-Path -Parent $PSScriptRoot
$settings = Join-Path $vault '.obsidian'
$people = 'John', 'Sami', 'Sean'
Write-Output "Setting up Obsidian vault: $vault"
$rules = foreach ($person in $people) {
    [pscustomobject]@{ folder = "$person/Notes"; template = "$person/Templates/$person - Reference Note.md" }
    [pscustomobject]@{ folder = "$person/Call Logs"; template = 'John/Templates/Calls.md' }
    $bugTemplate = "$person/Templates/$person - Bug Report.md"
    if ($person -eq 'John' -and (Test-Path -LiteralPath (Join-Path $vault 'John/Templates/Bug Report.md'))) {
        $bugTemplate = 'John/Templates/Bug Report.md'
    }
    [pscustomobject]@{ folder = "$person/Bug Report"; template = $bugTemplate }
}
foreach ($rule in $rules) {
    if (!(Test-Path -LiteralPath (Join-Path $vault $rule.template) -PathType Leaf)) {
        throw "Missing $($rule.template). Run setup from a complete shared checkout."
    }
}

function Read-Settings($path) {
    if (Test-Path -LiteralPath $path) {
        return (Get-Content -Raw -LiteralPath $path | ConvertFrom-Json)
    }
    return [pscustomobject]@{}
}

function Write-Settings($path, $value) {
    $json = ConvertTo-Json -InputObject $value -Depth 30
    [IO.File]::WriteAllText($path, $json + [Environment]::NewLine, [Text.UTF8Encoding]::new($false))
}

$templater = Join-Path $settings 'plugins/templater-obsidian'
$theme = Join-Path $settings 'themes/Dark Moss'
$snippets = Join-Path $settings 'snippets'
New-Item -ItemType Directory -Path $templater, $theme, $snippets -Force | Out-Null

Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'Dark-Moss/theme.css'), (Join-Path $PSScriptRoot 'Dark-Moss/manifest.json') -Destination $theme
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'clear-headings.css') -Destination $snippets

$appearancePath = Join-Path $settings 'appearance.json'
$appearance = Read-Settings $appearancePath
$appearance | Add-Member -NotePropertyName cssTheme -NotePropertyValue 'Dark Moss' -Force
$appearance | Add-Member -NotePropertyName theme -NotePropertyValue 'obsidian' -Force
$appearance | Add-Member -NotePropertyName accentColor -NotePropertyValue '#9b8ae0' -Force
$enabledSnippets = @($appearance.enabledCssSnippets | Where-Object { $_ -and $_ -ne 'clear-headings' }) + 'clear-headings'
$appearance | Add-Member -NotePropertyName enabledCssSnippets -NotePropertyValue $enabledSnippets -Force
Write-Settings $appearancePath $appearance

Write-Output 'Applied Dark Moss, heading colors, and the purple accent.'

$version = '2.27.0'
foreach ($asset in 'manifest.json', 'main.js', 'styles.css') {
    $path = Join-Path $templater $asset
    if (!(Test-Path -LiteralPath $path -PathType Leaf)) {
        Write-Output "Downloading Templater $version $asset..."
        Invoke-WebRequest -UseBasicParsing -Uri "https://github.com/SilentVoid13/Templater/releases/download/$version/$asset" -OutFile "$path.download"
        Move-Item -LiteralPath "$path.download" -Destination $path
    }
}
$manifest = Read-Settings (Join-Path $templater 'manifest.json')
$installedVersion = [version]$manifest.version
$configPath = Join-Path $templater 'data.json'
$config = Read-Settings $configPath
$otherRules = @($config.folder_templates | Where-Object { $_ -and $_.folder -notin $rules.folder })
$config | Add-Member -NotePropertyName templates_folder -NotePropertyValue 'John/Templates' -Force
$config | Add-Member -NotePropertyName trigger_on_file_creation_mode -NotePropertyValue 'folder' -Force
if ($installedVersion -le [version]'2.16.2') {
    $config | Add-Member -NotePropertyName trigger_on_file_creation -NotePropertyValue $true -Force
}
$config | Add-Member -NotePropertyName enable_folder_templates -NotePropertyValue $true -Force
$config | Add-Member -NotePropertyName enable_file_templates -NotePropertyValue $false -Force
$config | Add-Member -NotePropertyName folder_templates -NotePropertyValue @($rules + $otherRules) -Force
Write-Settings $configPath $config

$pluginListPath = Join-Path $settings 'community-plugins.json'
$plugins = @()
if (Test-Path -LiteralPath $pluginListPath) {
    $plugins = @(Get-Content -Raw -LiteralPath $pluginListPath | ConvertFrom-Json)
}
$plugins = @($plugins | Where-Object { $_ -and $_ -notin ('auto-template-trigger', 'templater-obsidian') }) + 'templater-obsidian'
Write-Settings $pluginListPath $plugins
Write-Output "Configured $($rules.Count) folder rules for Templater $installedVersion."
Write-Output 'Reopen this exact vault. In Settings > Community plugins, check that Templater is enabled.'
Write-Output 'In Settings > Templater > File creation, enable Trigger Templater on new file creation on this device. Review its prompt and verify Folder templates is selected.'
