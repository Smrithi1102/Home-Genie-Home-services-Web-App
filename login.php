<?php
// Include database connection details
$server = "localhost";
$username = "root"; // Replace with your MySQL username
$password = "Bhavi@28"; // Replace with your MySQL password
$dbname = "mydb"; // Replace with your database name

// Create a connection
$conn = new mysqli($server, $username, $password, $dbname);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// Process form submission
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $email = $_POST['Email'];
    $password = $_POST['Password'];

    // Hash the password before storing it
    $hashedPassword = password_hash($password, PASSWORD_BCRYPT);

    // SQL to insert login details into the Users table
    $sql = "INSERT INTO user (Email, Password) VALUES (?,?)";

    // Use a prepared statement to prevent SQL injection
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("ss", $email, $hashedPassword);

    // Execute the statement
    if ($stmt->execute()) {
        echo "<h2>Login details saved successfully!</h2>";
        echo '<a href="index.html">Go back to Home</a>';
    } else {
        echo "Error: " . $stmt->error;
    }

    // Close the statement and connection
    $stmt->close();
    $conn->close();
} else {
    echo "Invalid request.";
}






?>