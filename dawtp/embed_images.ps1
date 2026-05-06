# Read index.html
$html = Get-Content -Path "index.html" -Raw

# Find all img src attributes with jpg files and replace with base64
$pattern = 'src="([^"]+\.jpg)"'
$matches_found = [regex]::Matches($html, $pattern)

foreach ($match in $matches_found) {
    $filename = $match.Groups[1].Value
    $filepath = Join-Path -Path (Get-Location) -ChildPath $filename
    if (Test-Path $filepath) {
        $bytes = [System.IO.File]::ReadAllBytes($filepath)
        $base64 = [Convert]::ToBase64String($bytes)
        $dataUri = "data:image/jpeg;base64,$base64"
        $html = $html.Replace('src="' + $filename + '"', 'src="' + $dataUri + '"')
        Write-Host "Embedded: $filename"
    } else {
        Write-Host "NOT FOUND: $filename"
    }
}

# Write output
Set-Content -Path "index_embedded.html" -Value $html -Encoding UTF8
Write-Host "Done! Saved as index_embedded.html"
