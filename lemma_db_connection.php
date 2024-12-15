<?php
// Database credentials
$servername = "mysql-201358f9-lemma.e.aivencloud.com"; // Remote hostname
$username = "avnadmin";                               // Username
$password = "AVNS_hhRn6pTkCvWi6n3LdaD";               // Password
$dbname = "defaultdb";                                // Database name
$port = 16652;                                        // Port

// Initialize MySQLi connection
$conn = new mysqli($servername, $username, $password, $dbname, $port);

// Check the connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

echo "Connection successful!";

// Close the connection
$conn->close();
?>
