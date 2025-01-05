<?php
include '../db1.php';
header('Content-Type: application/json');

$data = json_decode(file_get_contents('php://input'), true);

$startDate = $data['start_date'];
$endDate = $data['end_date'];

// Sample query to check availability
$query = "SELECT COUNT(*) as count FROM bookings WHERE (start_date <= ? AND end_date >= ?) OR (start_date <= ? AND end_date >= ?)";
$stmt = $conn->prepare($query);
$stmt->bind_param("ssss", $endDate, $startDate, $endDate, $startDate);
$stmt->execute();
$result = $stmt->get_result()->fetch_assoc();

$response = ['available' => $result['count'] == 0];
echo json_encode($response);
?>