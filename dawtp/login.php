<?php
require_once 'config.php';
session_start();

$email = $_POST['email'];
$password = $_POST['password'];

$sql = "SELECT * FROM client WHERE Mail_Clt='$email'";
$result = mysqli_query($conn, $sql);

if (mysqli_num_rows($result) > 0) {
    $client = mysqli_fetch_assoc($result);
    
    if (password_verify($password, $client['Mot_Clt'])) {
        $_SESSION['Id_Clt'] = $client['Id_Clt'];
        $_SESSION['client_email'] = $client['Mail_Clt'];
        $_SESSION['client_name'] = $client['Pno_Clt'];
        header("Location: index.html");
        exit();
    } else {
        echo "Login incorrect";
    }
} else {
    echo "Login incorrect";
}
?>