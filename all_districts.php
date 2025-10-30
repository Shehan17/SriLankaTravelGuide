<?php
include 'includes/db_connect.php';
include 'includes/header.php'; ?>

<link rel="stylesheet" href="assets/css/all_districts.css">
<?php

// Fetch all districts
$sql = "SELECT district_id, name FROM district ORDER BY name ASC";
$districtResult = $conn->query($sql);

// Fetch all district images
$districtImages = [];
$sqlImages = "SELECT district_id, image_path, caption 
              FROM place_images
              ORDER BY district_id, image_id ASC";
$imageResult = $conn->query($sqlImages);

if ($imageResult && $imageResult->num_rows > 0) {
    while ($img = $imageResult->fetch_assoc()) {
        $districtId = $img['district_id'];
        if (!isset($districtImages[$districtId])) {
            $districtImages[$districtId] = [];
        }
        $districtImages[$districtId][] = $img;
    }
}

?>

<div class="page-heading">Explore Districts</div>

<div class="card_container">
    <?php
    if ($districtResult && $districtResult->num_rows > 0) {
        while ($district = $districtResult->fetch_assoc()):
            $districtId = $district['district_id'];
            $districtName = htmlspecialchars($district['name']);
            $images = isset($districtImages[$districtId]) ? $districtImages[$districtId] : [['image_path' => 'assets/images/default-district.png', 'caption' => $districtName]];
            ?>
            <a class="place_card" href="district.php?district=<?php echo urlencode($districtName); ?>">
                <div class="slideshow" data-images='<?php echo json_encode($images, JSON_HEX_APOS | JSON_HEX_QUOT); ?>'>
                    <img src="<?php echo htmlspecialchars($images[0]['image_path']); ?>"
                        alt="<?php echo htmlspecialchars($images[0]['caption']); ?>">
                </div>
                <h3 class="district_name"><?php echo $districtName; ?></h3>
            </a>
            <?php
        endwhile;
    }
    ?>
</div>
<?php include 'includes/footer.php'; ?>
<?php $conn->close(); ?>
<script src="assets/js/all_districts.js"></script>