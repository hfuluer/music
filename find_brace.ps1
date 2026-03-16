$content = Get-Content '.\index.html' -Raw
$styleStart = $content.IndexOf('<style>')
$styleEnd = $content.IndexOf('</style>')

$css = $content.Substring($styleStart + 7, $styleEnd - $styleStart - 7)
$lines = $css -split "`r`n|`n"

$stack = New-Object System.Collections.Generic.Stack[int]

for ($i = 0; $i -lt $lines.Length; $i++) {
    $line = $lines[$i]
    for ($j = 0; $j -lt $line.Length; $j++) {
        $c = $line[$j]
        if ($c -eq '{') {
            $stack.Push($i + 1)
        }
        elseif ($c -eq '}') {
            if ($stack.Count -gt 0) {
                $null = $stack.Pop()
            }
            else {
                Write-Host "Extra closing brace at CSS line $($i + 1)"
            }
        }
    }
}

Write-Host "Unclosed braces opened at CSS lines:"
foreach ($line in $stack) {
    Write-Host "HTML line approx: $($line + 8)"
}
