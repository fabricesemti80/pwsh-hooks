# Warn-only: reports files with mixed line endings but does not fail (exit 0).
foreach ($f in $args) {
    $content = [IO.File]::ReadAllText($f)
    if ($content -match '\r\n' -and $content -match '(?<!\r)\n') {
        Write-Host "Mixed line endings: $f"
    }
}
exit 0
