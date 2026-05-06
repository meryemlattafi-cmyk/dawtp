for ($i = 1; $i -le 20; $i++) {
    $file = "C:\Users\INMIZA\Documents\ecomerce tabel\commande_produit$i.html"
    $content = Get-Content $file -Raw
    $content = $content -replace '<table class="order-form-table"', '<form><table class="order-form-table"'
    $content = $content -replace '</table>\s*</td>\s*</tr>\s*</table>\s*</div>', '</table></form></td></tr></table></div>'
    Set-Content $file $content -Encoding UTF8
}