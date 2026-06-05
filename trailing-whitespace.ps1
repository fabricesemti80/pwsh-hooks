$changed = $false
foreach ($f in $args) {
    $content = [IO.File]::ReadAllText($f)
    $fixed = $content -replace '[ \t]+([\r\n])', '$1' -replace '[ \t]+$', ''
    if ($fixed -ne $content) {
        [IO.File]::WriteAllText($f, $fixed)
        $changed = $true
        Write-Host "Trimmed trailing whitespace: $f"
    }
}
if ($changed) { exit 1 }
