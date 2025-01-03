<?php
session_start();
include '../db.php';  // Make sure this path is correct

// Enable error reporting for development
error_reporting(E_ALL);
ini_set('display_errors', 1);

header('Content-Type: application/json');

try {
    // Get and validate input
    $input = file_get_contents('php://input');
    $data = json_decode($input, true);
    
    if (!isset($data['message'])) {
        throw new Exception('No message provided');
    }

    // Get the user message from the request
    $userMessage = $data['message'];
    
    // Your existing Gemini API configuration
    $API_KEY = 'AIzaSyD_trEZ-AjrZlTj27D9Og5e7mjKhvuB6dE';
    $API_URL = "https://generativelanguage.googleapis.com/v1/models/gemini-1.5-flash:generateContent?key=${API_KEY}";

    // Prepare the request payload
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

    // Handle file uploads if present
    if (!empty($data['file']) && !empty($data['file']['data'])) {
        $requestBody['contents'][0]['parts'][] = [
            'inline_data' => [
                'data' => $data['file']['data'],
                'mime_type' => $data['file']['mime_type']
            ]
        ];
    }

    // Make the API request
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

    // Parse the API response
    $responseData = json_decode($apiResponse, true);
    
    if (json_last_error() !== JSON_ERROR_NONE) {
        throw new Exception('API response JSON error: ' . json_last_error_msg());
    }

    if (!isset($responseData['candidates'][0]['content']['parts'][0]['text'])) {
        throw new Exception('Invalid API response structure');
    }

    $botResponse = $responseData['candidates'][0]['content']['parts'][0]['text'];

    // Store in database if user is logged in
    if (isset($_SESSION['user_id'])) {
        $userId = $_SESSION['user_id'];
        
        // Prepare and execute the database query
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

    // Send the successful response
    echo json_encode([
        'success' => true,
        'response' => $botResponse
    ]);

} catch (Exception $e) {
    // Handle any errors
    http_response_code(500);
    echo json_encode([
        'success' => false,
        'error' => $e->getMessage()
    ]);
}

// Close the database connection
if (isset($conn)) {
    $conn->close();
}
?>