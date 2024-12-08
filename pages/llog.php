<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <link rel="stylesheet" href="../assets/css/llog.css" />
  <link rel="icon" href="../assets/Images/icon.png" type="image/png">
  <title>Sign In</title>
</head>

<body>
     

  <!--general sign-->
  <div class="generalSign" id="generalSign">
    <div class="genrsing sign-up">
      <form id="signUpForm" action="/index.php" method="post" autocomplete="off" novalidate>
        <h1>Create Account</h1>
        <input type="text" id="signUpName" placeholder="Name"  />
        <input type="email" id="signUpEmail" name="user_email" placeholder="Enter Your Email" />
        <input type="password" id="signUpPassword" name="user_password" class="passwordEye"
          placeholder="Enter Your Password"  minlength="8" />
        <input type="password" id="confirmPassword" placeholder="Confirm Your Password"  />
        <select id="userType" name="userType" class="userType" placeholder="Type Of User" >
          <optgroup>
            <option value="" selected hidden>Choose your type</option>
            <option value="1">Service Provider</option>
            <option value="2">User</option>
          </optgroup>
        </select>

        <!-- Error message for sign-up -->
        <div id="signUpError" class="error-message"></div>

        <!-- Form fields go here -->
        <button type="submit">Sign Up</button>
      </form>
    </div>

    <div class="genrsing sign-in">
      <form id="signInForm" autocomplete="off" novalidate>
        <h1>Sign In</h1>
        <input type="email" id="signInEmail" name="user_email" placeholder="Enter Your Email" />
        <input type="password" id="signInPassword" name="user_password" placeholder="Enter Your Password" />
          
          <!-- Error message for sign-in -->
          <div id="signInError" class="error-message"></div>
          <a href="forgot_password.html">Forget Your Password?</a>

        <!-- Form fields go here -->
        <button type="submit">Sign In</button>
      </form>
    </div>

    <div class="generalSwap">
      <!-- swap left -->
      <div class="swap">
        <div class="genswap swap-left">
          <h1>Excited to Have You Join Us!</h1>
          <br />
          <p>
            Become a part of Lemma by creating your profile, and enjoy full
            access to all our features!
          </p>
          <button class="hidden" id="login">Sign In</button>
        </div>
        <div class="genswap swap-right">
          <h1>Welcome Back!</h1>
          <br />
          <p>
            Welcome back to Lemma! Log in to access all our features and
            continue enjoying your event planning experience!
          </p>
          <button class="hidden" id="logup">Sign Up</button>
        </div>
      </div>
    </div>
  </div>

  <script src="../assets/javascript/llog.js"></script>
</body>

</html>