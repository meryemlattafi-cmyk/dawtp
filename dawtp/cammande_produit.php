<?php
require_once 'config.php';
session_start();

if (!isset($_SESSION['Id_Clt'])) {
    echo "Vous devez vous connecter d'abord !";
    exit();
}

$id_client = $_SESSION['Id_Clt'];

$vendeur  = $_POST['vendeur'] ?? '';
$price     = $_POST['price'] ?? '';
$ref      = $_POST['ref'] ?? '';
$color  = $_POST['color'] ?? '';
$quantity = $_POST['quantity'] ?? '';

// Create table if it doesn't exist
$conn->query("CREATE TABLE IF NOT EXISTS cammande_produit (
    id INT AUTO_INCREMENT PRIMARY KEY,
    Id_client INT NOT NULL,
    vandeur_prod VARCHAR(100),
    Prix_prod DECIMAL(10,2),
    Ref_prod VARCHAR(100),
    Colr_prod VARCHAR(50),
    Qant_prod INT,
    FOREIGN KEY (Id_client) REFERENCES client(Id_Clt)
)");

$sql = "INSERT INTO cammande_produit 
(Id_client, vandeur_prod, Prix_prod, Ref_prod, Colr_prod, Qant_prod)
VALUES 
('$id_client', '$vendeur', '$price', '$ref', '$color', '$quantity')";

if (mysqli_query($conn, $sql)) {
    echo "Commande enregistrée avec succès ";
} else {
    echo "Erreur SQL: " . mysqli_error($conn);
}
?>