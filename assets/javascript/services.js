<<<<<<< HEAD
// Function to open a popup
function openPopup(itemIndex) {
    generateProviderTabs(itemIndex);
    showProvider(itemIndex, 0);
    const popup = document.getElementById("popup");
    const overlay = document.getElementById("overlay");
    
    popup.style.display = "flex"; // Make popup visible
    popup.style.opacity = 0; // Start hidden
  
    setTimeout(() => {
        popup.style.opacity = 1; // Fade in
    }, 10); // Short delay for the transition
  
    overlay.style.display = "block"; // Show overlay
    document.body.classList.add('blur'); // Add blur effect to background
  }
  
  function closePopup() {
    const popup = document.getElementById('popup');
    const overlay = document.getElementById('overlay');
    
    popup.style.opacity = 0; // Start fade out
    setTimeout(() => {
        popup.style.display = 'none'; // Hide the popup after fading out
    }, 300); // Duration of fade out
    
    overlay.style.display = 'none'; // Hide overlay
    document.body.classList.remove('blur'); // Remove blur effect from background
  }
  document.addEventListener('DOMContentLoaded', () => {
    fetchChatHistory();
    initAutocomplete();
});



function calculatePrice() {
    const startDate = new Date(document.getElementById('start-date').value);
    const endDate = new Date(document.getElementById('end-date').value);
    if (isNaN(startDate) || isNaN(endDate)) return;

    const days = Math.ceil((endDate - startDate) / (1000 * 60 * 60 * 24)) + 1;
    const priceElements = document.querySelectorAll('.provider-item .price');
    priceElements.forEach(priceEl => {
        const basePrice = parseFloat(priceEl.dataset.basePrice);
        priceEl.textContent = `$${basePrice * days}`;
    });

    checkAvailability(startDate, endDate);
}

async function checkAvailability(startDate, endDate) {
    const response = await fetch('../../pages/check_availability.php', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json',
        },
        body: JSON.stringify({
            start_date: startDate.toISOString().split('T')[0],
            end_date: endDate.toISOString().split('T')[0],
        })
    });

    const data = await response.json();
    const availabilityMessage = document.getElementById('availability-message');
    if (data.available) {
        availabilityMessage.style.display = 'none';
    } else {
        availabilityMessage.style.display = 'block';
    }
}

function initAutocomplete() {
    const input = document.getElementById('service-location');
    const autocomplete = new google.maps.places.Autocomplete(input);
}

function generateProviderTabs(itemIndex) {
    let providerTabList = document.getElementById('provider-tab-list');
    let providerTabContent = document.getElementById('provider-tab-content');
    providerTabList.innerHTML = '';
    providerTabContent.innerHTML = '';

    services[itemIndex].forEach((service, providerIndex) => {
        providerTabList.innerHTML += `
            <li><button onclick="showProvider(${itemIndex}, ${providerIndex})">${service.name}</button></li>`;

        providerTabContent.innerHTML += `
            <div class="provider-item" id="provider-item-${providerIndex}" style="display: none;">
                <div class="provider-content">
                    <div class="provider-info">
                        <h2>${service.name}</h2>
                        <p class="price" data-base-price="${service.price}">Price: $${service.price}</p>
                    </div>
                    <div class="provider-image">
                        <img src="${service.image}" alt="${service.name} service image" />
                    </div>
                </div>
            </div>`;
    });
}

function showProvider(itemIndex, providerIndex) {
    let providerItems = document.querySelectorAll('.provider-item');
    providerItems.forEach((item, i) => {
        item.style.display = (i === providerIndex) ? 'block' : 'none';
    });

    const selectedService = services[itemIndex][providerIndex];
    document.getElementById("popup-title").textContent = selectedService.name;

    const tabButtons = document.querySelectorAll('.provider-tab-list button');
    tabButtons.forEach((button, i) => {
        button.classList.remove('active');
        if (i === providerIndex) {
            button.classList.add('active');
        }
    });
}
=======
function openPopup(themeId) {
    console.log("Opening popup for themeId:", themeId); // Debug: Log the theme ID

    // Fetch products for the specified theme ID
    fetch(`fetch_products.php?theme_id=${themeId}`)
        .then(response => {
            if (!response.ok) {
                throw new Error('Network response was not ok');
            }
            return response.json();
        })
        .then(data => {
            // Populate the services array with products
            window.services = data.map((product, index) => ({
                name: product.Name,
                price: `$${product.price}`,
                image: product.photo,
                rating: 0,
                productId: product.product_id
            }));
            console.log("Services array:", window.services); // Debugging

            // Generate provider tabs and show the popup
            generateProviderTabs();
            showProvider(0); // Default to the first provider
            showPopup();
        })
        .catch(error => {
            console.error('Error fetching products:', error);
        });
}
  
>>>>>>> 77a05c97fd674ae326be645bf8d38753e9b9869a
 // Updated services.js with database integration
async function rateService(stars, itemIndex, providerIndex) {
    try {
        const productId = services[itemIndex][providerIndex].productId; // You'll need to add this to your services array
        
        const response = await fetch('handle_rating.php', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify({
                action: 'add_feedback',
                product_id: productId,
                comment: stars.toString() // Store rating as a comment
            })
        });

        const data = await response.json();
        
        if (data.success) {
            // Update visual feedback
            let starElements = document.querySelectorAll(`#rating-item-${itemIndex}-${providerIndex} .star`);
            starElements.forEach((star, i) => {
                star.classList.toggle('selected', i < stars);
            });
            
            // Update the service's rating in the local array
            services[itemIndex][providerIndex].rating = stars;
            
            // Reload all feedback for this product
            await loadProductFeedback(productId, itemIndex, providerIndex);
        } else {
            throw new Error(data.error || 'Failed to submit rating');
        }
    } catch (error) {
        alert('Error submitting rating: ' + error.message);
    }
}

