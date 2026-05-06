$base = 'c:/Users/INMIZA/Documents/ecomerce tabel'

$products = @(
  @{n=1;  name='Red Rose';          img='photo_5857143693398183413_y.jpg';          ref='PROD001'; price='350 DA'},
  @{n=2;  name='Pink Rose';         img='photo_5857143693398183414_y.jpg';          ref='PROD002'; price='300 DA'},
  @{n=3;  name='White Rose';        img='photo_5857143693398183415_y.jpg';          ref='PROD003'; price='320 DA'},
  @{n=4;  name='Yellow Rose';       img='photo_5857143693398183417_y.jpg';          ref='PROD004'; price='280 DA'},
  @{n=5;  name='Orange Rose';       img='photo_5857143693398183416_y.jpg';          ref='PROD005'; price='310 DA'},
  @{n=6;  name='Red Tulip';         img='photo_5859395493211868327_y (1).jpg';      ref='PROD006'; price='250 DA'},
  @{n=7;  name='Purple Tulip';      img='photo_5859395493211868328_y.jpg';          ref='PROD007'; price='270 DA'},
  @{n=8;  name='White Tulip';       img='photo_5859395493211868329_x.jpg';          ref='PROD008'; price='240 DA'},
  @{n=9;  name='Yellow Tulip';      img='photo_5859395493211868331_y.jpg';          ref='PROD009'; price='260 DA'},
  @{n=10; name='Pink Tulip';        img='photo_5859395493211868330_y.jpg';          ref='PROD010'; price='230 DA'},
  @{n=11; name='Colorful Bouquet';  img='photo_5859395493211868362_y.jpg';          ref='PROD011'; price='800 DA'},
  @{n=12; name='Rose Bouquet';      img='photo_5859395493211868363_y.jpg';          ref='PROD012'; price='950 DA'},
  @{n=13; name='Mixed Bouquet';     img='photo_5859395493211868367_y.jpg';          ref='PROD013'; price='750 DA'},
  @{n=14; name='Mini Bouquet';      img='photo_5859395493211868365_y.jpg';          ref='PROD014'; price='500 DA'},
  @{n=15; name='Luxury Bouquet';    img='photo_5859395493211868366_y.jpg';          ref='PROD015'; price='1200 DA'},
  @{n=16; name='Bridal Bouquet';    img='photo_5859395493211868372_y.jpg';          ref='PROD016'; price='2000 DA'},
  @{n=17; name='Flower Crown';      img='photo_5859395493211868369_y (1).jpg';      ref='PROD017'; price='1500 DA'},
  @{n=18; name='Arch Decoration';   img='photo_5859395493211868371_y.jpg';          ref='PROD018'; price='900 DA'},
  @{n=19; name='Boutonnieres';      img='photo_5859395493211868370_y.jpg';          ref='PROD019'; price='3500 DA'}
)

foreach ($p in $products) {
  $html = @"
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Order $($p.name) - Flower Shop</title>
</head>
<body>
<h1>Order Product</h1>
<table border="1" cellpadding="10" cellspacing="0" width="100%">
  <tr>
    <td width="40%" valign="top" align="center">
      <img src="$($p.img)" alt="Product Image" width="300" height="300">
    </td>
    <td width="60%" valign="top">
      <table border="0" cellpadding="5" cellspacing="0" width="100%">
        <tr><td width="40%">Seller Name:</td><td width="60%"><input type="text" name="seller_name" disabled value="Flower Shop" /></td></tr>
        <tr><td>Product Name:</td><td><input type="text" name="product_name" disabled value="$($p.name)" /></td></tr>
        <tr><td>Reference:</td><td><input type="text" name="product_reference" disabled value="$($p.ref)" /></td></tr>
        <tr><td>Price:</td><td><input type="text" name="price" disabled value="$($p.price)" /></td></tr>
        <tr>
          <td>Color:</td>
          <td>
            <input type="checkbox" name="color" value="Red"> Red
            <input type="checkbox" name="color" value="Pink"> Pink
            <input type="checkbox" name="color" value="White"> White
            <input type="checkbox" name="color" value="Yellow"> Yellow
          </td>
        </tr>
        <tr><td>Quantity:</td><td><input type="number" name="quantity" min="1" value="1" required></td></tr>
        <tr><td colspan="2"><button type="reset">Cancel</button> <button type="submit">Send Order</button></td></tr>
      </table>
    </td>
  </tr>
</table>
</body>
</html>
"@
  $path = Join-Path $base "commande_produit$($p.n).html"
  Set-Content -Path $path -Value $html -Encoding UTF8
  Write-Host "Created commande_produit$($p.n).html"
}
