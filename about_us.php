<?php
include 'includes/db_connect.php';
include 'includes/header.php';
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us - Sri Lanka Travel Guide</title>
    <link rel="stylesheet" href="assets/css/district.css">
    <link rel="stylesheet" href="assets/css/about_us.css">

    
</head>

<body>

    <div class="about-container">
        <div class="about-section">
            <h1>About Travel Spot </h1>
            <p>Welcome! Our mission is to help travelers discover the hidden gems of Sri Lanka in a simple, interactive,
                and reliable way.</p>
            <p>We provide district guides, place cards with pictures, travel tips, and maps to ensure you have the best
                experience exploring Sri Lanka.</p>
        </div>

        <div class="about-section">
            <h2>Our Story</h2>
            <p>Founded by a young Sri Lankan traveler, this site is dedicated to making local travel easier, enjoyable,
                and fun. Every picture and guide is carefully curated from real experiences.</p>
        </div>

        <div class="about-section">
            <h2>What You Can Explore</h2>
            <div class="about-cards">
                <div class="about-card">
                    <h3>District Guides</h3>
                    <p>Detailed guides for each district with must-see places and hidden gems.</p>
                </div>
                <div class="about-card">
                    <h3>Travel Tips</h3>
                    <p>Helpful tips for transportation, safety, and the best travel times.</p>
                </div>
                <div class="about-card">
                    <h3>Interactive Maps</h3>
                    <p>Locate all attractions easily with our interactive maps and place cards.</p>
                </div>
            </div>
        </div>

        <div class="about-section about-cta">
            <a href="all_districts.php">Start Exploring Districts</a>
        </div>
    </div>

</body>

</html>

<?php
include 'includes/footer.php';
$conn->close();
?>