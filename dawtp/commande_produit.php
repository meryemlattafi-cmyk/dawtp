<?php
// commande_produit.php - School TP Objective 3
// Process product orders after authentication

require_once 'config.php';
session_start();

// Objective 3: Verify client authentication
if (!isset($_SESSION['Id_Clt'])) {
    echo "Vous devez vous connecter d'abord ! Veuillez vous authentifier sur la page login.html";
    exit();
}

$id_client = $_SESSION['Id_Clt'];

// Retrieve order form data
$vendeur  = $_POST['vendeur'] ?? '';
$price     = $_POST['price'] ?? '';
$ref      = $_POST['ref'] ?? '';
$color  = $_POST['color'] ?? '';
$quantity = $_POST['quantity'] ?? '';

// Objective 3: Create Commande_produit table if it doesn't exist
$sql_create = "CREATE TABLE IF NOT EXISTS Commande_produit (
    Id_client INT NOT NULL,
    Vendeur_prod TEXT,
    Prix_prod TEXT,
    Ref_prod TEXT,
    Colr_prod TEXT,
    Qant_prod INT
)";
mysqli_query($conn, $sql_create);

// Objective 3: Insert order data into Commande_produit table
$sql_insert = "INSERT INTO Commande_produit 
(Id_client, Vendeur_prod, Prix_prod, Ref_prod, Colr_prod, Qant_prod) 
VALUES 
($id_client, '$vendeur', '$price', '$ref', '$color', $quantity)";

if (mysqli_query($conn, $sql_insert)) {
    echo "Votre commande a été enregistrée avec succès !";
} else {
    echo "Erreur lors de l'enregistrement de la commande: " . mysqli_error($conn);
}

mysqli_close($conn);
?>

<!DOCTYPE html>
<html>
<head>
    <title>Confirmation de Commande</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
        }
        .confirmation-box {
            background: white;
            padding: 40px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
        }
        h1 {
            color: #4CAF50;
        }
        .btn {
            background: #4CAF50;
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            margin-top: 20px;
        }
        .btn:hover {
            background: #45a049;
        }
    </style>
</head>
<body>
    <div class="confirmation-box">
        <h1>✓ Commande Confirmée</h1>
        <p>Votre commande a été enregistrée avec succès !</p>
        <p>Produit: <?php echo htmlspecialchars($color); ?></p>
        <p>Quantité: <?php echo htmlspecialchars($quantity); ?></p>
        <a href="index.html" class="btn">Retour à l'accueil</a>
    </div>
</body>
</html>
