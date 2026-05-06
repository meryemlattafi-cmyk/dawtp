for ($i = 1; $i -le 20; $i++) {
    $cmdFile = "C:\Users\INMIZA\Documents\ecomerce tabel\command_product$i.cmd"
    $htmlFile = "C:\Users\INMIZA\Documents\ecomerce tabel\commande_produit$i.html"
    if (Test-Path $cmdFile) {
        $content = Get-Content $cmdFile -Raw
        Set-Content $htmlFile $content -Encoding UTF8
        Write-Host "Updated commande_produit$i.html"
    }
}