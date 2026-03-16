$content = Get-Content '.\index.html' -Raw
$styleStart = $content.IndexOf('<style>')
$styleEnd = $content.IndexOf('</style>')

if ($styleStart -eq -1 -or $styleEnd -eq -1) {
    Write-Host "No style tag found."
    exit
}

$css = $content.Substring($styleStart + 7, $styleEnd - $styleStart - 7)
$lines = $css -split "`r`n|`n"

$depth = 0
$lastOpenLine = -1

for ($i = 0; $i -lt $lines.Length; $i++) {
    $line = $lines[$i]
    for ($j = 0; $j -lt $line.Length; $j++) {
        $c = $line[$j]
        if ($c -eq '{') {
            $depth++
            $lastOpenLine = $i + 1
        }
        elseif ($c -eq '}') {
            $depth--
            if ($depth -lt 0) {
                Write-Host "Extra closing brace at CSS line $($i + 1)"
                $depth = 0
            }
        }
    }
}

Write-Host "Final depth: $depth. Last open brace was around CSS line $lastOpenLine"
