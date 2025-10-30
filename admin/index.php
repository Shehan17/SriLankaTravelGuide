<?php
include 'includes/admin_auth.php';
include 'includes/admin_header.php';
include 'includes/db_connect.php';

// Fetch counts
$placeCount = $conn->query("SELECT COUNT(*) AS total FROM place")->fetch_assoc()['total'];
$commentCount = $conn->query("SELECT COUNT(*) AS total FROM place_comments")->fetch_assoc()['total'];
$userCount = $conn->query("SELECT COUNT(*) AS total FROM users")->fetch_assoc()['total'];
$imageCount = $conn->query("SELECT COUNT(*) AS total FROM place_images")->fetch_assoc()['total'];
?>

<div class="admin-content">
    <section class="admin-slider">
        <div class="slider-content">
            <h1>Welcome to Admin Dashboard</h1>
            <p>Use the navigation to manage your site content.</p>
        </div>
    </section>

    <!-- ======= Summary Cards ======= -->
    <div class="dashboard-cards" style="display:flex; gap:20px; flex-wrap:wrap; margin-top:20px;">
        <div class="card">
            <h2><?= $placeCount ?></h2>
            <p>Total Places</p>
        </div>
        <div class="card">
            <h2><?= $commentCount ?></h2>
            <p>Total Comments</p>
        </div>
        <div class="card">
            <h2><?= $userCount ?></h2>
            <p>Total Users</p>
        </div>
        <div class="card">
            <h2><?= $imageCount ?></h2>
            <p>Total Images</p>
        </div>
    </div>
</div>

<style>
.dashboard-cards .card {
    flex: 1 1 200px;
    background: #1f1f1f;
    color: #fff;
    padding: 20px;
    border-radius: 12px;
    text-align: center;
    box-shadow: 0 4px 8px rgba(0,0,0,0.5);
    transition: 0.3s;
}

.dashboard-cards .card:hover {
    background: #2a2a2a;
    box-shadow: 0 6px 12px rgba(0,0,0,0.7);
}

.dashboard-cards .card h2 {
    font-size: 36px;
    margin: 0;
    color: #FFD700;
}

.dashboard-cards .card p {
    margin-top: 5px;
    font-size: 16px;
    color: #ccc;
}
</style>

<?php include 'includes/admin_footer.php'; ?>
