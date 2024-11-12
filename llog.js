const generalSign = document.getElementById('generalSign');
const logUp = document.getElementById('logup');
const logIn = document.getElementById('login');

logUp.addEventListener('click', () => {
    generalSign.classList.add("active");
});

logIn.addEventListener('click', () => {
    generalSign.classList.remove("active");
});

// input validation
document.getElementById("signUpForm").onsubmit = function (event) {
    event.preventDefault(); // Prevents the default form submission
    if (validateSignUp()) {
        window.location.href = "home.html"; // Redirect to home page after validation
    }
};

document.getElementById("signInForm").onsubmit = function (event) {
    event.preventDefault(); // Prevents the default form submission
    if (validateSignIn()) {
        window.location.href = "home.html"; // Redirect if validation passes
    }
};

// Helper function to validate email format
function validateEmail(email) {
    const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return emailPattern.test(email);
}

// Sign-up form validation
function validateSignUp() {
    const name = document.getElementById("signUpName").value.trim();
    const email = document.getElementById("signUpEmail").value.trim();
    const password = document.getElementById("signUpPassword").value;
    const confirmPassword = document.getElementById("confirmPassword").value;
    const userType = document.getElementById("userType").value;
    const errorElement = document.getElementById("signUpError");

    // Clear previous error message
    errorElement.textContent = "";

    // Validate name
    if (name === "") {
        errorElement.textContent = "Name is required.";
        return false;
    }

    // Validate email format
    if (!validateEmail(email)) {
        errorElement.textContent = "Please enter a valid email address.";
        return false;
    }

    // Validate password length and format
    if (password.length < 8) {
        errorElement.textContent = "Password must be at least 8 characters long.";
        return false;
    }
    if (!/[0-9]/.test(password) || !/[a-zA-Z]/.test(password)) {
        errorElement.textContent = "Password must contain both letters and numbers.";
        return false;
    }

    // Validate password confirmation
    if (password !== confirmPassword) {
        errorElement.textContent = "Passwords do not match.";
        return false;
    }

    // Validate user type selection
    if (userType === "") {
        errorElement.textContent = "Please select a user type.";
        return false;
    }

    // JavaScript validation passed
    console.log("Sign-up form validated successfully.");
    return true;
}

// Sign-in form validation
function validateSignIn() {
    const email = document.getElementById("signInEmail").value.trim();
    const password = document.getElementById("signInPassword").value;
    const errorElement = document.getElementById("signInError");

    // Clear previous error message
    errorElement.textContent = "";

    // Validate email format
    if (!validateEmail(email)) {
        errorElement.textContent = "Please enter a valid email address.";
        return false;
    }

    // Validate password length and format
    if (password.length < 8) {
        errorElement.textContent = "Password must be at least 8 characters long.";
        return false;
    }
    if (!/[0-9]/.test(password) || !/[a-zA-Z]/.test(password)) {
        errorElement.textContent = "Password must contain both letters and numbers.";
        return false;
    }

    // JavaScript validation passed
    console.log("Sign-in form validated successfully.");
    return true;
}