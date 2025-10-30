<?php
include 'includes/db_connect.php';  // connect to database
include 'includes/header.php';      // include header
$query = isset($_GET['q']) ? trim($_GET['q']) : '';
?>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Results - Travel Spot</title>
    <link rel="stylesheet" href="assets/css/search_results.css">
    <link rel="stylesheet" href="assets/css/distric_temp.css"> <!-- For matching district card style -->
</head>

<body>

    <!-- ===== Hero / Search Section ===== -->
    <div class="district-hero">
        <div class="heading_container">
            <h1>Search Results</h1>
            <?php if ($query !== ''): ?>
                <p>Results for "<?php echo htmlspecialchars($query); ?>"</p>
            <?php else: ?>
                <p>Enter a keyword in the search bar above</p>
            <?php endif; ?>
        </div>

        <form method="GET" class="search-bar" action="search_results.php">
            <input type="text" name="q" placeholder="Search for places..."
                value="<?php echo isset($_GET['q']) ? htmlspecialchars($_GET['q']) : ''; ?>" required>
            <button type="submit">
                <img src="assets/header_icons/search_icon.png" alt="Search">
            </button>
        </form>
    </div>

    <!-- ===== Places Grid ===== -->
    <div class="card_container">
        <?php
        if ($query !== '') {
            $stmt = $conn->prepare("SELECT p.place_id, p.place_name, p.place_short_description, p.place_average_rating, pi.image_path, pi.caption
                            FROM place p
                            LEFT JOIN place_images pi ON pi.place_id = p.place_id
                            WHERE p.place_name LIKE ?
                            ORDER BY p.place_average_rating DESC");
            $searchTerm = "%{$query}%";
            $stmt->bind_param("s", $searchTerm);
            $stmt->execute();
            $result = $stmt->get_result();

            if ($result->num_rows > 0) {
                while ($row = $result->fetch_assoc()) {
                    $imgPath = $row['image_path'] ? $row['image_path'] : 'assets/images/default.jpg';
                    $altText = $row['caption'] ? $row['caption'] : htmlspecialchars($row['place_name']);
                    echo '<a class="place_card" href="../place.php?id=' . urlencode($row['place_id']) . '">';
                    echo '<img src="' . htmlspecialchars($imgPath) . '" alt="' . htmlspecialchars($altText) . '">';
                    echo '<h3>' . htmlspecialchars($row['place_name']) . '</h3>';
                    echo '<p class="stars">⭐ ' . htmlspecialchars($row['place_average_rating']) . '</p>';
                    echo '</a>';
                }
            } else {
                echo "<p style='text-align:center; font-size:1.2rem;'>No results found.</p>";
            }
        }
        ?>
    </div>

</body>

</html>
<script src="assets/js/district.js"></script>
<?php include 'includes/footer.php'; ?>
<?php $conn->close(); ?>