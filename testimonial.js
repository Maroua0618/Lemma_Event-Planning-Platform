document.addEventListener("DOMContentLoaded", function () {
  // Get DOM elements
  const slidesContainer = document.querySelector(".slides");
  let slides = document.querySelectorAll(".slide"); // Use let for re-assignment
  const dotsContainer = document.querySelector(".slider-dots");
  const feedbackModal = document.getElementById("feedbackModal");
  const addFeedbackBtn = document.getElementById("addFeedbackBtn");
  const closeBtn = document.querySelector(".close-btn");
  const feedbackForm = document.getElementById("feedbackForm");
  const feedbackConfirmation = document.getElementById("feedbackConfirmation");

  let currentSlide = 0;
  let slideInterval;

  // Create dots for each slide
  slides.forEach((_, index) => {
    const dot = document.createElement("div");
    dot.classList.add("dot");
    if (index === 0) dot.classList.add("active");
    dot.addEventListener("click", () => goToSlide(index));
    dotsContainer.appendChild(dot);
  });

  // Function to update slide position
  function updateSlidePosition() {
    slidesContainer.style.transform = `translateX(-${currentSlide * 100}%)`; // Correct template literal
    document.querySelectorAll(".dot").forEach((dot, index) => {
      dot.classList.toggle("active", index === currentSlide);
    });
  }

  // Function to go to specific slide
  function goToSlide(index) {
    currentSlide = index;
    updateSlidePosition();
    resetInterval();
  }

  // Function to go to next slide
  function nextSlide() {
    currentSlide = (currentSlide + 1) % slides.length;
    updateSlidePosition();
  }

  // Function to reset interval
  function resetInterval() {
    clearInterval(slideInterval);
    slideInterval = setInterval(nextSlide, 4000);
  }

  // Start auto-sliding
  resetInterval();

  // Modal functionality for adding feedback
  addFeedbackBtn.onclick = () => {
    feedbackModal.style.display = "block";
  };

  // Close modal
  closeBtn.onclick = () => {
    feedbackModal.style.display = "none";
  };

  // Close modal if clicking outside of it
  window.onclick = (event) => {
    if (event.target === feedbackModal) {
      feedbackModal.style.display = "none";
    }
  };

  // Handle form submission
  feedbackForm.onsubmit = (e) => {
    e.preventDefault();

    // Collect form data
    const name = document.getElementById("name").value;
    const eventType = document.getElementById("eventType").value;
    const feedback = document.getElementById("feedback").value;
    const imageFile = document.getElementById("userImage")
      ? document.getElementById("userImage").files[0]
      : null;

    // Create new slide element
    const newSlide = document.createElement("div");
    newSlide.className = "slide";

    // Set image URL or default image
    const imageUrl = imageFile
      ? URL.createObjectURL(imageFile)
      : "photos/default-user.jpg";

    // Set slide HTML
    newSlide.innerHTML = `
      <div class="client_info">
        <img src="${imageUrl}" alt="" class="image" />
        <span class="name">${name}</span>
      </div>
      <p>"${feedback}"</p>
      <i class="bx bxs-quote-alt-left quote-icon"></i>
      <div class="event-type">${eventType}</div>
    `;

    // Append new slide to the container
    slidesContainer.appendChild(newSlide);

    // Add new dot for the new slide
    const newDot = document.createElement("div");
    newDot.classList.add("dot");
    newDot.addEventListener("click", () => goToSlide(slides.length)); // Go to the last slide
    dotsContainer.appendChild(newDot);

    // Update slides NodeList
    slides = document.querySelectorAll(".slide");

    // Go to the new slide
    goToSlide(slides.length - 1);

    // Show feedback confirmation message
    feedbackConfirmation.style.display = "block";

    // Reset the form and close modal after a delay
    setTimeout(() => {
      feedbackForm.reset();
      feedbackForm.style.display = "block";
      feedbackModal.style.display = "none";
      feedbackConfirmation.style.display = "none";
    }, 3000);
  };
});
