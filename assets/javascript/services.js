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
  
  function generateProviderTabs(itemIndex) {
    let providerTabList = document.getElementById('provider-tab-list');
    let providerTabContent = document.getElementById('provider-tab-content');
    providerTabList.innerHTML = ''; // Clear existing tabs
    providerTabContent.innerHTML = ''; // Clear existing content
  
    services[itemIndex].forEach((service, providerIndex) => {
        providerTabList.innerHTML += `<li><button onclick="showProvider(${itemIndex}, ${providerIndex})">${service.name}</button></li>`;
  
        providerTabContent.innerHTML += `
        <div class="provider-item" id="provider-item-${providerIndex}" style="display: none;">
            <div class="provider-content">
                <div class="provider-info">
                    <h2>${service.name}</h2>
                    <p>Price: ${service.price}</p>
                    <div class="rating-section">
                        <h3>Rate the Service</h3>
                        <div class="stars" id="rating-item-${itemIndex}-${providerIndex}">
                            ${[1, 2, 3, 4, 5].map(star => `<span class="star" data-index="${providerIndex}" onclick="rateService(${star}, ${itemIndex}, ${providerIndex})">★</span>`).join('')}
                        </div>
                    </div>
                    <div class="comment-section">
                        <h3>Comments</h3>
                        <textarea id="comment-${itemIndex}-${providerIndex}" placeholder="Leave a comment..."></textarea>
                        <button onclick="submitComment(${itemIndex}, ${providerIndex})">Submit Comment</button>
                        <div class="comments-list" id="comments-list-${itemIndex}-${providerIndex}"></div>
                    </div>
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
  
  function rateService(stars, itemIndex, providerIndex) {
    services[itemIndex][providerIndex].rating = stars; // Update the rating for the service
    let starElements = document.querySelectorAll(`#rating-item-${itemIndex}-${providerIndex} .star`);
  
    starElements.forEach((star, i) => {
        star.classList.toggle('selected', i < stars);
    });
  
    console.log(`Rated ${stars} stars for service provider ${services[itemIndex][providerIndex].name}`);
  }
  
  function submitComment(itemIndex, providerIndex) {
      const commentInput = document.getElementById(`comment-${itemIndex}-${providerIndex}`);
      const commentText = commentInput.value.trim(); // Trim whitespace
    
      if (commentText) {
          const commentsList = document.getElementById(`comments-list-${itemIndex}-${providerIndex}`);
    
          // Placeholder user data (replace with dynamic data if available)
          const user = {
              name: "John Doe", // Replace with actual user name
              photo: "../assets/Images/user-avatar.jpg" // Replace with actual user photo URL
          };
    
          // Create the comment HTML with user photo and name
          const commentHTML = `
          <div class="comment">
              <div class="user-info">
                  <img src="${user.photo}" alt="${user.name}" class="user-photo">
                  <span class="user-name">${user.name}</span>
              </div>
              <p class="comment-text">${commentText}</p>
          </div>`;
    
          // Append the new comment to the comments list
          commentsList.innerHTML += commentHTML;
          commentInput.value = ''; // Clear the input field
          console.log(`Comment submitted for ${services[itemIndex][providerIndex].name}: ${commentText}`);
      } else {
          alert("Comment cannot be empty."); // Alert user for empty comment
      }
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