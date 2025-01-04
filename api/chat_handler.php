<?php
session_start();
include '../db1.php';

error_reporting(E_ALL);
ini_set('display_errors', 1);

header('Content-Type: application/json');

try {
    $input = file_get_contents('php://input');
    $data = json_decode($input, true);

    if (!isset($data['message'])) {
        throw new Exception('No message provided');
    }

    $userMessage = $data['message'];
    $API_KEY = 'AIzaSyD_trEZ-AjrZlTj27D9Og5e7mjKhvuB6dE';
    $API_URL = "https://generativelanguage.googleapis.com/v1/models/gemini-1.5-flash:generateContent?key=${API_KEY}";

    $requestBody = [
        'contents' => [
            [
                'role' => 'user',
                'parts' => [
                    ['text' => $userMessage]
                ]
            ]
        ]
    ];

    if (isset($data['file']) && !empty($data['file']['data'])) {
        $fileData = $data['file']['data'];
        $fileMimeType = $data['file']['mime_type'];

        $requestBody['contents'][0]['parts'][] = [
            'inline_data' => [
                'data' => $fileData,
                'mime_type' => $fileMimeType
            ]
        ];
    }

    $ch = curl_init($API_URL);
    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_POST => true,
        CURLOPT_POSTFIELDS => json_encode($requestBody),
        CURLOPT_HTTPHEADER => ['Content-Type: application/json']
    ]);

    $apiResponse = curl_exec($ch);

    if (curl_errno($ch)) {
        throw new Exception('Curl error: ' . curl_error($ch));
    }

    curl_close($ch);

    $responseData = json_decode($apiResponse, true);

    if (json_last_error() !== JSON_ERROR_NONE) {
        throw new Exception('API response JSON error: ' . json_last_error_msg());
    }

    if (!isset($responseData['candidates'][0]['content']['parts'][0]['text'])) {
        throw new Exception('Invalid API response structure');
    }

    $botResponse = $responseData['candidates'][0]['content']['parts'][0]['text'];

    if (isset($_SESSION['user_id'])) {
        $userId = $_SESSION['user_id'];

        $stmt = $conn->prepare("INSERT INTO chat_history (user_id, user_message, bot_response) VALUES (?, ?, ?)");
        
        if (!$stmt) {
            throw new Exception("Database prepare error: " . $conn->error);
        }

        $stmt->bind_param("iss", $userId, $userMessage, $botResponse);

        if (!$stmt->execute()) {
            throw new Exception("Database execute error: " . $stmt->error);
        }

        $stmt->close();
    }

    echo json_encode(['success' => true, 'response' => $botResponse]);

} catch (Exception $e) {
    error_log("Error message: " . $e->getMessage(), 3, '/path/to/error_log.log');
    http_response_code(500);
    echo json_encode(['success' => false, 'error' => $e->getMessage()]);
}

if (isset($conn)) {
    $conn->close();
}
?>