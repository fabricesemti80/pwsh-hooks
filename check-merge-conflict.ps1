$found = $false
foreach ($f in $args) {
    $hits = Select-String -Path $f -Pattern '^(<{7}|={7}|>{7})' -CaseSensitive
    foreach ($hit in $hits) {
        Write-Host "Merge conflict marker in ${f} line $($hit.LineNumber): $($hit.Line)"
        $found = $true
    }
}
if ($found) { exit 1 }
