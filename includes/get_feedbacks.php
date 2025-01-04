<?php
header('Content-Type: application/json');
require_once "../db1.php";

try {
    $query = "SELECT user_name, feedback_text, event_type, image_path FROM feedback ORDER BY created_at DESC";
    $result = mysqli_query($conn, $query);

    if (!$result) {
        throw new Exception(mysqli_error($conn));
    }

    $testimonials = [];
    while ($row = mysqli_fetch_assoc($result)) {
        $testimonials[] = $row;
    }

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
mysqli_close($conn);
