<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile Settings</title>
    <link rel="stylesheet" href="../assets/css/ServiceProviderProfile.css">
    <link rel="icon" href="../assets/Images/icon.png" type="image/png">
</head>
<section class="header">
    <nav>
            <a href="../index.php"><img src="../assets/Images/photos/lemma logo dark.png" alt="Lemma Logo"></a>
            <div class="nav-link">
                <ul>
                    <li><a href="../index.php">Home</a></li>
                    <li><a href="about.php">About us</a></li>
                    <li><a href="llog.php">Log in</a></li>
                    <li><a href="ServiceProviderProfile.php"><img src="../assets/Images/photos/account.png" alt="Account Icon"></a></li>
                </ul>
            </div>
        </nav>
        </section>
<body>

    <section class="mainContent">
    <div class="outer-container">
        <div class="container">
            <div class="profile-sidebar">
                   

                <div class="profile-pic">
                    <input type="file" id="file" name="file" onchange="updateProfilePic(event)">
                    <label for="file" class="file-label">
                        <span class="overlay">UPDATE</span>
                    </label>
                </div>
                <h2 class="name">Provider Name</h2>
                <p class="email">ProviderName@gmail.com</p>
                <br>
        
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
                
                <span class="fa fa-star checked"></span>
                <span class="fa fa-star checked"></span>
                <span class="fa fa-star checked"></span>
                <span class="fa fa-star"></span>
                <span class="fa fa-star"></span>
                <br><br>
                
            </div>
            <div class="profile-content">
                <h2>Profile Settings</h2>
                <br>
                <form class="form-section"autocomplete="off" novalidate>
                    <div class="form-group">
                        <label for="firstName">Name</label>
                        <input type="text" id="firstName" placeholder="First name" >
                    </div>
                    <div class="form-group">
                        <label for="surname">Surname</label>
                        <input type="text" id="surname" placeholder="Surname" >
                    </div>
                    <div class="form-group">
                        <label for="mobileNumber">Mobile Number</label>
                        <input type="text" id="mobileNumber" placeholder="Enter phone number" >
                    </div>
                    <div class="form-group">
                        <label for="address">Address</label>
                        <input type="text" id="address" placeholder="Enter address" >
                    </div>
                    <div class="form-group">
                        <label for="UserBankAccountNumber">Bank Account Number</label>
                        <input type="text" id="UserBankAccountNumber" placeholder="Enter Bank Account Number" >
                    </div>
                    <div class="saveButton">
                        <button type="submit" class="button">SAVE</button>
                    </div>
                </form>
            </div>
          
            <div class="experience-section">
                <br>
                <h2>Your Offerings</h2>
                <br>
                <div class="form-group">
                    <img src="../assets/Images/profile2.jpg" alt="Work Image" class="pic2">
                    <br>
                    <p class="proDetails">Offer Information</p>
                    <br>
                </div>
              <div></div>
                <button class="button" id="servButton"><a href="addService.php">Add Service</a></button>
                </div>
            </div>
        </div>
    </div>
    </section>
    <!--Message Icone-->

    <?php include '../components/messaging.php'; ?>
   
</body>

</html>
