<?php
include 'includes/admin_auth.php';
include '../includes/db_connect.php';

if (isset($_GET['id'])) {
    $id = intval($_GET['id']);
    $stmt = $conn->prepare("DELETE FROM place_comments WHERE comment_id = ?");
    $stmt->bind_param("i", $id);
    $stmt->execute();
}

header("Location: manage_ratings.php");
exit;
?>
