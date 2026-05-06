# Script to update commande_produit2.html to 20.html to match the structure of commande_produit1.html

$cwd = 'C:\Users\INMIZA\Documents\ecomerce tabel'
Set-Location $cwd

# Template from commande_produit1.html
$templateHead = @"
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>TITLE_PLACEHOLDER</title>
  <style>
    body {
      background-image: url('./img1.jpg');
      background-size: 100% 100%;
      background-attachment: fixed;
      background-repeat: no-repeat;
      font-family: Arial, sans-serif;
      margin: 0;
      padding: 20px;
    }
    h1 {
      color: #cbbace;
      text-align: center;
      font-size: 36px;
      text-shadow: 2px 2px 4px rgba(0,0,0,0.5);
      margin-bottom: 30px;
    }
    .horizontal-card {
      display: flex;
      background: rgba(255, 255, 255, 0.25);
      backdrop-filter: blur(16px) saturate(180%);
      -webkit-backdrop-filter: blur(16px) saturate(180%);
      border: 1px solid rgba(255, 255, 255, 0.5);
      border-radius: 20px;
      box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
      overflow: hidden;
      transition: all 0.3s ease;
      width: 90%;
      max-width: 950px;
      margin: 0 auto;
    }
    .horizontal-card:hover {
      transform: translateY(-5px);
      box-shadow: 0 12px 40px rgba(0, 0, 0, 0.15);
      border-color: rgba(255, 255, 255, 0.6);
    }
    .card-image {
      flex: 0 0 300px;
      height: 300px;
      position: relative;
    }
    .card-image img {
      width: 100%;
      height: 100%;
      object-fit: cover;
      border-radius: 20px 0 0 20px;
      box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
    }
    .card-details {
      flex: 1;
      padding: 30px;
      display: flex;
      flex-direction: column;
      gap: 16px;
    }
    .detail-row {
      display: flex;
      justify-content: space-between;
      align-items: center;
      font-size: 1rem;
    }
    .label {
      font-weight: 600;
      color: #555;
      opacity: 0.9;
    }
    .value {
      font-weight: bold;
      color: #333;
    }
    .detail-row input[type="text"] {
      width: 100%;
      padding: 8px 12px;
      border: 1px solid rgba(203, 186, 206, 0.6);
      border-radius: 8px;
      background: rgba(255, 255, 255, 0.8);
      backdrop-filter: blur(10px);
      font-size: 1rem;
    }
    .detail-row input[type="number"] {
      width: 90px;
      padding: 8px 12px;
      border: 1px solid rgba(203, 186, 206, 0.6);
      border-radius: 8px;
      background: rgba(255, 255, 255, 0.8);
      backdrop-filter: blur(10px);
      font-size: 1rem;
    }
    .color-row {
      display: flex;
      flex-wrap: wrap;
      gap: 10px;
    }
    .color-row input[type="checkbox"] {
      margin-right: 5px;
      accent-color: #cbbace;
    }
    .buttons {
      margin-top: auto;
      display: flex;
      justify-content: flex-end;
      gap: 15px;
    }
    .cancel-btn, .order-btn {
      padding: 12px 30px;
      border: none;
      border-radius: 10px;
      font-weight: 600;
      font-size: 16px;
      cursor: pointer;
      transition: all 0.3s ease;
      backdrop-filter: blur(10px);
    }
    .cancel-btn {
      background: rgba(142, 124, 195, 0.2);
      border: 2px solid rgba(142, 124, 195, 0.4);
      color: #8E7CC3;
    }
    .cancel-btn:hover {
      background: rgba(142, 124, 195, 0.3);
      transform: translateY(-2px);
    }
    .order-btn {
      background: linear-gradient(45deg, #C3B7E4, #B8A9D9);
      color: white;
      border: 2px solid #C3B7E4;
      box-shadow: 0 4px 15px rgba(195, 183, 228, 0.3);
    }
    .order-btn:hover {
      background: linear-gradient(45deg, #B8A9D9, #ADA0C8);
      transform: translateY(-2px);
      box-shadow: 0 6px 20px rgba(195, 183, 228, 0.4);
    }
    @media (max-width: 768px) {
      .horizontal-card {
        flex-direction: column;
        max-width: 95%;
      }
      .card-image {
        height: 250px;
      }
      .card-image img {
        border-radius: 20px 20px 0 0;
      }
      .buttons {
        flex-direction: column;
      }
    }
  </style>
</head>
"@

$templateBody = @"
<body>
<h1>H1_PLACEHOLDER</h1>
<div class="horizontal-card">
  <div class="card-image">
    <img src="IMG_SRC_PLACEHOLDER" alt="IMG_ALT_PLACEHOLDER">
  </div>
  <div class="card-details">
    <div class="detail-row"><span class="label">Salon:</span><span class="value">SALON_PLACEHOLDER</span></div>
    <div class="detail-row"><span class="label">Product:</span><span class="value">PRODUCT_PLACEHOLDER</span></div>
    <div class="detail-row"><span class="label">Reference:</span><span class="value">REF_PLACEHOLDER</span></div>
    <div class="detail-row"><span class="label">Price:</span><span class="value">PRICE_PLACEHOLDER</span></div>
    <div class="detail-row">
      <span class="label">Color:</span>
      <span class="value color-row">
COLORS_PLACEHOLDER
      </span>
    </div>
    <div class="detail-row"><span class="label">Quantity:</span><input type="number" name="quantity" min="1" value="1" required></div>
    <div class="buttons">
      <button type="reset" class="cancel-btn">Cancel</button>
      <button type="submit" class="order-btn">Send Order</button>
    </div>
  </div>
</div>
</body>
</html>
"@

# Function to extract values from old content
function Extract-Values {
    param($content)

    # Title
    if ($content -match '<title>(.*?)</title>') {
        $title = $matches[1]
    } else {
        $title = "Order Product - Nail Salon"
    }

    # H1
    if ($content -match '<h1>(.*?)</h1>') {
        $h1 = $matches[1]
    } else {
        $h1 = "Order Product"
    }

    # Img src
    if ($content -match '<img src="(.*?)"') {
        $imgSrc = $matches[1]
    } else {
        $imgSrc = "./default.jpg"
    }

    # Img alt
    if ($content -match '<img.*?alt="(.*?)"') {
        $imgAlt = $matches[1]
    } else {
        $imgAlt = "Product Image"
    }

    # Salon
    if ($content -match 'name="seller_name".*?value="([^"]*)"') {
        $salon = $matches[1]
    } else {
        $salon = "Nail Salon"
    }

    # Product from title
    if ($title -match 'Order (.*?) - Nail Salon') {
        $product = $matches[1]
    } else {
        $product = "Gel Polish"
    }

    # Reference
    $ref = "NAIL{0:D3}" -f $_  # Assuming 001 for 1, 002 for 2, etc.

    # Price - set to 350 DA for all
    $price = "350 DA"

    # Colors - assume same for now
    $colors = @"
        <label><input type="checkbox" name="color" value="Red"> Red</label>
        <label><input type="checkbox" name="color" value="Pink"> Pink</label>
        <label><input type="checkbox" name="color" value="White"> White</label>
        <label><input type="checkbox" name="color" value="Yellow"> Yellow</label>
"@

    return @{
        Title = $title
        H1 = $h1
        ImgSrc = $imgSrc
        ImgAlt = $imgAlt
        Salon = $salon
        Product = $product
        Ref = $ref
        Price = $price
        Colors = $colors
    }
}

# Update files 2 to 20
2..20 | ForEach-Object {
    $file = "commande_produit$_.html"
    if (Test-Path $file) {
        $content = Get-Content $file -Raw
        $values = Extract-Values $content
        
        $newHead = $templateHead -replace 'TITLE_PLACEHOLDER', $values.Title
        $newBody = $templateBody -replace 'H1_PLACEHOLDER', $values.H1 `
                                 -replace 'IMG_SRC_PLACEHOLDER', $values.ImgSrc `
                                 -replace 'IMG_ALT_PLACEHOLDER', $values.ImgAlt `
                                 -replace 'SALON_PLACEHOLDER', $values.Salon `
                                 -replace 'PRODUCT_PLACEHOLDER', $values.Product `
                                 -replace 'REF_PLACEHOLDER', $values.Ref `
                                 -replace 'PRICE_PLACEHOLDER', $values.Price `
                                 -replace 'COLORS_PLACEHOLDER', $values.Colors
        
        $newContent = $newHead + $newBody
        Set-Content $file $newContent -Encoding UTF8
        Write-Host "Updated $file"
    } else {
        Write-Host "$file not found"
    }
}

Write-Host "All files updated. Verify manually."