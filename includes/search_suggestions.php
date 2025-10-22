<?php
include 'includes/db_connect.php';

$q = isset($_GET['q']) ? trim($_GET['q']) : "";

if ($q === "") {
    echo json_encode([]);
    exit;
}

// Fetch up to 10 matching place names
$sql = "SELECT place_name FROM place WHERE place_name LIKE ? LIMIT 10";
$stmt = $conn->prepare($sql);
$like = "%$q%";
$stmt->bind_param("s", $like);
$stmt->execute();
$result = $stmt->get_result();

$suggestions = [];
while ($row = $result->fetch_assoc()) {
    $suggestions[] = $row['place_name'];
}

echo json_encode($suggestions);
$conn->close();
?>
