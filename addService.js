// Updated options mapping for service provider
const optionsMap = {
    "Wedding": {
        "Decoration": [
            "Provide Romantic Garden Wedding Décor",
            "Offer Serene Beach Wedding Décor",
            "Arrange Elegant Home Wedding Décor",
            "Design Modern Indoor Wedding Décor",
            "Deliver Luxurious Ballroom Wedding Décor",
            "Craft Bohemian Wedding Décor"
        ],
        "Stylish Attire & Accessories": [
            "Sell or Rent a Caftan",
            "Sell or Rent 'Robe Kabyle'",
            "Sell or Rent a Melhfa",
            "Sell or Rent a Guendora",
            "Sell or Rent 'Chedda Tlemcenia'",
            "Sell or Rent a Blousa",
            "Sell or Rent an Evening Gown",
            "Sell or Rent a Wedding Dress"
        ]
    },
    "Graduation": {
        "Decoration": [
            "Offer Enchanting Outdoor Graduation Décor",
            "Provide Elegant Home Graduation Décor",
            "Deliver Garden Graduation Décor",
            "Arrange Modern Indoor Graduation Décor",
            "Set Up Luxurious Ballroom Graduation Décor"
        ],
        "Stylish Attire & Accessories": [
            "Sell Classic Black Graduation Outfits",
            "Provide Soft Blue Graduation Outfits",
            "Offer Baby Pink Graduation Outfits",
            "Design Other Graduation Outfit Themes"
        ]
    },
    "Birthday": {
        "Decoration": [
            "Deliver Enchanting Home Birthday Décor",
            "Set Up Soft Garden Birthday Décor",
            "Offer Refreshing and Serene Beach Birthday Décor",
            "Provide Elegant Dark Theme Birthday Décor",
            "Arrange Luxurious Pink Birthday Décor"
        ],
        "Stylish Attire & Accessories": [
            "Sell Soft White Birthday Outfits",
            "Offer Classy Black Birthday Outfits",
            "Provide Refreshing Floral Style Outfits",
            "Design Other Birthday Outfit Themes"
        ]
    },
    "Baby Arrival": {
        "Decoration": [
            "Offer Enchanting Baby Girl Arrival Décor",
            "Provide Enchanting Baby Boy Arrival Décor",
            "Set Up Soft Neutral Theme Décor",
            "Deliver Modern Outdoor Baby Arrival Décor"
        ],
        "Stylish Attire & Accessories": [
            "Sell Soft Girly Baby Arrival Outfits",
            "Offer Cute Boyish Baby Arrival Outfits",
            "Provide Calm Neutral Beige Outfits",
            "Offer Elegant Mom Outfits"
        ]
    },
    "Corporate Prestige Event": {
        "Decoration": [
            "Deliver Enchanting Outdoor Corporate Décor",
            "Provide Elegant Indoor Corporate Décor",
            "Offer Luxurious Corporate Décor",
            "Design Modern Conference Room Décor"
        ],
        "Stylish Attire & Accessories": [
            "Provide Semi-Formal Classic Outfits",
            "Sell Formal Classic Outfits (Suits)",
            "Offer Especially For Hijabies Outfits",
            "Provide Formal Men’s Classic Outfits"
        ]
    }
};

// Common options for all event types
const commonOptions = {
    "Photo & Video": [
        "Capture Memories of a Dream Day",
        "Photograph Graduation Ceremonies",
        "Celebrate Professional Achievements Through Photography",
        "Create Timeless Birthday Memories",
        "Capture Precious Baby Arrival Moments"
    ],
    "Catering": [
        "Offer Baklwaoua",
        "Provide Makrout Ellouz",
        "Deliver Charek Mseker",
        "Offer Mkhebez",
        "Provide Laaraiche",
        "Sell Thouma",
        "Provide Mkhebez Dziriet",
        "Offer Mekrout",
        "Deliver Charek El Aariane",
        "Bake Dream Day Cakes",
        "Offer Sweety Cupcakes"
    ],
    "Venue": [
        "Reserve a Garden Venue",
        "Book a Luxurious Ballroom",
        "Offer Reservations for Restaurants or Cafés"
    ],
    "Event Staffing": [
        "Provide No Photography Team",
        "Offer Event Service Staff",
        "Arrange Babysitting Services",
        "Deliver Cooking Teams"
    ]
};

// Update specific options based on event type and service type
document.getElementById("service-type").addEventListener("change", updateSpecificOptions);

function updateSpecificOptions() {
    const eventType = document.getElementById("event-type").value;
    const serviceType = document.getElementById("service-type").value;
    const specificOptions = document.getElementById("specific-options");

    // Clear previous options
    specificOptions.innerHTML = "<option value=''>-- Select Specific Option --</option>";

    if (eventType && serviceType) {
        const options = optionsMap[eventType]?.[serviceType] || commonOptions[serviceType];

        if (options) {
            options.forEach(option => {
                const opt = document.createElement("option");
                opt.value = option;
                opt.textContent = option;
                specificOptions.appendChild(opt);
            });
        }
    }
}

// File upload preview
function previewImages() {
    const fileInput = document.getElementById("file-input");
    const imagePreview = document.getElementById("image-preview");
    imagePreview.innerHTML = ""; // Clear previews

    Array.from(fileInput.files).forEach(file => {
        if (file.type.startsWith("image/")) {
            const reader = new FileReader();
            reader.onload = () => {
                const img = document.createElement("img");
                img.src = reader.result;
                imagePreview.appendChild(img);
            };
            reader.readAsDataURL(file);
        }
    });
}

// Input validation
document.getElementById("addServiceForm").addEventListener("submit", function(event) {
    // Reset error messages first
    resetErrorMessages();

    const eventType = document.getElementById("event-type").value;
    const serviceType = document.getElementById("service-type").value;
    const specificOptions = document.getElementById("specific-options");
    const price = document.getElementById("price").value;
    const fileInput = document.getElementById("file-input");

    let formValid = true;

    // Validate event type
    if (!eventType) {
        displayErrorMessage("event-type-error-message", "Please select an event type.");
        formValid = false;
    }

    // Validate service type
    if (!serviceType) {
        displayErrorMessage("service-type-error-message", "Please select a service type.");
        formValid = false;
    }

    // Validate specify option
    if (!specificOptions.value) {
        displayErrorMessage("specific-options-error-message", "Please select a specific option.");
        formValid = false;
    }
    

    // Validate price
    if (!price || isNaN(price) || price <= 0) {
        displayErrorMessage("price-error-message", "Please enter a valid price.");
        formValid = false;
    }

    // Validate file upload (make sure a file is selected)
    if (!fileInput.files.length) {
        displayErrorMessage("image-error-message", "Please upload at least one image.");
        formValid = false;
    }

    // If any validation fails, prevent form submission
    if (!formValid) {
        event.preventDefault();
    }
});

// Function to display error messages under the inputs
function displayErrorMessage(inputId, message) {
    const errorElement = document.getElementById(inputId);
    errorElement.textContent = message;
    errorElement.style.display = 'block'; // Show the error message
}

// Function to reset error messages
function resetErrorMessages() {
    // Reset error messages for all inputs
    const errorElements = document.querySelectorAll('.error-message');
    errorElements.forEach(element => {
        element.style.display = 'none'; // Hide the error messages
        element.textContent = ''; // Clear the text content
    });
}

