<?php
// config.php - Database connection
$host = "localhost";
$username = "root";
$password = "";
$database = "lemma";

try {
    $pdo = new PDO("mysql:host=$host;dbname=$database", $username, $password);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch(PDOException $e) {
    echo json_encode(['error' => "Connection failed: " . $e->getMessage()]);
    exit;
}

// handle_rating.php - Handle both ratings and comments
if ($_SERVER["REQUEST_METHOD"] === "POST") {
    session_start();
    
    if (!isset($_SESSION['user_id'])) {
        echo json_encode(['error' => 'User not logged in']);
        exit;
    }

    $data = json_decode(file_get_contents('php://input'), true);
    
    if (isset($data['action'])) {
        switch ($data['action']) {
            case 'add_feedback':
                try {
                    // Validate input
                    if (!isset($data['product_id']) || !isset($data['comment'])) {
                        throw new Exception('Missing required fields');
                    }

                    $stmt = $pdo->prepare("INSERT INTO rating (Product_id, User_Id, comment) VALUES (:product_id, :user_id, :comment)");
                    
                    $stmt->execute([
                        ':product_id' => $data['product_id'],
                        ':user_id' => $_SESSION['user_id'],
                        ':comment' => $data['comment']
                    ]);
                    
                    // Get user details for display
                    $userStmt = $pdo->prepare("SELECT Name, Photo FROM user WHERE User_Id = ?");
                    $userStmt->execute([$_SESSION['user_id']]);
                    $user = $userStmt->fetch(PDO::FETCH_ASSOC);
                    
                    echo json_encode([
                        'success' => true,
                        'user' => [
                            'name' => $user['Name'],
                            'photo' => $user['Photo'] ?? '../assets/Images/photos/account.png'
                        ]
                    ]);
                } catch(Exception $e) {
                    echo json_encode(['error' => $e->getMessage()]);
                }
                break;
                
            case 'get_feedback':
                try {
                    if (!isset($data['product_id'])) {
                        throw new Exception('Product ID is required');
                    }

                    // Get all feedback for the product
                    $stmt = $pdo->prepare("
                        SELECT r.*, u.Name, u.Photo 
                        FROM rating r 
                        LEFT JOIN user u ON r.User_Id = u.User_Id 
                        WHERE r.Product_id = ? 
                        ORDER BY r.Rating_id DESC
                    ");
                    
                    $stmt->execute([$data['product_id']]);
                    $feedback = $stmt->fetchAll(PDO::FETCH_ASSOC);
                    
                    // Separate ratings from text comments
                    $ratings = array_filter($feedback, function($item) {
                        return is_numeric($item['comment']);
                    });
                    
                    $comments = array_filter($feedback, function($item) {
                        return !is_numeric($item['comment']);
                    });
                    
                    // Calculate average rating
                    $ratingValues = array_column($ratings, 'comment');
                    $avgRating = !empty($ratingValues) ? 
                        round(array_sum($ratingValues) / count($ratingValues), 1) : 0;
                    
                    echo json_encode([
                        'success' => true,
                        'comments' => array_values($comments),
                        'rating_stats' => [
                            'average_rating' => $avgRating,
                            'total_ratings' => count($ratings)
                        ]
                    ]);
                } catch(Exception $e) {
                    echo json_encode(['error' => $e->getMessage()]);
                }
                break;
                
            default:
                echo json_encode(['error' => 'Invalid action']);
                break;
        }
    } else {
        echo json_encode(['error' => 'No action specified']);
    }
}
?>