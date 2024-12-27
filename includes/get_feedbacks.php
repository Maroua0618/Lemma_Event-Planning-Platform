<?php
header('Content-Type: application/json');
require_once "../Database/db.php";

try {
    $stmt = $pdo->query("SELECT user_name, feedback_text, event_type, image_path FROM feedback ORDER BY created_at DESC");
    $testimonials = $stmt->fetchAll(PDO::FETCH_ASSOC);

    echo json_encode([
        'success' => true,
        'data' => $testimonials
    ]);
} catch (Exception $e) {
    echo json_encode([
        'success' => false,
        'error' => $e->getMessage()
    ]);
}
