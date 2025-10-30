<?php
include 'includes/admin_auth.php';
include 'includes/admin_header.php';
include 'includes/db_connect.php';

// Handle image upload
if (isset($_POST['upload'])) {
    $place_id = intval($_POST['place_id']);
    $district_id = intval($_POST['district_id']);
    $caption = trim($_POST['caption']);

    $image_path = "";
    if (!empty($_FILES['image']['name'])) {
        $target_dir = "../uploads/";
        if (!is_dir($target_dir))
            mkdir($target_dir, 0777, true);
        $image_path = $target_dir . basename($_FILES["image"]["name"]);
        move_uploaded_file($_FILES["image"]["tmp_name"], $image_path);
        $image_path = "uploads/" . basename($_FILES["image"]["name"]); // for DB path
    }

    $stmt = $conn->prepare("INSERT INTO place_images (place_id, district_id, image_path, caption) VALUES (?, ?, ?, ?)");
    $stmt->bind_param("iiss", $place_id, $district_id, $image_path, $caption);
    $stmt->execute();
    header("Location: manage_images.php");
    exit;
}

// Handle delete
if (isset($_GET['delete'])) {
    $id = intval($_GET['delete']);
    $conn->query("DELETE FROM place_images WHERE image_id = $id");
    header("Location: manage_images.php");
    exit;
}

// Fetch places & districts for dropdowns
$places = $conn->query("SELECT place_id, place_name FROM place ORDER BY place_name ASC");
$districts = $conn->query("SELECT district_id, name FROM district ORDER BY name ASC");

// Fetch all images
$sql = "SELECT pi.image_id, pi.image_path, pi.caption, p.place_name, d.name AS district_name
        FROM place_images pi
        LEFT JOIN place p ON pi.place_id = p.place_id
        LEFT JOIN district d ON pi.district_id = d.district_id
        ORDER BY pi.image_id DESC";
$result = $conn->query($sql);
?>

<div class="admin-content">

    <!-- ======= Slider / Top Panel ======= -->
    <section class="admin-slider">
        <div class="slider-content">
            <h1>Manage Place Images</h1>
        </div>
    </section>

    <!-- ======= Upload Form ======= -->
    <form method="POST" enctype="multipart/form-data" class="upload-form">
        <select name="place_id" required>
            <option value="">Select Place</option>
            <?php while ($p = $places->fetch_assoc()): ?>
                <option value="<?= $p['place_id'] ?>"><?= htmlspecialchars($p['place_name']) ?></option>
            <?php endwhile; ?>
        </select>

        <select name="district_id" required>
            <option value="">Select District</option>
            <?php while ($d = $districts->fetch_assoc()): ?>
                <option value="<?= $d['district_id'] ?>"><?= htmlspecialchars($d['name']) ?></option>
            <?php endwhile; ?>
        </select>

        <input type="file" name="image" accept="image/*" required>
        <input type="text" name="caption" placeholder="Caption (optional)">
        <button type="submit" name="upload" class="btn-add">Upload Image</button>
    </form>

    <div style="margin-bottom:15px;">
        <input type="text" id="searchInput" placeholder="Search images by place, district, or caption..."
            style="width:100%; padding:8px; border-radius:6px; border:1px solid #333; background:#2a2a2a; color:white;">
    </div>
    <!-- ======= Image Table ======= -->
    <?php if ($result->num_rows > 0): ?>

        <table class="image-table">
            <thead>
                <tr>
                    <th>Image</th>
                    <th>Place</th>
                    <th>District</th>
                    <th>Caption</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <?php while ($row = $result->fetch_assoc()): ?>
                    <tr>
                        <td>
                            <?php if (!empty($row['image_path']) && file_exists("../" . $row['image_path'])): ?>
                                <img src="../<?= htmlspecialchars($row['image_path']) ?>"
                                    alt="<?= htmlspecialchars($row['place_name']) ?>" class="thumb">
                            <?php else: ?>
                                <span class="no-image">No image available</span>
                            <?php endif; ?>
                        </td>
                        <td><?= htmlspecialchars($row['place_name'] ?? 'Unknown') ?></td>
                        <td><?= htmlspecialchars($row['district_name'] ?? 'Unknown') ?></td>
                        <td><?= htmlspecialchars($row['caption'] ?? '-') ?></td>
                        <td>
                            <a href="edit_image.php?id=<?= $row['image_id'] ?>" class="btn-edit">Edit</a>
                            <a href="?delete=<?= $row['image_id'] ?>" class="btn-delete"
                                onclick="return confirm('Are you sure you want to delete this image?')">Delete</a>
                        </td>
                    </tr>
                <?php endwhile; ?>
            </tbody>
        </table>
    <?php else: ?>
        <p class="no-image-text">No images available.</p>
    <?php endif; ?>
</div>

<style>
    /* Reset margin/padding */
    body,
    html {
        margin: 0;
        padding: 0;
    }

    .admin-slider {
        background: #222;
        color: #FFD700;
        padding: 20px;
        text-align: center;
        margin-bottom: 20px;
    }

    .upload-form {
        display: flex;
        flex-wrap: wrap;
        gap: 10px;
        background: #1f1f1f;
        padding: 15px;
        border-radius: 10px;
        margin-bottom: 25px;
    }

    .upload-form select,
    .upload-form input[type="file"],
    .upload-form input[type="text"] {
        background: #2a2a2a;
        color: white;
        border: 1px solid #333;
        padding: 8px;
        border-radius: 6px;
        flex: 1 1 180px;
    }

    .btn-add {
        background: #2e7d32;
        border: none;
        color: white;
        padding: 10px 16px;
        border-radius: 6px;
        cursor: pointer;
        transition: 0.3s;
    }

    .btn-add:hover {
        background: #388e3c;
    }

    .btn-edit,
    .btn-delete {
        padding: 6px 12px;
        border-radius: 6px;
        text-decoration: none;
        color: white;
        transition: 0.3s;
    }

    .btn-edit {
        background: #1976d2;
    }

    .btn-edit:hover {
        background: #2196f3;
    }

    .btn-delete {
        background: #c62828;
        margin-left: 6px;
    }

    .btn-delete:hover {
        background: #e53935;
    }

    .image-table {
        width: 100%;
        border-collapse: collapse;
    }

    .image-table th,
    .image-table td {
        border: 1px solid #444;
        padding: 10px;
        text-align: left;
    }

    .image-table th {
        background: #222;
    }

    .thumb {
        width: 100px;
        height: 70px;
        object-fit: cover;
        border-radius: 6px;
    }

    .no-image {
        color: #999;
    }

    .no-image-text {
        margin-top: 20px;
        font-size: 16px;
        color: #ccc;
    }
</style>

<?php include 'includes/admin_footer.php'; ?>
<script>
const searchInput = document.getElementById('searchInput');
const table = document.querySelector('.image-table tbody');

searchInput.addEventListener('keyup', function() {
    const query = this.value.toLowerCase();
    Array.from(table.rows).forEach(row => {
        const place = row.cells[1].textContent.toLowerCase();
        const district = row.cells[2].textContent.toLowerCase();
        const caption = row.cells[3].textContent.toLowerCase();
        if(place.includes(query) || district.includes(query) || caption.includes(query)){
            row.style.display = '';
        } else {
            row.style.display = 'none';
        }
    });
});
</script>
