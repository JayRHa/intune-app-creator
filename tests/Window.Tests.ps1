# Load the actual window without running installation or management actions.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName PresentationFramework
$root = Split-Path $PSScriptRoot -Parent
foreach ($library in 'MaterialDesignColors.dll', 'MaterialDesignThemes.Wpf.dll') {
    $path = Join-Path $root "libaries\$library"
    if (Test-Path $path) { [void][Reflection.Assembly]::LoadFrom($path) }
}
[xml]$source = Get-Content -LiteralPath (Join-Path $root 'xaml/ui.xaml') -Raw
$reader = New-Object System.Xml.XmlNodeReader $source
$window = [Windows.Markup.XamlReader]::Load($reader)
try {
    if (-not ($window -is [Windows.Window])) { throw 'Window not loaded' }
    $window.ShowInTaskbar = $false
    $window.Show()
    $window.UpdateLayout()
    if (-not $window.IsLoaded) { throw 'Window did not load' }
} finally {
    $window.Close()
    $reader.Close()
}
if ($window.IsVisible) { throw 'Window did not close' }
Write-Host 'Window loaded and closed'
