<?php
require_once 'config.php';
session_start();

// Check if user is logged in
if (!isset($_SESSION['Id_Clt'])) {
    header("Location: login.html");
    exit();
}

// Handle form submission
if ($_SERVER['REQUEST_METHOD'] == 'POST' && isset($_POST['product_id'])) {
    $product_id = (int)$_POST['product_id'];
    $quantity = (int)$_POST['quantity'];
    $color = $_POST['color'] ?? '';
    
    // Get product details
    $stmt = $conn->prepare('SELECT * FROM products WHERE id = ?');
    $stmt->bind_param('i', $product_id);
    $stmt->execute();
    $product = $stmt->get_result()->fetch_assoc();
    $stmt->close();
    
    if ($product) {
        // Insert order into Commande_produit table
        $stmt = $conn->prepare('INSERT INTO Commande_produit (Id_client, Vendeur_prod, Prix_prod, Ref_prod, Colr_prod, Qant_prod) VALUES (?, ?, ?, ?, ?, ?)');
        $vendeur = 'Nail Salon';
        $price = $product['price'];
        $ref = $product['reference'];
        
        $stmt->bind_param('issssi', $_SESSION['Id_Clt'], $vendeur, $price, $ref, $color, $quantity);
        $stmt->execute();
        $order_id = $stmt->insert_id;
        $stmt->close();
        
        echo '<div class="alert success">✓ Commande enregistrée avec succès !</div>';
    }
}

// Get all products
$result = $conn->query('SELECT * FROM products ORDER BY id');
$products = $result->fetch_all(MYSQLI_ASSOC);
$conn->close();
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Commander Produits - Nail Salon</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        .container {
            max-width: 1400px;
            margin: 0 auto;
        }
        header {
            text-align: center;
            color: white;
            padding: 30px 0;
        }
        h1 { font-size: 2.5em; margin-bottom: 10px; text-shadow: 2px 2px 4px rgba(0,0,0,0.3); }
        .user-info {
            background: rgba(255,255,255,0.2);
            padding: 10px 20px;
            border-radius: 25px;
            display: inline-block;
            margin-top: 10px;
        }
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 25px;
            padding: 20px 0;
        }
        .product-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            transition: transform 0.3s ease;
        }
        .product-card:hover { transform: translateY(-10px); }
        .product-image {
            width: 100%;
            height: 200px;
            object-fit: cover;
            border-bottom: 3px solid #667eea;
        }
        .product-info {
            padding: 20px;
        }
        .product-title {
            font-size: 1.4em;
            color: #333;
            margin-bottom: 10px;
        }
        .product-meta {
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px;
            color: #666;
        }
        .product-price {
            font-size: 1.5em;
            color: #667eea;
            font-weight: bold;
        }
        .product-ref {
            background: #f0f0f0;
            padding: 5px 10px;
            border-radius: 15px;
            font-size: 0.85em;
        }
        .order-form {
            margin-top: 15px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            color: #555;
            font-weight: 600;
        }
        select, input[type="number"] {
            width: 100%;
            padding: 10px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 1em;
            transition: border-color 0.3s;
        }
        select:focus, input:focus {
            outline: none;
            border-color: #667eea;
        }
        .order-btn {
            width: 100%;
            padding: 12px;
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 1.1em;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .order-btn:hover {
            background: linear-gradient(45deg, #5a67d8, #6b46c1);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        .alert {
            padding: 15px 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            text-align: center;
            font-weight: 600;
        }
        .alert.success {
            background: #4CAF50;
            color: white;
        }
        .back-link {
            display: inline-block;
            color: white;
            text-decoration: none;
            margin-top: 20px;
            padding: 10px 20px;
            background: rgba(255,255,255,0.2);
            border-radius: 25px;
            transition: background 0.3s;
        }
        .back-link:hover {
            background: rgba(255,255,255,0.3);
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h1>💅 Nail Salon - Commander Produits</h1>
            <div class="user-info">
                Connecté en tant que: <?php echo htmlspecialchars($_SESSION['client_name'] ?? $_SESSION['Id_Clt']); ?>
            </div>
            <br>
            <a href="index.html" class="back-link">← Retour à l'accueil</a>
            <a href="login.php?logout=1" class="back-link" style="margin-left:10px;">Déconnexion</a>
        </header>

        <?php if (isset($_GET['success'])): ?>
            <div class="alert success">✓ Commande enregistrée avec succès !</div>
        <?php endif; ?>

        <div class="products-grid">
            <?php foreach ($products as $product): ?>
                <div class="product-card">
                    <img src="<?php echo htmlspecialchars($product['image']); ?>" alt="<?php echo htmlspecialchars($product['name']); ?>" class="product-image">
                    <div class="product-info">
                        <h3 class="product-title"><?php echo htmlspecialchars($product['name']); ?></h3>
                        <div class="product-meta">
                            <span class="product-price"><?php echo number_format($product['price'], 0, ',', ' '); ?> DA</span>
                            <span class="product-ref">Ref: <?php echo htmlspecialchars($product['reference']); ?></span>
                        </div>
                        <form method="POST" class="order-form">
                            <input type="hidden" name="product_id" value="<?php echo $product['id']; ?>">
                            <div class="form-group">
                                <label>Couleur:</label>
                                <select name="color" required>
                                    <option value="">-- Choisir une couleur --</option>
                                    <?php 
                                    $colors = ['Rouge', 'Rose', 'Blanc', 'Jaune', 'Nude', 'Noir', 'Violet'];
                                    foreach ($colors as $c): ?>
                                        <option value="<?php echo $c; ?>" <?php echo ($product['default_color'] == $c) ? 'selected' : ''; ?>><?php echo $c; ?></option>
                                    <?php endforeach; ?>
                                </select>
                            </div>
                            <div class="form-group">
                                <label>Quantité:</label>
                                <input type="number" name="quantity" min="1" max="100" value="1" required>
                            </div>
                            <button type="submit" class="order-btn">✓ Commander</button>
                        </form>
                    </div>
                </div>
            <?php endforeach; ?>
        </div>
    </div>
</body>
</html>

<?php if (isset($_POST['product_id'])): ?>
    <script>
        // Auto-scroll to top to show success message
        window.scrollTo({ top: 0, behavior: 'smooth' });
    </script>
<?php endif; ?>
