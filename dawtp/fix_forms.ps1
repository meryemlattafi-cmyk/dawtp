Get-ChildItem 'C:\Users\INMIZA\Documents\ecomerce tabel\commande_produit*.html' | ForEach-Object {
    $content = Get-Content $_.FullName -Raw
    $content = $content -replace '<table border="0" cellpadding="5" cellspacing="0" width="100%">', '<form action="#" method="post"><table border="0" cellpadding="5" cellspacing="0" width="100%">'
    $content = $content -replace '</table>\s*</td>\s*</tr>\s*</table>', '</table></form></td></tr></table>'
    Set-Content $_.FullName $content -Encoding UTF8
}