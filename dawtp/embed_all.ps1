# Embed images as Base64 in all HTML files and copy to Desktop
$sourceDir = "c:\Users\INMIZA\Documents\ecomerce tabel"
$destDir = "c:\Users\INMIZA\Desktop\ecomerce_embedded"

# Create destination folder
if (-not (Test-Path $destDir)) {
    New-Item -ItemType Directory -Path $destDir | Out-Null
}

$htmlFiles = Get-ChildItem -Path $sourceDir -Filter "*.html" -Recurse
$htmlFiles += Get-ChildItem -Path $sourceDir -Filter "*.HTML" -Recurse

foreach ($file in $htmlFiles) {
    $html = Get-Content -Path $file.FullName -Raw
    $pattern = 'src="([^"]+\.(jpg|jpeg|png|gif|webp))"'
    $ms = [regex]::Matches($html, $pattern, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
    
    foreach ($m in $ms) {
        $fn = $m.Groups[1].Value
        # Try relative to source dir
        $fp = Join-Path $sourceDir $fn
        if (Test-Path $fp) {
            $ext = [System.IO.Path]::GetExtension($fn).ToLower().TrimStart('.')
            if ($ext -eq 'jpg') { $ext = 'jpeg' }
            $bytes = [System.IO.File]::ReadAllBytes($fp)
            $b64 = [Convert]::ToBase64String($bytes)
            $dataUri = "data:image/$ext;base64,$b64"
            $html = $html.Replace('src="' + $fn + '"', 'src="' + $dataUri + '"')
            Write-Host "  Embedded: $fn in $($file.Name)"
        }
    }
    
    $outPath = Join-Path $destDir $file.Name
    Set-Content -Path $outPath -Value $html -Encoding UTF8
    Write-Host "Saved: $($file.Name)"
}

Write-Host ""
Write-Host "ALL DONE! Files saved to: $destDir"
