<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Travel Spot</title>
    <link rel="stylesheet" href="assets/css/header.css">
    <link rel="stylesheet" href="assets/css/footer.css">
    <link rel="icon" href="img/icon/icon.png" type="image/x-icon">



    <?php
    $page = basename($_SERVER['PHP_SELF']);

    switch ($page) {
        case 'index.php':
            echo '<link rel="stylesheet" href="assets/css/style.css">';
            break;
        case 'district.php':
        case 'place.php':
            echo '<link rel="stylesheet" href="assets/css/district.css">';
            break;
        case 'all_districts.php':
            echo '<link rel="stylesheet" href="assets/css/main.css">';
            break;
    }
    ?>

</head>

<body>
    <nav class="glass-nav">
        <div class="nav-left">
            <div class="logo">
                <img src="assets/header_icons/icon.png" class="nav-logo" alt="Logo">
                TRAVEL SPOT
            </div>

            <ul class="nav-links">
                <li><a href="index.php">Home</a></li>

                <li><a href="all_districts.php">Districts</a></li>
                <li><a href="about_us.php">About Us</a></li>
              
            </ul>
        </div>
        <div class="nav-right">
            <div class="nav-right">
                <div class="nav-search">
                    <form action="search_results.php" method="GET" class="search-form">
                        <input type="text" name="q" placeholder="Search..." class="search-input" required>
                        <button type="submit" class="search-btn">
                            <img src="assets/header_icons/search_icon.png" alt="Search">
                        </button>
                    </form>
                </div>
            </div>

        </div>
        </div>

    </nav>

    <script src="assets/js/header.js"></script>