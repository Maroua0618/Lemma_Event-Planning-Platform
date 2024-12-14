<?php
// Database credentials
$servername = "localhost"; // or "127.0.0.1"
$username = "root"; // Default XAMPP username
$password = ""; // Default XAMPP password (empty by default)
$dbname = "lemma"; 
// Create connection
$conn = new mysqli($servername, $username, $password, $dbname);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
echo "Connected successfully";

// Close the connection
$conn->close();
?>
