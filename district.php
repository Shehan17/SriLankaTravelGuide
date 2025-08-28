<?php
include 'includes/db_connect.php';

// Get district name from URL
$districtName = isset($_GET['district']) ? trim($_GET['district']) : "";

if ($districtName === "") {
    die("<h2>No district selected</h2>");
}

// Fetch district info
$sqlDistrict = "SELECT * FROM district WHERE name = ?";
$stmt = $conn->prepare($sqlDistrict);
$stmt->bind_param("s", $districtName);
$stmt->execute();
$districtResult = $stmt->get_result();
$district = $districtResult->fetch_assoc();

if (!$district) {
    die("<h2>District not found</h2>");
}

// Search filter
$searchQuery = "";
if (isset($_GET['q']) && $_GET['q'] !== "") {
    $q = "%" . $_GET['q'] . "%";
    $searchQuery = " AND (p.place_name LIKE ? OR p.place_short_description LIKE ?)";
}

// Fetch places with images (LEFT JOIN to include places without images)
// Fetch places with images (LEFT JOIN to include places without images)
$sqlPlaces = "SELECT 
                p.place_id, 
                p.place_name, 
                p.place_short_description, 
                p.place_average_rating,
                pi.image_path,
                pi.caption
              FROM place p
              LEFT JOIN place_images pi ON pi.place_id = p.place_id
              WHERE p.district_id = ? $searchQuery
              ORDER BY p.place_name";

$stmt2 = $conn->prepare($sqlPlaces);
if (!$stmt2) {
    die("Prepare failed: " . $conn->error); // Optional: shows the exact SQL error
}

if ($searchQuery) {
    $stmt2->bind_param("iss", $district['district_id'], $q, $q);
} else {
    $stmt2->bind_param("i", $district['district_id']);
}

$stmt2->execute();
$placesResult = $stmt2->get_result();
?>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo htmlspecialchars($district['name']); ?> | Travel Spots</title>
    <link rel="stylesheet" href="assets/css/header.css">
    <link rel="stylesheet" href="assets/css/district.css">
    <link rel="stylesheet" href="assets/css/footer.css">
</head>

<body>

    <?php include 'includes/header.php'; ?>

    
        <h1><br><br><?php echo htmlspecialchars($district['name']); ?></h1>
        <p><?php echo htmlspecialchars($district['description']); ?></p>

        <!-- Search Form -->
        <form method="GET" class="search-bar">
            <input type="hidden" name="district" value="<?php echo htmlspecialchars($districtName); ?>">
            <input type="text" name="q" placeholder="Search for places..."
                value="<?php echo isset($_GET['q']) ? htmlspecialchars($_GET['q']) : ''; ?>">
            <button type="submit">Search</button>
        </form>

        <!-- Places -->
        <div class="card_container">
            <?php
            if ($placesResult->num_rows > 0) {
                while ($row = $placesResult->fetch_assoc()) {
                    $imgPath = $row['image_path'] ? $row['image_path'] : 'assets/images/default.jpg';
                    $altText = $row['caption'] ? $row['caption'] : htmlspecialchars($row['place_name']);
                    $districtName = htmlspecialchars($district['name']); // district name

                    echo '<a class="place_card" href="place.php?id=' . urlencode($row['place_id']) . '">';
                    echo '<img src="' . htmlspecialchars($imgPath) . '" alt="' . htmlspecialchars($altText) . '">';
                    echo '<h3>' . htmlspecialchars($row['place_name']) . '</h3>';
                    echo '<p class="district">' . $districtName . '</p>';
                    echo '<p class="stars">⭐ ' . htmlspecialchars($row['place_average_rating']) . '</p>';
                    echo '</a>';
                }
            } else {
                echo "<p>No places found in this district.</p>";
            }
            ?>
        </div>


    
    <script src="assets/js/district.js"></script>
    <?php include 'includes/footer.php'; ?>
</body>

</html>

<?php $conn->close(); ?>