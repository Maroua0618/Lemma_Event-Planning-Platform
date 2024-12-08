<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Service</title>
    <link rel="stylesheet" href="../assets/css/addService.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@300..700&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400..900;1,400..900&display=swap"
        rel="stylesheet">
    <link rel="icon" href="../assets/Images/icon.png" type="image/png">
</head>

<body>
    <section id="profile">
        <h2>Add Your Service</h2>
        <div id="form-container">
            <form id="addServiceForm">
                <!-- Service Images -->
                <div class="form-group">
                    <label for="file-input" class="file-upload-label">
                        Upload Service Images
                        <input type="file" id="file-input" accept="image/png, image/jpeg" onchange="previewImages()" multiple >
                    </label>
                    <div id="image-preview"></div>
                    <div id="image-error-message" class="error-message"></div>
                </div>
                
                

                <!-- Event Type -->
                <div class="form-group">
                    <label for="event-type">Event Type</label>
                    <select id="event-type" name="event-type"  onchange="updateSubcategories()">
                        <option value="">-- Select Event Type --</option>
                        <option value="Wedding">Wedding</option>
                        <option value="Graduation">Graduation</option>
                        <option value="SignatureEvent">Signature Event</option>
                        <option value="CorporatePrestigeEvent">Corporate Prestige Event</option>
                        <option value="Birthday">Birthday</option>
                        <option value="BabyArrival">Baby Arrival</option>
                    </select>
                    <div id="event-type-error-message" class="error-message"></div>
                </div>

                <!-- Service/Product Type -->
                <div class="form-group">
                    <label for="service-type">Service/Product Type</label>
                    <select id="service-type" name="service-type"  onchange="updateSpecificOptions()">
                        <option value="">-- Select Service/Product Type --</option>
                        <option value="Decoration">Decoration</option>
                        <option value="Catering">Catering</option>
                        <option value="EventStaffing">Event Staffing</option>
                        <option value="StylishAttire">Stylish Attire & Accessories</option>
                        <option value="PhotoVideo">Photo & Video</option>
                    </select>
                    <div id="service-type-error-message" class="error-message"></div>
                </div>

                <!-- Specific Options -->
                <div class="form-group">
                    <label for="specific-options">Specific Options</label>
                    <select id="specific-options" name="specific-options" >
                        <option value="">-- Select Specific Option --</option>
                    </select>
                    <div id="specific-options-error-message" class="error-message"></div>
                </div>

                <!-- Service Price -->
                <div class="form-group">
                    <label for="price">Price ($)</label>
                    <input type="number" id="price" name="price" placeholder="Enter service price" min="1" >
                    <div id="price-error-message" class="error-message"></div>
                </div>

                <!-- Submit Button -->
                <button type="submit" class="submit-btn">Add Service</button>
            </form>
        </div>
    </section>

    <script src="../assets/javascript/addService.js"></script>
</body>
</html>
