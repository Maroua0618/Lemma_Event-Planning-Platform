<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Professional Event Staffing Solutions</title>
    <link rel="stylesheet" href="../assets/css/services.style.css" />
    <link rel="icon" href="../assets/Images/icon.png" type="image/png">
</head>
<body>
<?php
$videoSrc = ""; // Video file for the header
$imageBackground = "../assets/Images/AttireImages/Images6/img0.jpg"; // No image background
$serviceName = "Event Staffing Services"; // Title of the service
include '../components/header.php';
?>
<section class="Services">
        <div class="description">
            <div class="image-container">
                <img src="../assets/Images/photos/flower-for-main.png" alt="Small Image">
                <h2>How would you like your <img src="../assets/Images/photos/lemma logo dark.png" alt="Lemma Logo" style="width: 150px;"></a> to look like? </h2>
          </div>
          </div>
        <section id="types-of-events">
            
            <div class="cards-area">

           
        
                <div class="card" onclick="openPopup(0)"  
        
        
                data-img="../assets/Images/AttireImages/Images6/img1.jpg">
        
                <img src="../assets/Images/AttireImages/Images6/img1.jpg" />
        
                <div class="overlay">
        
                    <h3>No Photography Team</h3>

        
                    <a href="javascript:void(0);"class="button-explore-details" >Explore Details</a>
        
                </div>
        
             </div>

     
             <div class="card" onclick="openPopup(1)" 
     
     
                data-img="../assets/Images/AttireImages/Images6/img2.jpg">
     
                <img src="../assets/Images/AttireImages/Images6/img2.jpg"  />
     
                  <div class="overlay">
                  <h3>Event Service Staff</h3>
                  

                  <a href="javascript:void(0);"class="button-explore-details" >Explore Details</a>
     
                </div>
     
             </div>

     
     
             <div class="card" onclick="openPopup(2)" 
     
     
     
             data-img="pics/pexels-hellojoshwithers-26088007.jpg">
     
             <img src="../assets/Images/AttireImages/Images6/img3.jpg"  />
     
                 <div class="overlay">
     
                 <h3>Baby Sitting Service</h3>
                 

     
                 <a href="javascript:void(0);" class="button-explore-details" >Explore Details</a>
     
                </div>
     
             </div>

    
             

   

             <div class="card" onclick="openPopup(3)" 
              data-img="../assets/Images/AttireImages/Images6/img4.jpg">
             <img src="../assets/Images/AttireImages/Images6/img4.jpg" alt="Cooking team" />
                <div class="overlay">
                 <h3>Cooking Team</h3>
                 

                 <a href="javascript:void(0);" class="button-explore-details">Explore Details</a>
                 </div>
             </div>

            

             

             

             
     </div>
        
    </section>
</section>
    
    <!-- Popup Modal --><div id="overlay"></div>
    <div class="popup" id="popup">
        <div id="popup-title" style="font-size: 24px; color: white; text-align: center;"></div>
    
        <div class="popup-content">
            <p class="quote">"Enjoy the lovely moments and let the service to us."
            </p> 

          <span class="close" onclick="closePopup()">&times;</span>
          <p id="popup-desc"></p>
          <ul class="provider-tab-list" id="provider-tab-list">
          </ul>
          <div class="provider-tab-content" id="provider-tab-content">
          </div>
          <div class="message-section">
            <button class="purchase-button" onclick="window.open('https://www.adahabya.com', '_blank')">
                Purchase
            </button>
            <script>
                function generateProductId(serviceIndex, providerIndex) {
                    return 206 + (serviceIndex * 5) + providerIndex;
                }

                let services = Array.from({ length: 4 }, (_, serviceIndex) => [
                    { name: `Service Provider ${serviceIndex + 1}A`, price: `$${200 + serviceIndex * 20}`, image: `../assets/Images/AttireImages/Images6/image${serviceIndex + 1}a.jpg`, rating: 0, productId: generateProductId(serviceIndex, 0) },
                    { name: `Service Provider ${serviceIndex + 1}B`, price: `$${220 + serviceIndex * 20}`, image: `../assets/Images/AttireImages/Images6/image${serviceIndex + 1}b.jpg`, rating: 0, productId: generateProductId(serviceIndex, 1) },
                    { name: `Service Provider ${serviceIndex + 1}C`, price: `$${240 + serviceIndex * 20}`, image: `../assets/Images/AttireImages/Images6/image${serviceIndex + 1}c.jpg`, rating: 0, productId: generateProductId(serviceIndex, 2) },
                    { name: `Service Provider ${serviceIndex + 1}D`, price: `$${260 + serviceIndex * 20}`, image: `../assets/Images/AttireImages/Images6/image${serviceIndex + 1}d.jpg`, rating: 0, productId: generateProductId(serviceIndex, 3) },
                    { name: `Service Provider ${serviceIndex + 1}E`, price: `$${280 + serviceIndex * 20}`, image: `../assets/Images/AttireImages/Images6/image${serviceIndex + 1}e.jpg`, rating: 0, productId: generateProductId(serviceIndex, 4) }
                ]);
            </script>
        </div>
        
        
          
  
</div>
</div>
    <script src="../assets/javascript/services.js"></script>
    <?php include '../components/footer.php'; ?>
    <?php include '../components/messaging.php'; ?>

   </body>

</html>