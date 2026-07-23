<?php
if (isset($_POST['email']) && isset($_POST['password'])) {
    // Database connection credentials
    $server = "localhost";
    $username = "root";
    $password = "Bhavi@28"; // Replace with your MySQL password
    $database = "mydb"; // Replace with your database name

    // Create connection
    $con = mysqli_connect($server, $username, $password, $database);

    // Check connection
    if (!$con) {
        die("Connection failed: " . mysqli_connect_error());
    }

    // Fetch form data
    $userEmail = $_POST['email'];
    $userPassword = $_POST['password'];

    // SQL query to insert into the table
    $sql = "INSERT INTO user (username, password) VALUES (?, ?)";

    // Use prepared statements to prevent SQL injection
    $stmt = $con->prepare($sql);
    $stmt->bind_param("ss", $userEmail, $userPassword); // "ss" denotes two string inputs

    // Execute the statement
    if ($stmt->execute()) {
        echo "Login details saved successfully!";
    } else {
        echo "Error: " . $stmt->error;
    }

    // Close the statement and connection
    $stmt->close();
    $con->close();
}
?>