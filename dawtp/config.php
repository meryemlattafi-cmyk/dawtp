<?php

$host = "localhost";
$username = "root";
$password_db = "";
$dbname = "base_client";

// Create connection
$conn = new mysqli($host, $username, $password_db, $dbname);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
?>