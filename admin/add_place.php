<?php
include 'includes/admin_auth.php';
include 'includes/admin_header.php';
include '../includes/db_connect.php';

// Handle form submission
if (isset($_POST['save'])) {
    $district_id = intval($_POST['district_id']);
    $place_name = trim($_POST['place_name']);
    $short_desc = trim($_POST['place_short_description']);
    $full_desc = trim($_POST['place_full_description']);
    $latitude = floatval($_POST['latitude']);
    $longitude = floatval($_POST['longitude']);
    $avg_rating = floatval($_POST['place_average_rating']);

    $stmt = $conn->prepare("INSERT INTO place (district_id, place_name, place_short_description, place_full_description, latitude, longitude, place_average_rating) VALUES (?, ?, ?, ?, ?, ?, ?)");
    $stmt->bind_param("isssddd", $district_id, $place_name, $short_desc, $full_desc, $latitude, $longitude, $avg_rating);
    $stmt->execute();

    header("Location: manage_places.php");
    exit;
}

// Fetch districts for dropdown
$districts = $conn->query("SELECT district_id, name FROM district ORDER BY name ASC");
?>

<div class="admin-content">
    <section class="admin-slider">
        <div class="slider-content">
            <h1>Add New Place</h1>
            <p>Fill the form to add a new place to the guide.</p>
        </div>
    </section>

    <div class="container">
        <form method="POST" class="upload-form">
            <select name="district_id" required>
                <option value="">Select District</option>
                <?php while ($d = $districts->fetch_assoc()): ?>
                    <option value="<?= $d['district_id'] ?>"><?= htmlspecialchars($d['name']) ?></option>
                <?php endwhile; ?>
            </select>

            <input type="text" name="place_name" placeholder="Place Name" required>
            <textarea name="place_short_description" placeholder="Short Description" required></textarea>
            <textarea name="place_full_description" placeholder="Full Description" required></textarea>
            <input type="text" name="latitude" placeholder="Latitude" required>
            <input type="text" name="longitude" placeholder="Longitude" required>
            <input type="number" name="place_average_rating" placeholder="Average Rating" step="0.1" min="0" max="5"
                value="0" required>

            <button type="submit" name="save" class="btn-add">Add Place</button>
        </form>
    </div>
</div>


<?php include 'includes/admin_footer.php'; ?>