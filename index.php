<?php
$imagePath = "temp_backgroundImage/background_img.png";
?>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Travel Spot</title>
    <link rel="stylesheet" href="assets/css/header.css">
</head>

<body style="background: url('<?php echo $imagePath; ?>') no-repeat center/cover; background-size: cover; margin:0;">

    <!-- Header -->
    <?php include 'includes/header.php'; ?>
    <div style="height:70px;"></div>
  
    <!-- Main content -->
    <div class="bodytexttype1 fade-in">
        Travel Spot
    </div>
    <div class="fadein3 bodytexttype2">DISCOVER THE BEST PLACE</div>
    <div class="littletext fadein2 delayed-text">
        <h1>
            <span class="highlight-animate">Ready to explore the world</span> <br>but don’t know <br>where to start?
        </h1>
        <br>
        Our travel guide gives you the best <br>tips, destinations, and local secrets to help you <br>travel smarter,
        safer, and with more excitement. <br>
        Let the journey begin — your adventure starts here.<br>
    </div>

    <!-- Parallax Section -->
    <section class="parallax">
        <div class="parallax-content">
            <h1>Welcome to My Site</h1>
            <p>Enjoy the parallax effect as you scroll</p>
        </div>
    </section>

    <!-- About Section -->
    <section class="content-section">
        <h2>About</h2>
        <p>
            About Us – Your Travel Spot 🌍
            <br><br>
            We believe that every journey tells a story. Our travel spot is here to guide you through breathtaking
            destinations, hidden gems, and unforgettable experiences from around the world.
            <br><br>
            Whether you dream of watching the sunrise from a quiet mountain peak, feeling the warm sand beneath your
            feet on a tropical beach, or wandering through vibrant city streets filled with culture and life — we bring
            you closer to those moments.
            <br><br>
            Our mission is simple: inspire your next adventure and help you travel smarter. We share real experiences,
            practical tips, and honest reviews so you can explore with confidence. From budget-friendly escapes to
            luxury getaways, there’s a destination for every kind of traveler.
            <br><br>
            So pack your bags, open your heart to new experiences, and let’s turn your travel dreams into reality. 🧳✈️
            Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse varius...
        </p>
    </section>

    <!-- More Content Section -->
    <section class="content-section">
        <h2>More Content</h2>
        <p>More text goes here so you can scroll and see the parallax effect in action.</p>
    </section>

    <!-- Scroll to Top Button -->
    <button id="scrollTopBtn" title="Go to top">
        <div class="arrowContainer">
            <h2>⬆</h2>
        </div>
    </button>

    <!-- Scripts -->
    <script src="script.js"></script>
    <script src="main.js"></script>

</body>

</html>