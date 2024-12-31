let userName = ''; // Store the user's name
let botTyping = false; // Variable to track bot typing status
const apiKey = 'AIzaSyDxLmAAWIvTMucxhIc6TcQHukYvGqij0-M'; // Replace with your Gemini API key
const apiUrl = 'https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=AIzaSyDxLmAAWIvTMucxhIc6TcQHukYvGqij0-M'; // Gemini API endpoint

// Function to toggle the chat window visibility
function toggleChatWindow() {
    const chatWindow = document.getElementById('chatWindow');
    chatWindow.classList.toggle('open'); // This will trigger the animation
}

// Close chat window
function closeChatWindow() {
    const chatWindow = document.getElementById('chatWindow');
    chatWindow.classList.remove('open'); // Remove the "open" class to close the window
}

// Function to display the message with a delay to simulate bot typing
function botResponse(message) {
    const messagesContainer = document.getElementById('messages');
    const botMessage = document.createElement('div');
    botMessage.classList.add('message', 'bot-message');
    botMessage.textContent = message;
    messagesContainer.appendChild(botMessage);
    messagesContainer.scrollTop = messagesContainer.scrollHeight;
}

// Function to simulate typing delay and then send bot response
function sendBotTyping(message) {
    const typingIndicator = document.getElementById('typingIndicator');
    typingIndicator.style.display = 'block'; // Show typing indicator

    setTimeout(() => {
        typingIndicator.style.display = 'none'; // Hide typing indicator
        botResponse(message); // Send the bot's response
    }, 2000); // Simulates typing delay (2 seconds)
}

// Function to handle sending user message
async function sendMessage() {
    const chatInput = document.getElementById('chatInput');
    const messagesContainer = document.getElementById('messages');

    // Get user input
    const userMessage = chatInput.value.trim();

    if (userMessage !== '') {
        // Display user message
        const userMessageElement = document.createElement('div');
        userMessageElement.classList.add('message', 'user-message');
        userMessageElement.textContent = userMessage;
        messagesContainer.appendChild(userMessageElement);
        messagesContainer.scrollTop = messagesContainer.scrollHeight; // Scroll to the bottom

        chatInput.value = ''; // Clear input field

        // If user hasn't provided their name, ask for it
        if (!userName) {
            userName = userMessage; // Set user's name
            sendBotTyping(`Nice to meet you, ${userName}! How can I assist you today?`);
        } else {
            // Send the user message to the Gemini API
            const botMessage = await getBotResponse(userMessage);
            sendBotTyping(botMessage);
        }
    }
}

// Function to get a response from the Gemini API
async function getBotResponse(userMessage) {
    try {
        const response = await fetch(apiUrl, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
                'Authorization': `Bearer ${apiKey}`,
            },
            body: JSON.stringify({
                model: 'text-davinci-003', // You can replace with the model you are using
                prompt: userMessage,
                max_tokens: 150,
            }),
        });

        const data = await response.json();
        return data.choices[0].text.trim();
    } catch (error) {
        console.error('Error fetching the bot response:', error);
        return 'Sorry, I am having trouble understanding you. Please try again later.';
    }
}

// Function to initiate the chat and ask for the user's name
function initiateChat() {
    botResponse("Hello! What's your name?");
}

// Automatically start the chat when the page loads
document.addEventListener('DOMContentLoaded', function () {
    initiateChat();

    // Listen for Enter key press to send the message
    const chatInput = document.getElementById('chatInput');
    chatInput.addEventListener('keypress', function (event) {
        if (event.key === 'Enter') {
            sendMessage();
        }
    });

    // Listen for send button click to send the message
    const sendBtn = document.getElementById('sendBtn');
    sendBtn.addEventListener('click', sendMessage);
});