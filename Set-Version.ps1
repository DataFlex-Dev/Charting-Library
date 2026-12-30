# Sets the library version. Run before packing or pushing a release:
#   powershell -ExecutionPolicy Bypass -File Set-Version.ps1 1.1.0
#
# Updates Library/Charts.sws and the ?v= on the ChartBase.js import in every renderer.
# Without a new ?v=, browsers can combine a new renderer with a cached, older ChartBase.js.
param(
    [Parameter(Mandatory)]
    [ValidatePattern('^\d+\.\d+\.\d+$')]
    [string]$Version
)
$ErrorActionPreference = 'Stop'

function Get-UpdatedText($Path, $Pattern, $Prefix = '') {
    $text = [IO.File]::ReadAllText($Path)
    $count = [regex]::Matches($text, $Pattern).Count
    if ($count -ne 1) { throw "Expected 1 version location in $Path, found $count. Nothing was changed." }
    [regex]::Replace($text, $Pattern, ('${1}' + $Prefix + $Version + '"'))
}

$library = Join-Path $PSScriptRoot 'Library'
$renderers = @(Get-ChildItem (Join-Path $library 'AppHtml\Charts') -Recurse -Filter '*Renderer.js')
if (!$renderers) { throw 'No renderers found. Nothing was changed.' }

# Prepare every file before writing any, so a failed check leaves the version numbers untouched
$updates = [ordered]@{}
$sws = Join-Path $library 'Charts.sws'
$updates[$sws] = Get-UpdatedText $sws '("version"\s*:\s*")[^"]*"'
foreach ($file in $renderers) {
    $updates[$file.FullName] = Get-UpdatedText $file.FullName '(from\s+"\.\./ChartBase/ChartBase\.js)(?:\?v=[^"]*)?"' '?v='
}

foreach ($path in $updates.Keys) {
    [IO.File]::WriteAllText($path, $updates[$path])
    Write-Host "$Version  $path"
}
