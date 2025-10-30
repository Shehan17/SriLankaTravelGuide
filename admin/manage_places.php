<?php
include 'includes/admin_auth.php'; // Admin authentication
include 'includes/admin_header.php';
include '../includes/db_connect.php';
?>

<div class="admin-content">
<section class="admin-slider">
    <div class="slider-content">
        <h1>Manage Places</h1>
        <p>Here you can add, edit, and delete places, organized by district.</p>
    </div>
</section>

<!-- Add Place Button -->
<div class="admin-actions">
    <a href="add_place.php" class="btn-add">➕ Add New Place</a>
</div>
<br>
<!-- Live Search Input -->
<div style="margin-bottom:20px;">
    <input type="text" id="searchInput" placeholder="🔍 Search places..."
        style="
            width: 320px;
            position:relative ;
            padding: 10px 15px;
            border-radius: 12px;
            border: 1px solid #444;
            background-color: #1f1f1f;
            color: #fff;
            font-size: 16px;
            box-shadow: inset 0 0 5px #000;
            transition: 0.3s;
        "
        onfocus="this.style.boxShadow='0 0 8px #1976d2'; this.style.borderColor='#1976d2';"
        onblur="this.style.boxShadow='inset 0 0 5px #000'; this.style.borderColor='#444';"
    >
</div>


<!-- Places Table -->
<table id="placesTable">
    <thead>
        <tr>
            <th>ID</th>
            <th>District</th>
            <th>Place Name</th>
            <th>Short Description</th>
            <th>Rating</th>
            <th>Latitude</th>
            <th>Longitude</th>
            <th>Actions</th>
        </tr>
    </thead>
    <tbody>
        <?php
        $sql = "SELECT p.place_id, d.name as district_name, p.place_name, p.place_short_description, p.place_average_rating, p.latitude, p.longitude
                FROM place p
                LEFT JOIN district d ON p.district_id = d.district_id
                ORDER BY p.district_id, p.place_name ASC";
        $result = $conn->query($sql);

        if ($result->num_rows > 0) {
            while ($row = $result->fetch_assoc()) {

                // Trim trailing zeros from latitude/longitude
                $lat = rtrim(rtrim($row['latitude'], '0'), '.');
                $lng = rtrim(rtrim($row['longitude'], '0'), '.');

                echo "<tr>
                    <td>{$row['place_id']}</td>
                    <td>".htmlspecialchars($row['district_name'])."</td>
                    <td>".htmlspecialchars($row['place_name'])."</td>
                    <td>".htmlspecialchars($row['place_short_description'])."</td>
                    <td>⭐ {$row['place_average_rating']}</td>
                    <td>{$lat}</td>
                    <td>{$lng}</td>
                    <td>
                        <a href='edit_place.php?id={$row['place_id']}' class='btn-edit'>✏️ Edit</a>
                        <a href='delete_place.php?id={$row['place_id']}' class='btn-delete' onclick=\"return confirm('Are you sure?')\">🗑️ Delete</a>
                    </td>
                </tr>";
            }
        } else {
            echo "<tr><td colspan='8' style='text-align:center; color:#FFD700;'>No places found!</td></tr>";
        }
        ?>
    </tbody>
</table>
</div>

<script>
// ===== Live Search =====
document.getElementById('searchInput').addEventListener('input', function() {
    const filter = this.value.toLowerCase();
    const rows = document.querySelectorAll('#placesTable tbody tr');

    rows.forEach(row => {
        const text = row.textContent.toLowerCase();
        row.style.display = text.includes(filter) ? '' : 'none';
    });
});
</script>

<style>
/* Buttons */
.btn-add { background: #2e7d32; border:none; color:white; padding:10px 16px; border-radius:6px; cursor:pointer;}
.btn-add:hover { background:#388e3c; }
.btn-edit { background:#1976d2; padding:6px 12px; border-radius:6px; color:white; text-decoration:none; }
.btn-edit:hover { background:#2196f3; }
.btn-delete { background:#c62828; padding:6px 12px; border-radius:6px; color:white; text-decoration:none; margin-left:6px; }
.btn-delete:hover { background:#e53935; }

/* Table */
#placesTable { width:100%; border-collapse:collapse; margin-top:10px; }
#placesTable th, #placesTable td { border:1px solid #444; padding:10px; text-align:left; }
#placesTable th { background:#222; color:white; }
</style>

<?php include 'includes/admin_footer.php'; ?>
