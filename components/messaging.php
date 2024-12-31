<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Chat</title>
    <link rel="stylesheet" href="../assets/css/messaging.css" />
</head>
<body>
    <div class="messaging-icon-container">
        <div class="messaging-icon" onclick="toggleChatWindow()">
            <img src="../assets/Images/photos/conversation.png" alt="Chat Icon" />
        </div>
    </div>

    <!-- Chat Window -->
    <div id="chatWindow">
        <div class="chat-header">
            <span>Chat with us!</span>
            <button class="close-btn" onclick="closeChatWindow()">×</button>
        </div>
        <div id="messages">
            <!-- Messages will appear here -->
        </div>
        <div class="chat-input-container">
            <input type="text" id="chatInput" placeholder="Type a message..." />
            <button id="sendBtn">Send</button>
        </div>
        <div id="typingIndicator">...</div>
    </div>

    <script src="../assets/javascript/messaging.js"></script>
</body>
</html>