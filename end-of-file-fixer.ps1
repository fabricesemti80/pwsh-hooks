$changed = $false
foreach ($f in $args) {
    $bytes = [IO.File]::ReadAllBytes($f)
    if ($bytes.Length -eq 0) { continue }

    # Find last non-newline byte
    $end = $bytes.Length - 1
    while ($end -ge 0 -and ($bytes[$end] -eq 0x0A -or $bytes[$end] -eq 0x0D)) {
        $end--
    }

    # Build fixed: content up to last non-newline byte + single LF
    if ($end -lt 0) {
        $fixed = [byte[]]@(0x0A)
    } else {
        $fixed = New-Object byte[] ($end + 2)
        [Array]::Copy($bytes, $fixed, $end + 1)
        $fixed[$end + 1] = 0x0A
    }

    if (-not [System.Linq.Enumerable]::SequenceEqual([byte[]]$bytes, [byte[]]$fixed)) {
        [IO.File]::WriteAllBytes($f, $fixed)
        $changed = $true
        Write-Host "Fixed end of file: $f"
    }
}
if ($changed) { exit 1 }
