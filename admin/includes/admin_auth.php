<?php
session_start();

// Check if admin is logged in
if (!isset($_SESSION['admin_logged_in']) || $_SESSION['admin_logged_in'] !== true) {
    header("Location: login.php");
    exit;
}
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Admin Panel</title>
    <link rel="stylesheet" href="css/admin_style.css">
</head>

<body>
    <div class="admin-nav">
        <h2>Admin Panel</h2>
        <ul>
            <li><a href="index.php">Dashboard</a></li>
            <li><a href="manage_districts.php">Districts</a></li>
            <li><a href="manage_places.php">Places</a></li>
            <li><a href="manage_images.php">Images</a></li>
            <li><a href="manage_ratings.php">Ratings</a></li>
            <li><a href="manage_users.php">Users</a></li>
            <li><a href="logout.php">Logout</a></li>
        </ul>
    </div>
    <div class="admin-content">
    </div> <!-- Close admin-content -->
    <script src="js/admin_main.js"></script>
</body>

</html>