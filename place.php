<?php
include 'includes/db_connect.php';
include 'includes/header.php';

// Get place ID from URL
$placeID = isset($_GET['id']) ? trim($_GET['id']) : "";

if ($placeID === "") {
    die("<h2>No place selected!</h2>");
}

// Use prepared statement for safety
$sql = "SELECT place_name, place_full_description, place_average_rating 
        FROM place 
        WHERE place_id = ?";

$stmt = $conn->prepare($sql);
if (!$stmt) {
    die("Prepare failed: " . $conn->error);
}

$stmt->bind_param("i", $placeID); // "i" = integer
$stmt->execute();
$result = $stmt->get_result();
?>



<div>
    <?php
    if ($row = $result->fetch_assoc()) {
        echo "<div style='margin-bottom:20px;'>";
        echo "<h1>" . htmlspecialchars($row['place_name']) . "</h1>";
        echo "<p>" . htmlspecialchars($row['place_full_description']) . "</p>";
        echo "</div>";
    } else {
        echo "<p>No place found.</p>";
    }
    ?>
</div>







<?php
$stmt->close();
$conn->close();
include 'includes/footer.php';
?>