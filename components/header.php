<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Graduation</title>
    <link rel="stylesheet" href="../assets/css/header.css" />
    <link rel="icon" href="../assets/Images/icon.png" type="image/png">
  </head>

<section class="header" 
  <?php if (!empty($imageBackground)) : ?>
    style="background-image: url('<?= $imageBackground ?>');"
  <?php endif; ?>
>
  <?php if (!empty($videoSrc)) : ?>
    <div class="video-container">
      <video autoplay muted loop playsinline class="header-video">
        <source src="<?= $videoSrc ?>" type="video/mp4">
        Your browser does not support the video tag.
      </video>
    </div>
  <?php endif; ?>

  <nav>
    <a href="../index.php">
      <img src="../assets/Images/photos/lemma logo dark.png" alt="Lemma Logo" />
    </a>
    <div class="nav-link">
      <ul>
        <li><a href="../index.php">Home</a></li>
        <!-- Dropdown menu for Events -->
        <li class="dropdown">
          <a href="#" class="dropbtn">Events</a>
          <div class="dropdown-content">
            <a href="../pages/Graduation.php">Graduation</a>
            <a href="../pages/Wedding.php">Weddings</a>
            <a href="../pages/Birthday.php">Birthday</a>
            <a href="../pages/CorporatePrestigeEvents.php">Prestige Events</a>
            <a href="../pages/SignatureEvents.php">General Events</a>
            <a href="../pages/BabyArrivalCelebration.php">Baby Arrival</a>
          </div>
        </li>
        <li><a href="../pages/about.php">About us</a></li>
        <li><a href="../pages/llog.php">Log in</a></li>
        <li>
          <a href="../pages/ServiceProviderProfile.php">
            <img src="../assets/Images/photos/account.png" alt="Account Icon" />
          </a>
        </li>
      </ul>
    </div>
  </nav>

  <img class="svg-overlay" src="../assets/Images/photos/Untitled-1.svg" alt="SVG Overlay" />

  <?php if (!empty($serviceName)) : ?>
    <div class="Service_Name">
      <h1><?= $serviceName ?></h1>
    </div>
  <?php endif; ?>
</section>

</html>
