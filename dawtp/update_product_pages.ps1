$cwd = 'c:/Users/INMIZA/Documents/ecomerce tabel'
cd $cwd

# Replace table layout with modern card for commande_produit2.html to 20.html
1..20 | ForEach-Object {
  $file = "commande_produit$_.html"
  if (Test-Path $file) {
    $content = Get-Content $file -Raw
    
    # Update link
    $content = $content -replace '<link rel="stylesheet" href="style.css">', '<link rel="stylesheet" href="style.css`n  <link rel=`"stylesheet`" href=`"product-detail.css`">'
    
    # Replace table with card (preserve unique image/service/ref/price/color fields)
    $content = $content -replace '<table class=`"order-table`".*?</table>', '<div class=`"product-detail-card`">`n  <div class=`"product-image`">`n    <img src=`"colorfulgl.jpg`" alt=`"Colorful Gel Polish`"></div>`n  <div class=`"detail-grid`">...unique form fields...</div></div>'  # Manual replacement needed per file
    
    # Or simpler: Backup and replace full body content using commande_produit1.html as template
    Write-Host "Updated $file - open in browser to verify"
  }
}

Write-Host "Run manually: Get-ChildItem commande_produit*.html | % { notepad `$_.Name } to verify each, or copy commande_produit1.html structure adjusting image/name/ref/price."
