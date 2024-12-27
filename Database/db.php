<?php

$uri = "mysql://avnadmin:AVNS_hhRn6pTkCvWi6n3LdaD@mysql-201358f9-lemma.e.aivencloud.com:16652/defaultdb?ssl-mode=REQUIRED";

$fields = parse_url($uri);

// Build the DSN including SSL settings
$conn = "mysql:";
$conn .= "host=" . $fields["host"];
$conn .= ";port=" . $fields["port"];
$conn .= ";dbname=" . ltrim($fields["path"], "/");
$conn .= ";sslmode=verify-ca;sslrootcert=ca.pem";

try {
    $pdo = new PDO($conn, $fields["user"], $fields["pass"], [
        PDO::MYSQL_ATTR_SSL_CA => "ca.pem",
    ]);

    // Connection successful message
    echo "Connection successful!";
} catch (Exception $e) {
    echo "Error: " . $e->getMessage();
}