async function submitComment(itemIndex, providerIndex) {
    const commentInput = document.getElementById(`comment-${itemIndex}-${providerIndex}`);
    const commentText = commentInput.value.trim();
    
    if (!commentText) {
        alert("Comment cannot be empty.");
        return;
    }
    
    try {
        const productId = services[itemIndex][providerIndex].productId;
        
        const response = await fetch('handle_rating.php', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify({
                action: 'add_feedback',
                product_id: productId,
                comment: commentText
            })
        });
        
        const data = await response.json();
        
        if (data.success) {
            // Clear input
            commentInput.value = '';
            
            // Reload all feedback
            await loadProductFeedback(productId, itemIndex, providerIndex);
        } else {
            throw new Error(data.error || 'Failed to submit comment');
        }
    } catch (error) {
        alert('Error submitting comment: ' + error.message);
    }
}

async function loadProductFeedback(productId, itemIndex, providerIndex) {
    try {
        const response = await fetch('../../pages/handle_rating.php', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify({
                action: 'get_feedback',
                product_id: productId
            })
        });
        
        const data = await response.json();
        
        if (data.success) {
            // Update comments list
            const commentsList = document.getElementById(`comments-list-${itemIndex}-${providerIndex}`);
            commentsList.innerHTML = data.comments.map(comment => `
                <div class="comment">
                    <div class="user-info">
                        <img src="${comment.Photo || '../assets/Images/photos/account.png'}" alt="${comment.Name}" class="user-photo">
                        <span class="user-name">${comment.Name}</span>
                    </div>
                    <p class="comment-text">${comment.comment}</p>
                </div>
            `).join('');
            
            // Update rating display if available
            if (data.rating_stats) {
                const ratingDisplay = document.getElementById(`rating-display-${itemIndex}-${providerIndex}`);
                if (ratingDisplay) {
                    ratingDisplay.textContent = `Average Rating: ${data.rating_stats.average_rating} (${data.rating_stats.total_ratings} ratings)`;
                }
            }
        }
    } catch (error) {
        console.error('Error loading feedback:', error);
    }
}

// Modify your generateProviderTabs function to include the productId
function generateProviderTabs() {
    console.log("Services array:", window.services); // Debug: Log the entire services array

    if (!window.services || !Array.isArray(window.services)) {
        console.error("Services array is not defined or is not an array.");
        return;
    }

    let providerTabList = document.getElementById('provider-tab-list');
    let providerTabContent = document.getElementById('provider-tab-content');
    providerTabList.innerHTML = '';
    providerTabContent.innerHTML = '';

    // Use window.services directly (it's already an array)
    window.services.forEach((service, providerIndex) => {
        providerTabList.innerHTML += `
            <li><button onclick="showProvider(${providerIndex})">${service.name}</button></li>`;

        providerTabContent.innerHTML += `
            <div class="provider-item" id="provider-item-${providerIndex}" style="display: none;">
                <div class="provider-content">
                    <div class="provider-info">
                        <h2>${service.name}</h2>
                        <p>Price: ${service.price}</p>
                        <div class="rating-section">
                            <h3>Rate the Service</h3>
                            <div class="stars" id="rating-item-${providerIndex}">
                                ${[1,2,3,4,5].map(star => 
                                    `<span class="star" onclick="rateService(${star}, ${providerIndex})">★</span>`
                                ).join('')}
                            </div>
                            <div id="rating-display-${providerIndex}"></div>
                        </div>
                        <div class="comment-section">
                            <h3>Comments</h3>
                            <textarea id="comment-${providerIndex}" placeholder="Leave a comment..."></textarea>
                            <button onclick="submitComment(${providerIndex})">Submit Comment</button>
                            <div class="comments-list" id="comments-list-${providerIndex}"></div>
                        </div>
                    </div>
                    <div class="provider-image">
                        <img src="${service.image}" alt="${service.name} service image" />
                    </div>
                </div>
            </div>`;
    });
}
  
function showProvider(providerIndex) {
    console.log("Showing provider:", providerIndex); // Debug: Log the provider index

    if (!window.services || !Array.isArray(window.services)) {
        console.error("Services array is not defined or is not an array.");
        return;
    }

    const selectedService = window.services[providerIndex]; // Access the provider directly
    if (!selectedService) {
        console.error("No service found at index:", providerIndex);
        return;
    }

    // Update the popup title
    document.getElementById("popup-title").textContent = selectedService.name;

    // Show the provider content
    let providerItems = document.querySelectorAll('.provider-item');
    providerItems.forEach((item, i) => {
        item.style.display = (i === providerIndex) ? 'block' : 'none';
    });

    // Highlight the active tab
    const tabButtons = document.querySelectorAll('.provider-tab-list button');
    tabButtons.forEach((button, i) => {
        button.classList.remove('active');
        if (i === providerIndex) {
            button.classList.add('active');
        }
    });
}

  
  function showPopup() {
    document.getElementById('popup').style.display = 'flex';
    document.getElementById('popup').style.opacity = '1';
    document.getElementById('overlay').style.display = 'block';
  }
  
  // Add event listener to close popup when clicking outside
  document.getElementById('overlay').addEventListener('click', (event) => {
    if (event.target === document.getElementById('overlay')) {
      closePopup();
    }
  });
