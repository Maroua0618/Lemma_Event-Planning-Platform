<?php
session_start();
include '../db.php';  // Ensure this path is correct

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

    if (!empty($data['file']) && !empty($data['file']['data'])) {
        // Validate and process file if present
        $fileData = $data['file']['data'];
        $fileMimeType = $data['file']['mime_type'];

        // Validate MIME type (example check for image)
        if (!in_array($fileMimeType, ['image/jpeg', 'image/png', 'image/gif'])) {
            throw new Exception('Invalid file type');
        }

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

        // Store the user message and bot response in the database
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

    // Fetch chat history for the user
    $stmt = $conn->prepare("SELECT user_message, bot_response FROM chat_history WHERE user_id = ? ORDER BY id ASC");
    $stmt->bind_param("i", $_SESSION['user_id']);
    $stmt->execute();
    $result = $stmt->get_result();
    
    $chatHistory = [];
    while ($row = $result->fetch_assoc()) {
        $chatHistory[] = [
            'user_message' => $row['user_message'],
            'bot_response' => $row['bot_response']
        ];
    }

    $stmt->close();

    echo json_encode([
        'success' => true,
        'response' => $botResponse,
        'chat_history' => $chatHistory  // Send back the chat history
    ]);

} catch (Exception $e) {
    error_log("Error message: " . $e->getMessage(), 3, '/path/to/error_log.log');  // Log the error for debugging
    http_response_code(500);
    echo json_encode(['success' => false, 'error' => $e->getMessage()]);
}

if (isset($conn)) {
    $conn->close();
}
?>
