<?php

require_once 'config.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    // Get values from form
    $firstname = $_POST["firstname"];
    $lastname  = $_POST["lastname"];
    $age       = $_POST["age"];
    $wilaya    = $_POST["wilaya"];
    $phone     = $_POST["phone"];
    $address   = $_POST["address"];
    $email     = $_POST["email"];
    $password  = $_POST["password"];
    $confirm   = $_POST["confirm"];


    if (empty($firstname) || empty($lastname) || empty($email) || empty($password)) {
        echo "Please fill all required fields!";
        exit();
    }

    if ($password !== $confirm) {
        echo "Passwords do not match!";
        exit();
    }

     
    $hashed_password = password_hash($password, PASSWORD_DEFAULT);

    // Prepare full name
    $pno_clt = $firstname . ' ' . $lastname;
    $no_clt = strtoupper(substr($firstname, 0, 1)) . strtoupper(substr($lastname, 0, 1)) . rand(100, 999);
    $sex = "M";
    
    $stmt = $conn->prepare("INSERT INTO client (No_Clt, Pno_Clt, Age_Clt, Wi_Clt, Tel_Clt, Mail_Clt, Adr_Clt, Mot_Clt, Sexe_Clt) 
                            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)");
    
    $stmt->bind_param("ssissssss", $no_clt, $pno_clt, $age, $wilaya, $phone, $email, $address, $hashed_password, $sex);

    if ($stmt->execute()) {
        header("Location: /dawtp/registration_success.html");
        exit();
    } else {
        echo "Error: " . $conn->error;
    }
    
    $stmt->close();
}

?>