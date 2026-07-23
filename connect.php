<?php
// Database credentials
$host = "localhost"; // Hostname (XAMPP default)
$user = "root";      // MySQL username (XAMPP default)
$password = "Bhavi@28";      // MySQL password (empty by default in XAMPP)
$dbname = "mydb"; // Your database name

// Create connection
$conn = new mysqli($host, $user, $password, $dbname);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
?>