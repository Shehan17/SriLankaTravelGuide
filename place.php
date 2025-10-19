<?php
include 'includes/db_connect.php';
include 'includes/header.php';

// Get place ID from URL
$placeID = isset($_GET['id']) ? trim($_GET['id']) : "";

if ($placeID === "") {
    die("<h2>No place selected!</h2>");
}

// Fetch place details including latitude and longitude
$sql = "SELECT place_name, place_full_description, place_average_rating, latitude, longitude 
        FROM place 
        WHERE place_id = ?";

$stmt = $conn->prepare($sql);
if (!$stmt) {
    die("Prepare failed: " . $conn->error);
}

$stmt->bind_param("i", $placeID);
$stmt->execute();
$result = $stmt->get_result();
?>

<!-- Internal CSS -->
<style>
:root {
    --main-bg-color: rgb(43, 29, 29);
    --main-text-color: white;
    --main-primary-color: rgb(66, 54, 19);
}

body {
    background-color: var(--main-bg-color);
    color: var(--main-text-color);
    display: flex;
    flex-direction: column;
    min-height: 100vh;
    margin: 0;
}

.place-container {
    display: flex;
    flex-direction: column;
    align-items: center;
    padding: 50px 20px;
    max-width: 1500px;
    margin: 0 auto;
    font-family: 'Dongle', sans-serif;
    text-align: left;
}

.place-container h1 {
    font-size: 3em;
    margin-bottom: 20px;
    font-weight: 700;
    color: #fff;
}

.place-description {
    line-height: 1.0;
    font-size: 2.5em;
    margin-bottom: 40px;
    white-space: pre-line;
    color: #fff;
}

.map-wrapper {
    display: flex;
    justify-content: center;
    margin-bottom: 50px;
}

.map-card {
    width: 800px;
    height: 450px;
    border-radius: 25px;
    overflow: hidden;
    background: rgba(255, 255, 255, 0.1);
    backdrop-filter: blur(15px);
    -webkit-backdrop-filter: blur(15px);
    border: 2px solid rgba(255, 255, 255, 0.3);
    box-shadow: 0 15px 40px rgba(0, 0, 0, 0.2);
    position: relative;
}

.map-card iframe {
    width: 100%;
    height: 100%;
    border: 0;
    display: block;
}

.map-card .view-map-btn {
    position: absolute;
    bottom: 15px;
    left: 50%;
    transform: translateX(-50%);
    background: rgba(255, 255, 255, 0.9);
    color: #333;
    padding: 10px 20px;
    border-radius: 20px;
    text-decoration: none;
    font-weight: 600;
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
    transition: background 0.3s ease, transform 0.3s ease;
}

.map-card .view-map-btn:hover {
    background: rgba(255, 255, 255, 1);
    transform: translateX(-50%) translateY(-3px);
}

.share-links {
    display: flex;
    gap: 15px;
    justify-content: center;
    margin-top: 15px;
}

.share-btn {
    background: rgba(255, 255, 255, 0.9);
    color: #333;
    padding: 8px 15px;
    border-radius: 20px;
    text-decoration: none;
    font-weight: 600;
    font-size: 0.9em;
    border: none;
    cursor: pointer;
    transition: background 0.3s ease, transform 0.3s ease;
}

.share-btn:hover {
    background: rgba(255, 255, 255, 1);
    transform: translateY(-2px);
}

@media (max-width: 900px) {
    .map-card {
        width: 95%;
        height: 300px;
    }
}
</style>

<div class="place-container">
<?php
if ($row = $result->fetch_assoc()) {
    $placeName = htmlspecialchars($row['place_name']);
    $description = htmlspecialchars($row['place_full_description']);
    $lat = htmlspecialchars($row['latitude']);
    $lng = htmlspecialchars($row['longitude']);
    $mapUrl = "https://www.google.com/maps?q={$lat},{$lng}";

    echo "<h1>{$placeName}</h1>";
    echo "<p class='place-description'>{$description}</p>";

    if (!empty($lat) && !empty($lng)) {
        echo "
        <div class='map-wrapper'>
            <div class='map-card'>
                <iframe 
                    src='https://www.google.com/maps?q={$lat},{$lng}&hl=en&z=15&output=embed' 
                    allowfullscreen 
                    loading='lazy' 
                    referrerpolicy='no-referrer-when-downgrade'>
                </iframe>
                <a class='view-map-btn' href='{$mapUrl}' target='_blank'>
                    View on Google Maps
                </a>

                <div class='share-links'>
                    <button class='share-btn' onclick=\"copyToClipboard('{$mapUrl}')\">📋 Copy Link</button>
                    <a class='share-btn' href='https://wa.me/?text=Check%20out%20this%20place!%20{$mapUrl}' target='_blank'>💬 WhatsApp</a>
                    <a class='share-btn' href='https://t.me/share/url?url={$mapUrl}&text=Check%20out%20this%20place!' target='_blank'>📢 Telegram</a>
                </div>
            </div>
        </div>";
    } else {
        echo "<p style='color:#ddd;'>Map data not available for this location.</p>";
    }
} else {
    echo "<p>No place found.</p>";
}
?>
</div>

<script>
function copyToClipboard(text) {
    navigator.clipboard.writeText(text)
        .then(() => alert("✅ Link copied to clipboard!"))
        .catch(err => {
            console.error("Error copying link: ", err);
            alert("❌ Failed to copy link.");
        });
}
</script>

<?php
$stmt->close();
$conn->close();
include 'includes/footer.php';
?>
