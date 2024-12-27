<?php
// Database credentials
$servername = "mysql-201358f9-lemma.e.aivencloud.com"; // Remote hostname
$username = "avnadmin";                               // Username
$password = "AVNS_hhRn6pTkCvWi6n3LdaD";               // Password
$dbname = "defaultdb";                                // Database name
$port = 16652;                                        // Port

try {
    // Initialize PDO connection
    $dsn = "mysql:host=$servername;port=$port;dbname=$dbname;charset=utf8mb4";
    $pdo = new PDO($dsn, $username, $password);

    // Set error mode to exception
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    echo "Connection successful!";
} catch (PDOException $e) {
    die("Connection failed: " . $e->getMessage());
}

// Close the connection (optional, as PHP closes it automatically at script end)
$pdo = null;
