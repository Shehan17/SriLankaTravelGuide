<?php
include 'includes/db_connect.php';

// Fetch districts
$sql = "
SELECT 
    d.district_id,
    d.name,
    COALESCE(img.img_loc, 'assets/images/default-district.png') AS image_path
FROM district d
LEFT JOIN (
    SELECT district_id, MIN(img_loc) AS img_loc
    FROM image_district
    GROUP BY district_id
) img ON d.district_id = img.district_id
ORDER BY d.name ASC;
";
$result = $conn->query($sql);
?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Districts | Travel Guide</title>

<!-- External CSS -->
<link rel="stylesheet" href="assets/css/header.css">
<link rel="stylesheet" href="assets/css/distric_temp.css">
<link rel="stylesheet" href="assets/css/footer.css">

</head>
<body>
<?php include 'includes/header.php'; ?>

<div class="page-heading">
    Explore Districts
</div>

<!-- District Cards -->
<div class="district_container">
<?php
if ($result->num_rows > 0) {
    while ($row = $result->fetch_assoc()) {
        $imgPath = htmlspecialchars($row['image_path']);
        $districtName = htmlspecialchars($row['name']);
        echo '<div class="district_card">';
        echo '<a href="district.php?district=' . urlencode($districtName) . '">';
        echo '<img src="' . $imgPath . '" alt="' . $districtName . '" class="district_img">';
        echo '<span class="district_name">' . $districtName . '</span>';
        echo '</a>';
        echo '</div>';
    }
} else {
    echo "<p class='no-districts'>No districts found.</p>";
}
?>
</div>

<?php include 'includes/footer.php'; ?>
</body>
</html>

<?php $conn->close(); ?>
